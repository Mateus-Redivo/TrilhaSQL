-- Material de apoio: o modelo físico completo da FlexEmpresta, uma financeira
-- fictícia que abre contas e concede empréstimos.
-- Rode este arquivo inteiro. Ele apaga e recria o banco "flexempresta".
-- Os comentários acima de cada tabela dizem de qual parte do modelo
-- conceitual ela nasceu. O README desta pasta tem os três diagramas.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS flexempresta;
CREATE DATABASE flexempresta;
USE flexempresta;

-- ---------------------------------------------------------------------------
-- Departamento e colaborador: a dependência circular
-- ---------------------------------------------------------------------------

-- Entidade Departamento. Ela ainda não tem o gerente: o gerente é um
-- colaborador, e a tabela colaborador ainda não existe.
CREATE TABLE departamento (
    id     INT PRIMARY KEY AUTO_INCREMENT,
    numero INT NOT NULL UNIQUE,
    nome   VARCHAR(60) NOT NULL UNIQUE
);

-- Entidade Colaborador. "Departamento contém colaborador" é 1:N: a chave
-- estrangeira fica aqui, no lado N, e é obrigatória (todo colaborador é lotado
-- em um departamento).
CREATE TABLE colaborador (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    cpf             CHAR(11) NOT NULL UNIQUE,
    nome            VARCHAR(100) NOT NULL,
    telefone        VARCHAR(20),
    email           VARCHAR(100) NOT NULL UNIQUE,
    cargo           VARCHAR(50) NOT NULL,
    salario         DECIMAL(10, 2) NOT NULL,
    departamento_id INT NOT NULL,
    CONSTRAINT ck_colaborador_salario CHECK (salario > 0),
    CONSTRAINT fk_colaborador_departamento
        FOREIGN KEY (departamento_id) REFERENCES departamento (id)
);

-- "Colaborador gerencia departamento" é 1:1. Agora que a tabela colaborador
-- existe, o departamento ganha a coluna do gerente.
-- UNIQUE: um colaborador gerencia no máximo um departamento.
-- Aceita NULL: o departamento é cadastrado antes do seu gerente existir.
ALTER TABLE departamento
    ADD COLUMN gerente_id INT UNIQUE,
    ADD CONSTRAINT fk_departamento_gerente
        FOREIGN KEY (gerente_id) REFERENCES colaborador (id);

-- ---------------------------------------------------------------------------
-- Cliente e o que depende dele
-- ---------------------------------------------------------------------------

-- Entidade Cliente. O endereço (atributo composto) virou uma coluna por parte.
-- "Colaborador atende cliente" é 1:N: cada cliente tem um colaborador que o atende.
CREATE TABLE cliente (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    cpf             CHAR(11) NOT NULL UNIQUE,
    nome            VARCHAR(100) NOT NULL,
    email           VARCHAR(100) UNIQUE,
    data_nascimento DATE NOT NULL,
    rua             VARCHAR(100) NOT NULL,
    bairro          VARCHAR(60) NOT NULL,
    cidade          VARCHAR(60) NOT NULL,
    uf              CHAR(2) NOT NULL,
    cep             CHAR(8) NOT NULL,
    colaborador_id  INT NOT NULL,
    CONSTRAINT fk_cliente_colaborador
        FOREIGN KEY (colaborador_id) REFERENCES colaborador (id)
);

-- Atributo multivalorado (telefones) virou tabela: uma linha por telefone.
CREATE TABLE telefone_cliente (
    cliente_id INT NOT NULL,
    telefone   VARCHAR(20) NOT NULL,
    PRIMARY KEY (cliente_id, telefone),
    CONSTRAINT fk_telefone_cliente
        FOREIGN KEY (cliente_id) REFERENCES cliente (id)
);

