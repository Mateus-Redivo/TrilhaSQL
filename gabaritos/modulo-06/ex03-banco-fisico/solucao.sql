-- Gabarito do exercício 03 do módulo 06.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS financeira;
CREATE DATABASE financeira;
USE financeira;

-- Parte 1

CREATE TABLE cliente (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    cpf             CHAR(11),
    nome            VARCHAR(100),
    data_nascimento DATE,
    cidade          VARCHAR(60),
    uf              CHAR(2)
);

CREATE TABLE telefone_cliente (
    cliente_id INT,
    telefone   VARCHAR(20),
    PRIMARY KEY (cliente_id, telefone)
);

CREATE TABLE conta (
    numero        VARCHAR(10) PRIMARY KEY,
    tipo          VARCHAR(10),
    data_abertura DATE,
    saldo         DECIMAL(12, 2)
);

CREATE TABLE titularidade (
    cliente_id INT,
    conta      VARCHAR(10),
    tipo       VARCHAR(10),
    desde      DATE,
    PRIMARY KEY (cliente_id, conta)
);

CREATE TABLE emprestimo (
    cliente_id  INT,
    data_inicio DATE,
    valor       DECIMAL(12, 2),
    prazo_meses INT,
    situacao    VARCHAR(20),
    PRIMARY KEY (cliente_id, data_inicio)
);

CREATE TABLE pagamento (
    cliente_id     INT,
    data_inicio    DATE,
    numero_parcela INT,
    data_pagamento DATE,
    valor          DECIMAL(10, 2),
    PRIMARY KEY (cliente_id, data_inicio, numero_parcela)
);

-- Parte 2

-- 1. Coluna nova: quem já estiver cadastrado fica com NULL.
ALTER TABLE cliente ADD COLUMN email VARCHAR(100);

-- 2. Só o nome muda; tipo e dados continuam.
ALTER TABLE emprestimo RENAME COLUMN situacao TO status;

-- 3. O número está na conta e na titularidade.
ALTER TABLE conta MODIFY COLUMN numero VARCHAR(15);
ALTER TABLE titularidade MODIFY COLUMN conta VARCHAR(15);

-- 4. Os dados da coluna vão junto, sem volta.
ALTER TABLE cliente DROP COLUMN cidade;

-- Resultado esperado:
-- +-----------------+--------------+------+-----+---------+----------------+
-- | Field           | Type         | Null | Key | Default | Extra          |
-- +-----------------+--------------+------+-----+---------+----------------+
-- | id              | int          | NO   | PRI | NULL    | auto_increment |
-- | cpf             | char(11)     | YES  |     | NULL    |                |
-- | nome            | varchar(100) | YES  |     | NULL    |                |
-- | data_nascimento | date         | YES  |     | NULL    |                |
-- | uf              | char(2)      | YES  |     | NULL    |                |
-- | email           | varchar(100) | YES  |     | NULL    |                |
-- +-----------------+--------------+------+-----+---------+----------------+
DESCRIBE cliente;
