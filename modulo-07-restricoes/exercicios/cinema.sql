-- O cinema sem chaves estrangeiras: você vai acrescentá-las no exercício 03.
-- Rode este arquivo inteiro.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS cinema;
CREATE DATABASE cinema;
USE cinema;

CREATE TABLE filme (
    id     INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(100) NOT NULL
);
CREATE TABLE sala (
    numero      INT PRIMARY KEY,
    capacidade  INT NOT NULL
);
CREATE TABLE cliente (
    id   INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL
);
CREATE TABLE sessao (
    id          INT PRIMARY KEY AUTO_INCREMENT,
    filme_id    INT NOT NULL,
    sala_numero INT NOT NULL,
    inicio      DATETIME NOT NULL
);
CREATE TABLE ingresso (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    sessao_id  INT NOT NULL,
    poltrona   CHAR(3) NOT NULL,
    cliente_id INT,
    preco      DECIMAL(6, 2) NOT NULL
);

INSERT INTO filme (titulo) VALUES ('A Longa Estrada'), ('Noite de Verão');
INSERT INTO sala VALUES (1, 80), (2, 40);
INSERT INTO cliente (nome) VALUES ('Lia Campos'), ('Rui Barros');
INSERT INTO sessao (filme_id, sala_numero, inicio) VALUES
    (1, 1, '2026-09-10 19:00:00'),
    (2, 2, '2026-09-10 21:00:00');
INSERT INTO ingresso (sessao_id, poltrona, cliente_id, preco) VALUES
    (1, 'A01', 1, 30.00),
    (1, 'A02', 2, 30.00),
    (2, 'B05', 1, 24.00),
    (2, 'B06', NULL, 24.00);
