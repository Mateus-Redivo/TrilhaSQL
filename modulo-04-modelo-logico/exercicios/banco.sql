-- O pedaço da financeira modelado no módulo 03, já em tabelas.
-- Rode este arquivo inteiro: ele apaga e recria o banco "financeira".

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS financeira;
CREATE DATABASE financeira;
USE financeira;

CREATE TABLE cliente (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    cpf             CHAR(11) NOT NULL UNIQUE,
    nome            VARCHAR(100) NOT NULL,
    data_nascimento DATE NOT NULL,
    cidade          VARCHAR(60) NOT NULL,
    uf              CHAR(2) NOT NULL
);

CREATE TABLE telefone_cliente (
    cliente_id INT NOT NULL,
    telefone   VARCHAR(20) NOT NULL,
    PRIMARY KEY (cliente_id, telefone),
    FOREIGN KEY (cliente_id) REFERENCES cliente (id)
);

CREATE TABLE conta (
    numero        VARCHAR(10) PRIMARY KEY,
    tipo          VARCHAR(10) NOT NULL,
    data_abertura DATE NOT NULL,
    saldo         DECIMAL(12, 2) NOT NULL
);

CREATE TABLE titularidade (
    cliente_id INT NOT NULL,
    conta      VARCHAR(10) NOT NULL,
    tipo       VARCHAR(10) NOT NULL,
    desde      DATE NOT NULL,
    PRIMARY KEY (cliente_id, conta),
    FOREIGN KEY (cliente_id) REFERENCES cliente (id),
    FOREIGN KEY (conta) REFERENCES conta (numero)
);

CREATE TABLE emprestimo (
    cliente_id  INT NOT NULL,
    data_inicio DATE NOT NULL,
    valor       DECIMAL(12, 2) NOT NULL,
    prazo_meses INT NOT NULL,
    situacao    VARCHAR(20) NOT NULL,
    PRIMARY KEY (cliente_id, data_inicio),
    FOREIGN KEY (cliente_id) REFERENCES cliente (id)
);

CREATE TABLE pagamento (
    cliente_id     INT NOT NULL,
    data_inicio    DATE NOT NULL,
    numero_parcela INT NOT NULL,
    data_pagamento DATE NOT NULL,
    valor          DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (cliente_id, data_inicio, numero_parcela),
    FOREIGN KEY (cliente_id, data_inicio)
        REFERENCES emprestimo (cliente_id, data_inicio)
);

INSERT INTO cliente (cpf, nome, data_nascimento, cidade, uf) VALUES
    ('52998224725', 'Carla Souza', '1985-04-12', 'Maringá', 'PR'),
    ('39053344705', 'Eduardo Nogueira', '1972-11-03', 'Londrina', 'PR'),
    ('11144477735', 'Fernanda Lopes', '1990-07-25', 'Maringá', 'PR');

INSERT INTO telefone_cliente VALUES
    (1, '(44) 99811-2233'),
    (1, '(44) 3262-4455'),
    (3, '(44) 99722-1010');

INSERT INTO conta VALUES
    ('10001-1', 'CORRENTE', '2024-03-10', 2350.00),
    ('10003-4', 'CORRENTE', '2023-08-01', 15420.75),
    ('10004-2', 'CORRENTE', '2025-01-20', 4100.00);

INSERT INTO titularidade VALUES
    (1, '10001-1', 'TITULAR', '2024-03-10'),
    (2, '10003-4', 'TITULAR', '2023-08-01'),
    (3, '10004-2', 'TITULAR', '2025-01-20');

INSERT INTO emprestimo VALUES
    (1, '2026-05-04', 12000.00, 24, 'ATIVO'),
    (2, '2026-06-15', 250000.00, 360, 'ATIVO');

INSERT INTO pagamento VALUES
    (1, '2026-05-04', 1, '2026-06-04', 640.00),
    (1, '2026-05-04', 2, '2026-07-03', 640.00),
    (2, '2026-06-15', 1, '2026-07-15', 2380.00);