-- Entidade fraca Score de crédito: só existe como consulta de um cliente.
-- O identificador parcial (data e fonte) só identifica junto com o cliente,
-- e é isso que o UNIQUE de três colunas garante.
CREATE TABLE score_credito (
    id            INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id    INT NOT NULL,
    data_consulta DATE NOT NULL,
    fonte         VARCHAR(30) NOT NULL,
    pontuacao     INT NOT NULL,
    justificativa TEXT,
    CONSTRAINT uq_score_consulta UNIQUE (cliente_id, data_consulta, fonte),
    CONSTRAINT ck_score_pontuacao CHECK (pontuacao BETWEEN 0 AND 1000),
    CONSTRAINT fk_score_cliente
        FOREIGN KEY (cliente_id) REFERENCES cliente (id)
);

-- Entidade fraca Empréstimo: é identificado pelo cliente e pela data de início
-- (a financeira não faz dois empréstimos para o mesmo cliente no mesmo dia).
CREATE TABLE emprestimo (
    id          INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id  INT NOT NULL,
    data_inicio DATE NOT NULL,
    tipo        VARCHAR(20) NOT NULL,
    valor       DECIMAL(12, 2) NOT NULL,
    prazo_meses INT NOT NULL,
    status      VARCHAR(20) NOT NULL DEFAULT 'PENDENTE',
    CONSTRAINT uq_emprestimo_cliente_data UNIQUE (cliente_id, data_inicio),
    CONSTRAINT ck_emprestimo_tipo
        CHECK (tipo IN ('PESSOAL', 'CONSIGNADO', 'VEICULO', 'IMOBILIARIO')),
    CONSTRAINT ck_emprestimo_valor CHECK (valor > 0),
    CONSTRAINT ck_emprestimo_prazo CHECK (prazo_meses BETWEEN 1 AND 420),
    CONSTRAINT ck_emprestimo_status
        CHECK (status IN ('PENDENTE', 'ATIVO', 'QUITADO', 'INADIMPLENTE')),
    CONSTRAINT fk_emprestimo_cliente
        FOREIGN KEY (cliente_id) REFERENCES cliente (id)
);

-- Entidade fraca Pagamento: é a parcela de número N de um empréstimo.
CREATE TABLE pagamento (
    id             INT PRIMARY KEY AUTO_INCREMENT,
    emprestimo_id  INT NOT NULL,
    numero_parcela INT NOT NULL,
    data_pagamento DATE NOT NULL,
    valor          DECIMAL(10, 2) NOT NULL,
    status         VARCHAR(10) NOT NULL,
    CONSTRAINT uq_pagamento_parcela UNIQUE (emprestimo_id, numero_parcela),
    CONSTRAINT ck_pagamento_parcela CHECK (numero_parcela >= 1),
    CONSTRAINT ck_pagamento_valor CHECK (valor > 0),
    CONSTRAINT ck_pagamento_status CHECK (status IN ('EM DIA', 'ATRASADO')),
    CONSTRAINT fk_pagamento_emprestimo
        FOREIGN KEY (emprestimo_id) REFERENCES emprestimo (id)
);

-- ---------------------------------------------------------------------------
-- Conta e titularidade
-- ---------------------------------------------------------------------------

-- Entidade Conta. O saldo nunca fica negativo: a regra está no banco, e não
-- só no sistema que usa o banco.
CREATE TABLE conta (
    id            INT PRIMARY KEY AUTO_INCREMENT,
    numero        VARCHAR(10) NOT NULL UNIQUE,
    tipo          VARCHAR(10) NOT NULL,
    data_abertura DATE NOT NULL,
    saldo         DECIMAL(12, 2) NOT NULL DEFAULT 0.00,
    CONSTRAINT ck_conta_tipo CHECK (tipo IN ('CORRENTE', 'POUPANCA')),
    CONSTRAINT ck_conta_saldo CHECK (saldo >= 0)
);

-- Entidade associativa Titularidade: o par cliente e conta, com dados próprios
-- (se o cliente é o titular ou um cotitular, e desde quando).
CREATE TABLE titularidade (
    cliente_id INT NOT NULL,
    conta_id   INT NOT NULL,
    tipo       VARCHAR(10) NOT NULL,
    desde      DATE NOT NULL,
    PRIMARY KEY (cliente_id, conta_id),
    CONSTRAINT ck_titularidade_tipo CHECK (tipo IN ('TITULAR', 'COTITULAR')),
    CONSTRAINT fk_titularidade_cliente
        FOREIGN KEY (cliente_id) REFERENCES cliente (id),
    CONSTRAINT fk_titularidade_conta
        FOREIGN KEY (conta_id) REFERENCES conta (id)
);

