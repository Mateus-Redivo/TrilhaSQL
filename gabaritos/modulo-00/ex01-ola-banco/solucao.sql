-- Gabarito do exercício 01 do módulo 00.
-- O banco do exemplo com outro nome (minha_loja) e dois produtos a mais.

SET NAMES utf8mb4;

-- O nome muda nas três linhas, senão o script apagaria o banco "loja" do exemplo.
DROP DATABASE IF EXISTS minha_loja;
CREATE DATABASE minha_loja;
USE minha_loja;

CREATE TABLE produto (
    id      INT PRIMARY KEY AUTO_INCREMENT,
    nome    VARCHAR(100) NOT NULL,
    preco   DECIMAL(10, 2) NOT NULL,
    estoque INT NOT NULL
);

-- Os dois produtos novos entram no fim da mesma lista:
-- vírgula depois do Headset, ponto e vírgula só depois do último.
INSERT INTO produto (nome, preco, estoque) VALUES
    ('Teclado mecânico', 250.00, 15),
    ('Mouse sem fio', 89.90, 40),
    ('Monitor 24 polegadas', 899.00, 8),
    ('SSD 1 TB', 459.90, 20),
    ('Pendrive 64 GB', 49.90, 0),
    ('Headset gamer', 329.00, 12),
    ('Webcam Full HD', 279.00, 0),
    ('Mousepad grande', 59.90, 60);

-- 1. Quantos produtos existem: agora são 8.
-- Resultado esperado:
-- +----------+
-- | COUNT(*) |
-- +----------+
-- |        8 |
-- +----------+
SELECT COUNT(*) FROM produto;

-- 2. Produtos abaixo de 100: o Mousepad entra na lista.
-- Resultado esperado:
-- +-----------------+-------+
-- | nome            | preco |
-- +-----------------+-------+
-- | Mouse sem fio   | 89.90 |
-- | Pendrive 64 GB  | 49.90 |
-- | Mousepad grande | 59.90 |
-- +-----------------+-------+
SELECT nome, preco FROM produto WHERE preco < 100;

-- 3. Produtos acima de 300: só o sinal e o número mudam.
-- Resultado esperado:
-- +----------------------+--------+
-- | nome                 | preco  |
-- +----------------------+--------+
-- | Monitor 24 polegadas | 899.00 |
-- | SSD 1 TB             | 459.90 |
-- | Headset gamer        | 329.00 |
-- +----------------------+--------+
SELECT nome, preco FROM produto WHERE preco > 300;

-- 4. Produtos sem estoque: outra coluna no WHERE, e só o nome no SELECT.
-- Resultado esperado:
-- +----------------+
-- | nome           |
-- +----------------+
-- | Pendrive 64 GB |
-- | Webcam Full HD |
-- +----------------+
SELECT nome FROM produto WHERE estoque = 0;

-- Desafio extra: estoque menor que 10.
-- Resultado esperado:
-- +----------------------+---------+
-- | nome                 | estoque |
-- +----------------------+---------+
-- | Monitor 24 polegadas |       8 |
-- | Pendrive 64 GB       |       0 |
-- | Webcam Full HD       |       0 |
-- +----------------------+---------+
SELECT nome, estoque FROM produto WHERE estoque < 10;
