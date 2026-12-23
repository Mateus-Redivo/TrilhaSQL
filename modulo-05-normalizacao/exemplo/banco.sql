-- Módulo 05: a mesma loja em duas versões, no mesmo banco.
-- Primeiro, as tabelas normalizadas (as do módulo 04). No fim do arquivo,
-- as duas tabelas "de planilha": pedido_planilha e item_bruto.
-- Rode este arquivo inteiro. Ele apaga e recria o banco "loja".

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS loja;
CREATE DATABASE loja;
USE loja;

-- Uma categoria agrupa produtos. O nome não se repete.
CREATE TABLE categoria (
    id   INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL UNIQUE
);

-- Cada produto pertence a uma categoria (1:N): a chave estrangeira fica no lado N.
CREATE TABLE produto (
    id           INT PRIMARY KEY AUTO_INCREMENT,
    nome         VARCHAR(100) NOT NULL,
    preco        DECIMAL(10, 2) NOT NULL,
    estoque      INT NOT NULL,
    categoria_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES categoria (id)
);

-- O endereço (atributo composto) virou duas colunas: cidade e uf.
CREATE TABLE cliente (
    id            INT PRIMARY KEY AUTO_INCREMENT,
    nome          VARCHAR(100) NOT NULL,
    email         VARCHAR(100) NOT NULL UNIQUE,
    telefone      VARCHAR(20),
    cidade        VARCHAR(50) NOT NULL,
    uf            CHAR(2) NOT NULL,
    data_cadastro DATE NOT NULL
);

-- Cada pedido é de um cliente (1:N).
CREATE TABLE pedido (
    id          INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id  INT NOT NULL,
    data_pedido DATETIME NOT NULL,
    status      VARCHAR(20) NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES cliente (id)
);

-- Pedido e produto são N:N: a tabela associativa guarda cada par uma vez,
-- com os atributos do relacionamento (a quantidade e o preço do dia).
CREATE TABLE item_pedido (
    pedido_id      INT NOT NULL,
    produto_id     INT NOT NULL,
    quantidade     INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (pedido_id, produto_id),
    FOREIGN KEY (pedido_id) REFERENCES pedido (id),
    FOREIGN KEY (produto_id) REFERENCES produto (id)
);

-- Pedido e pagamento são 1:1: a chave primária do pagamento é também a
-- chave estrangeira para o pedido, então cada pedido tem no máximo um pagamento.
CREATE TABLE pagamento (
    pedido_id        INT PRIMARY KEY,
    codigo_transacao VARCHAR(20) NOT NULL UNIQUE,
    forma            VARCHAR(10) NOT NULL,
    valor            DECIMAL(10, 2) NOT NULL,
    data_pagamento   DATE NOT NULL,
    FOREIGN KEY (pedido_id) REFERENCES pedido (id)
);

INSERT INTO categoria (nome) VALUES
    ('Periféricos'),
    ('Monitores'),
    ('Armazenamento'),
    ('Áudio'),
    ('Cabos e adaptadores');

INSERT INTO produto (nome, preco, estoque, categoria_id) VALUES
    ('Teclado mecânico', 250.00, 15, 1),
    ('Mouse sem fio', 89.90, 40, 1),
    ('Monitor 24 polegadas', 899.00, 8, 2),
    ('Monitor 27 polegadas', 1499.00, 3, 2),
    ('SSD 1 TB', 459.90, 20, 3),
    ('Pendrive 64 GB', 49.90, 0, 3),
    ('Headset gamer', 329.00, 12, 4),
    ('Caixa de som bluetooth', 199.90, 25, 4),
    ('Webcam Full HD', 279.00, 0, 1),
    ('HD externo 2 TB', 529.00, 6, 3),
    ('Mousepad grande', 59.90, 60, 1);