-- ---------------------------------------------------------------------------
-- Dados de exemplo
-- ---------------------------------------------------------------------------

-- Primeiro os departamentos, sem gerente; depois os colaboradores; por último,
-- cada departamento recebe o seu gerente. É o caminho para sair do círculo.
INSERT INTO departamento (numero, nome) VALUES
    (101, 'Crédito'),
    (102, 'Atendimento'),
    (103, 'Cobrança');

INSERT INTO colaborador (cpf, nome, telefone, email, cargo, salario, departamento_id) VALUES
    ('31415926501', 'Marina Castro', '(44) 3025-1101', 'marina.castro@flexempresta.com', 'Gerente de crédito', 12500.00, 1),
    ('27182818202', 'Rafael Teixeira', '(44) 3025-1102', 'rafael.teixeira@flexempresta.com', 'Analista de crédito', 6800.00, 1),
    ('16180339803', 'Juliana Prado', '(44) 3025-1201', 'juliana.prado@flexempresta.com', 'Gerente de atendimento', 9800.00, 2),
    ('14142135604', 'Lucas Almeida', NULL, 'lucas.almeida@flexempresta.com', 'Atendente', 3900.00, 2),
    ('17320508005', 'Patrícia Gomes', '(44) 3025-1203', 'patricia.gomes@flexempresta.com', 'Atendente', 3900.00, 2),
    ('22360679706', 'Otávio Ramos', '(44) 3025-1301', 'otavio.ramos@flexempresta.com', 'Coordenador de cobrança', 8200.00, 3),
    ('26457513107', 'Sônia Ferreira', NULL, 'sonia.ferreira@flexempresta.com', 'Analista de cobrança', 5100.00, 3);

UPDATE departamento SET gerente_id = 1 WHERE numero = 101;
UPDATE departamento SET gerente_id = 3 WHERE numero = 102;
UPDATE departamento SET gerente_id = 6 WHERE numero = 103;

INSERT INTO cliente (cpf, nome, email, data_nascimento, rua, bairro, cidade, uf, cep, colaborador_id) VALUES
    ('52998224725', 'Carla Souza', 'carla.souza@email.com', '1985-04-12', 'Rua das Palmeiras, 120', 'Zona 7', 'Maringá', 'PR', '87020100', 4),
    ('39053344705', 'Eduardo Nogueira', 'eduardo.nogueira@email.com', '1972-11-03', 'Avenida Higienópolis, 1500', 'Centro', 'Londrina', 'PR', '86015010', 4),
    ('11144477735', 'Fernanda Lopes', 'fernanda.lopes@email.com', '1990-07-25', 'Rua Pioneiro José Bonifácio, 45', 'Jardim Alvorada', 'Maringá', 'PR', '87035250', 5),
    ('28625587887', 'Gustavo Lopes', 'gustavo.lopes@email.com', '1988-02-14', 'Rua Pioneiro José Bonifácio, 45', 'Jardim Alvorada', 'Maringá', 'PR', '87035250', 5),
    ('86288366757', 'Helena Barros', NULL, '2001-09-30', 'Rua XV de Novembro, 800', 'Centro', 'Curitiba', 'PR', '80020310', 5),
    ('74185296320', 'Igor Martins', 'igor.martins@email.com', '1995-06-18', 'Rua Paraná, 2310', 'Centro', 'Cascavel', 'PR', '85812010', 4);

INSERT INTO telefone_cliente (cliente_id, telefone) VALUES
    (1, '(44) 99811-2233'),
    (1, '(44) 3262-4455'),
    (2, '(43) 99100-8877'),
    (3, '(44) 99722-1010'),
    (4, '(44) 99733-2020'),
    (4, '(44) 3031-5566'),
    (5, '(41) 98800-1234');

