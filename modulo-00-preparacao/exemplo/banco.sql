-- Módulo 00: o primeiro banco da trilha.
-- Rode este arquivo inteiro. Ele apaga e recria o banco "loja" do zero,
-- então pode ser rodado quantas vezes você quiser.

-- Garante que os acentos do arquivo sejam lidos corretamente (ver o README).
SET NAMES utf8mb4;

DROP DATABASE IF EXISTS loja;
CREATE DATABASE loja;
USE loja;

-- Uma tabela só, por enquanto: os produtos da loja.
-- Não se preocupe com os detalhes: criar tabelas é assunto do módulo 06.
CREATE TABLE produto (
    id      INT PRIMARY KEY AUTO_INCREMENT,
    nome    VARCHAR(100) NOT NULL,
    preco   DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL
);

INSERT INTO produto (nome, preco, estoque) VALUES
    ('Teclado mecânico', 250.00, 15),
    ('Mouse sem fio', 89.90, 40),
    ('Monitor 24 polegadas', 899.00, 8),
    ('SSD 1 TB', 459.90, 20),
    ('Pendrive 64 GB', 49.90, 0),
    ('Headset gamer', 329.00, 12);