INSERT INTO cliente (nome, email, telefone, cidade, uf, data_cadastro) VALUES
    ('Ana Souza', 'ana.souza@email.com', '(44) 99811-2233', 'Maringá', 'PR', '2026-01-10'),
    ('Bruno Lima', 'bruno.lima@email.com', NULL, 'Londrina', 'PR', '2026-01-22'),
    ('Carla Mendes', 'carla.mendes@email.com', '(11) 98765-4321', 'São Paulo', 'SP', '2026-02-05'),
    ('Diego Rocha', 'diego.rocha@email.com', NULL, 'Curitiba', 'PR', '2026-03-14'),
    ('Elisa Martins', 'elisa.martins@email.com', '(19) 99123-4567', 'Campinas', 'SP', '2026-04-02'),
    ('Felipe Araújo', 'felipe.araujo@email.com', '(44) 99700-1122', 'Maringá', 'PR', '2026-05-19'),
    ('Gabriela Nunes', 'gabriela.nunes@email.com', NULL, 'Florianópolis', 'SC', '2026-06-08'),
    ('Henrique Dias', 'henrique.dias@email.com', '(41) 98888-7766', 'Curitiba', 'PR', '2026-07-21');

INSERT INTO pedido (cliente_id, data_pedido, status) VALUES
    (1, '2026-03-05 10:15:00', 'ENTREGUE'),
    (2, '2026-03-05 14:40:00', 'ENTREGUE'),
    (1, '2026-03-12 09:05:00', 'ENTREGUE'),
    (3, '2026-03-18 20:30:00', 'ENTREGUE'),
    (2, '2026-04-02 11:00:00', 'ENTREGUE'),
    (1, '2026-04-09 16:45:00', 'ENTREGUE'),
    (4, '2026-04-15 08:20:00', 'CANCELADO'),
    (5, '2026-05-03 19:10:00', 'ENTREGUE'),
    (3, '2026-05-20 13:25:00', 'ENTREGUE'),
    (7, '2026-06-12 21:00:00', 'ENVIADO'),
    (5, '2026-07-01 10:30:00', 'PAGO'),
    (2, '2026-07-18 15:50:00', 'PAGO'),
    (8, '2026-08-02 09:40:00', 'ABERTO'),
    (1, '2026-08-10 17:05:00', 'ABERTO');

INSERT INTO item_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES
    (1, 1, 1, 250.00),
    (1, 11, 1, 59.90),
    (2, 2, 2, 89.90),
    (3, 2, 1, 89.90),
    (4, 3, 1, 899.00),
    (5, 5, 1, 459.90),
    (5, 6, 3, 49.90),
    (6, 7, 1, 329.00),
    (7, 2, 2, 89.90),
    (7, 7, 1, 329.00),
    (8, 5, 2, 439.90),
    (8, 8, 1, 199.90),
    (9, 3, 1, 849.00),
    (9, 1, 1, 250.00),
    (10, 10, 1, 529.00),
    (10, 2, 1, 89.90),
    (11, 7, 2, 299.00),
    (11, 11, 2, 59.90),
    (12, 8, 2, 199.90),
    (13, 1, 1, 250.00),
    (14, 5, 1, 459.90),
    (14, 2, 1, 89.90);

INSERT INTO pagamento (pedido_id, codigo_transacao, forma, valor, data_pagamento) VALUES
    (1, 'PIX-260305-001', 'PIX', 309.90, '2026-03-05'),
    (2, 'CAR-260305-002', 'CARTAO', 179.80, '2026-03-05'),
    (3, 'PIX-260312-003', 'PIX', 89.90, '2026-03-12'),
    (4, 'BOL-260320-004', 'BOLETO', 899.00, '2026-03-20'),
    (5, 'CAR-260402-005', 'CARTAO', 609.60, '2026-04-02'),
    (6, 'PIX-260409-006', 'PIX', 329.00, '2026-04-09'),
    (8, 'CAR-260503-008', 'CARTAO', 1079.70, '2026-05-03'),
    (9, 'PIX-260520-009', 'PIX', 1099.00, '2026-05-20'),
    (10, 'BOL-260615-010', 'BOLETO', 618.90, '2026-06-15'),
    (11, 'PIX-260701-011', 'PIX', 717.80, '2026-07-01'),
    (12, 'CAR-260718-012', 'CARTAO', 399.80, '2026-07-18');