INSERT INTO score_credito (cliente_id, data_consulta, fonte, pontuacao, justificativa) VALUES
    (1, '2026-05-02', 'Serasa', 812, 'Bom histórico de pagamentos'),
    (2, '2025-09-28', 'Serasa', 735, NULL),
    (2, '2026-06-10', 'Boa Vista', 780, 'Renda comprovada'),
    (3, '2025-01-20', 'Serasa', 690, NULL),
    (4, '2025-01-20', 'Serasa', 655, NULL),
    (4, '2026-06-08', 'Serasa', 610, 'Uma parcela paga com atraso'),
    (5, '2026-09-18', 'Boa Vista', 540, 'Pouco histórico de crédito'),
    (6, '2026-02-11', 'Serasa', 700, NULL);

INSERT INTO emprestimo (cliente_id, data_inicio, tipo, valor, prazo_meses, status) VALUES
    (1, '2026-05-04', 'PESSOAL', 12000.00, 24, 'ATIVO'),
    (2, '2026-06-15', 'IMOBILIARIO', 250000.00, 360, 'ATIVO'),
    (2, '2025-10-01', 'PESSOAL', 3600.00, 6, 'QUITADO'),
    (5, '2026-09-20', 'PESSOAL', 3000.00, 10, 'PENDENTE'),
    (4, '2026-06-10', 'CONSIGNADO', 8000.00, 18, 'ATIVO');

INSERT INTO pagamento (emprestimo_id, numero_parcela, data_pagamento, valor, status) VALUES
    (1, 1, '2026-06-04', 640.00, 'EM DIA'),
    (1, 2, '2026-07-03', 640.00, 'EM DIA'),
    (1, 3, '2026-08-04', 640.00, 'EM DIA'),
    (1, 4, '2026-09-02', 640.00, 'EM DIA'),
    (2, 1, '2026-07-15', 2380.00, 'EM DIA'),
    (2, 2, '2026-08-14', 2380.00, 'EM DIA'),
    (2, 3, '2026-09-15', 2380.00, 'EM DIA'),
    (3, 1, '2025-11-01', 650.00, 'EM DIA'),
    (3, 2, '2025-12-01', 650.00, 'EM DIA'),
    (3, 3, '2026-01-02', 650.00, 'EM DIA'),
    (3, 4, '2026-02-02', 650.00, 'EM DIA'),
    (3, 5, '2026-03-02', 650.00, 'EM DIA'),
    (3, 6, '2026-04-01', 650.00, 'EM DIA'),
    (5, 1, '2026-07-10', 520.00, 'EM DIA'),
    (5, 2, '2026-08-17', 520.00, 'ATRASADO'),
    (5, 3, '2026-09-10', 520.00, 'EM DIA');

INSERT INTO conta (numero, tipo, data_abertura, saldo) VALUES
    ('10001-1', 'CORRENTE', '2024-03-10', 2350.00),
    ('10002-8', 'POUPANCA', '2024-03-10', 8900.00),
    ('10003-4', 'CORRENTE', '2023-08-01', 15420.75),
    ('10004-2', 'CORRENTE', '2025-01-20', 4100.00),
    ('10005-9', 'CORRENTE', '2026-09-18', 320.50),
    ('10006-7', 'CORRENTE', '2026-02-11', 0.00),
    ('10007-3', 'POUPANCA', '2025-01-20', 12000.00);

-- A conta 4 é conjunta: a Fernanda é a titular e o Gustavo, cotitular.
INSERT INTO titularidade (cliente_id, conta_id, tipo, desde) VALUES
    (1, 1, 'TITULAR', '2024-03-10'),
    (1, 2, 'TITULAR', '2024-03-10'),
    (2, 3, 'TITULAR', '2023-08-01'),
    (3, 4, 'TITULAR', '2025-01-20'),
    (4, 4, 'COTITULAR', '2025-01-20'),
    (4, 7, 'TITULAR', '2025-01-20'),
    (5, 5, 'TITULAR', '2026-09-18'),
    (6, 6, 'TITULAR', '2026-02-11');
