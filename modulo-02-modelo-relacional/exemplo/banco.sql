-- Módulo 02: duas tabelas da loja, para olhar com calma o que é uma tabela.
-- Rode este arquivo inteiro. Ele apaga e recria o banco "loja".

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS loja;
CREATE DATABASE loja;
USE loja;

-- Chave primária artificial: um número que o banco gera sozinho.
CREATE TABLE produto (
    id      INT PRIMARY KEY AUTO_INCREMENT,
    nome    VARCHAR(100) NOT NULL,
    preco   DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL
);

-- O telefone pode ficar vazio (NULL): nem todo cliente informa.
CREATE TABLE cliente (
    id       INT PRIMARY KEY AUTO_INCREMENT,
    nome     VARCHAR(100) NOT NULL,
    email    VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    cidade   VARCHAR(50) NOT NULL,
    uf       CHAR(2) NOT NULL
);

-- Chave primária natural: a sigla do estado já identifica cada linha.
CREATE TABLE estado (
    uf   CHAR(2) PRIMARY KEY,
    nome VARCHAR(50) NOT NULL
);

INSERT INTO produto (nome, preco, estoque) VALUES
    ('Teclado mecânico', 250.00, 15),
    ('Mouse sem fio', 89.90, 40),
    ('Monitor 24 polegadas', 899.00, 8),
    ('SSD 1 TB', 459.90, 20),
    ('Pendrive 64 GB', 49.90, 0);

INSERT INTO cliente (nome, email, telefone, cidade, uf) VALUES
    ('Ana Souza', 'ana.souza@email.com', '(44) 99811-2233', 'Maringá', 'PR'),
    ('Bruno Lima', 'bruno.lima@email.com', NULL, 'Londrina', 'PR'),
    ('Carla Mendes', 'carla.mendes@email.com', '(11) 98765-4321', 'São Paulo', 'SP'),
    ('Diego Rocha', 'diego.rocha@email.com', NULL, 'Curitiba', 'PR'),
    ('Elisa Martins', 'elisa.martins@email.com', '', 'Campinas', 'SP');

INSERT INTO estado (uf, nome) VALUES
    ('PR', 'Paraná'),
    ('SC', 'Santa Catarina'),
    ('SP', 'São Paulo');