-- ---------------------------------------------------------------------------
-- A loja "de planilha": os seis primeiros pedidos, guardados do jeito errado.
-- ---------------------------------------------------------------------------

-- Não normalizada: os itens do pedido estão todos numa célula só.
CREATE TABLE pedido_planilha (
    pedido_id     INT PRIMARY KEY,
    data_pedido   DATE NOT NULL,
    cliente_email VARCHAR(100) NOT NULL,
    cliente_nome  VARCHAR(100) NOT NULL,
    cliente_cidade VARCHAR(50) NOT NULL,
    itens         VARCHAR(500) NOT NULL
);

INSERT INTO pedido_planilha VALUES
    (1, '2026-03-05', 'ana.souza@email.com', 'Ana Souza', 'Maringá', 'Teclado mecânico x1 (250.00); Mousepad grande x1 (59.90)'),
    (2, '2026-03-05', 'bruno.lima@email.com', 'Bruno Lima', 'Londrina', 'Mouse sem fio x2 (89.90)'),
    (3, '2026-03-12', 'ana.souza@email.com', 'Ana Souza', 'Maringá', 'Mouse sem fio x1 (89.90)'),
    (4, '2026-03-18', 'carla.mendes@email.com', 'Carla Mendes', 'São Paulo', 'Monitor 24 polegadas x1 (899.00)'),
    (5, '2026-04-02', 'bruno.lima@email.com', 'Bruno Lima', 'Londrina', 'SSD 1 TB x1 (459.90); Pendrive 64 GB x3 (49.90)'),
    (6, '2026-04-09', 'ana.souza@email.com', 'Ana Souza', 'Maringá', 'Headset gamer x1 (329.00)');

-- Primeira forma normal: um item por linha, sem listas numa célula.
-- Mas tudo o que é do pedido, do cliente e do produto se repete a cada item.
CREATE TABLE item_bruto (
    pedido_id      INT NOT NULL,
    produto        VARCHAR(100) NOT NULL,
    data_pedido    DATE NOT NULL,
    cliente_email  VARCHAR(100) NOT NULL,
    cliente_nome   VARCHAR(100) NOT NULL,
    cliente_cidade VARCHAR(50) NOT NULL,
    categoria      VARCHAR(50) NOT NULL,
    quantidade     INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (pedido_id, produto)
);

INSERT INTO item_bruto VALUES
    (1, 'Teclado mecânico', '2026-03-05', 'ana.souza@email.com', 'Ana Souza', 'Maringá', 'Periféricos', 1, 250.00),
    (1, 'Mousepad grande', '2026-03-05', 'ana.souza@email.com', 'Ana Souza', 'Maringá', 'Periféricos', 1, 59.90),
    (2, 'Mouse sem fio', '2026-03-05', 'bruno.lima@email.com', 'Bruno Lima', 'Londrina', 'Periféricos', 2, 89.90),
    (3, 'Mouse sem fio', '2026-03-12', 'ana.souza@email.com', 'Ana Souza', 'Maringá', 'Periféricos', 1, 89.90),
    (4, 'Monitor 24 polegadas', '2026-03-18', 'carla.mendes@email.com', 'Carla Mendes', 'São Paulo', 'Monitores', 1, 899.00),
    (5, 'SSD 1 TB', '2026-04-02', 'bruno.lima@email.com', 'Bruno Lima', 'Londrina', 'Armazenamento', 1, 459.90),
    (5, 'Pendrive 64 GB', '2026-04-02', 'bruno.lima@email.com', 'Bruno Lima', 'Londrina', 'Armazenamento', 3, 49.90),
    (6, 'Headset gamer', '2026-04-09', 'ana.souza@email.com', 'Ana Souza', 'Maringá', 'Áudio', 1, 329.00);
