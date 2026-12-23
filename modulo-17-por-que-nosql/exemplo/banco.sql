-- Módulo 17: o catálogo com atributos que mudam de produto para produto,
-- modelado de três jeitos no MySQL. Rode o arquivo inteiro.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS catalogo;
CREATE DATABASE catalogo;
USE catalogo;

-- Jeito 1: uma coluna para cada atributo possível.
CREATE TABLE produto_colunas (
    id         INT PRIMARY KEY,
    nome       VARCHAR(100) NOT NULL,
    preco      DECIMAL(10, 2) NOT NULL,
    tamanho    VARCHAR(5),
    cor        VARCHAR(20),
    memoria_gb INT,
    processador VARCHAR(40),
    paginas    INT,
    autor      VARCHAR(100)
);

INSERT INTO produto_colunas (id, nome, preco, tamanho, cor) VALUES (1, 'Camiseta', 59.90, 'M', 'azul');
INSERT INTO produto_colunas (id, nome, preco, memoria_gb, processador) VALUES (2, 'Notebook', 3999.00, 16, 'Ryzen 5');
INSERT INTO produto_colunas (id, nome, preco, paginas, autor) VALUES (3, 'Romance', 45.00, 320, 'M. Ribeiro');

-- Jeito 2: EAV (entidade, atributo, valor). Uma linha por atributo.
CREATE TABLE produto (
    id    INT PRIMARY KEY,
    nome  VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL
);
CREATE TABLE atributo (
    produto_id INT NOT NULL,
    nome       VARCHAR(40) NOT NULL,
    valor      VARCHAR(100) NOT NULL,
    PRIMARY KEY (produto_id, nome),
    FOREIGN KEY (produto_id) REFERENCES produto (id)
);

INSERT INTO produto VALUES (1, 'Camiseta', 59.90), (2, 'Notebook', 3999.00), (3, 'Romance', 45.00);
INSERT INTO atributo VALUES
    (1, 'tamanho', 'M'), (1, 'cor', 'azul'),
    (2, 'memoria_gb', '16'), (2, 'processador', 'Ryzen 5'),
    (3, 'paginas', '320'), (3, 'autor', 'M. Ribeiro');

-- Jeito 3: uma coluna JSON.
CREATE TABLE produto_json (
    id        INT PRIMARY KEY,
    nome      VARCHAR(100) NOT NULL,
    preco     DECIMAL(10, 2) NOT NULL,
    atributos JSON NOT NULL
);

INSERT INTO produto_json VALUES
    (1, 'Camiseta', 59.90, '{"tamanho": "M", "cor": "azul"}'),
    (2, 'Notebook', 3999.00, '{"memoria_gb": 16, "processador": "Ryzen 5"}'),
    (3, 'Romance', 45.00, '{"paginas": 320, "autor": "M. Ribeiro"}');
