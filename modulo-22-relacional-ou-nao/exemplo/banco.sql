-- Módulo 22: o meio-termo. Colunas para o que todo produto tem,
-- JSON para o que varia. Rode o arquivo inteiro.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS hibrido;
CREATE DATABASE hibrido;
USE hibrido;

CREATE TABLE categoria (
    id   INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    CONSTRAINT uq_categoria_nome UNIQUE (nome)
);

CREATE TABLE produto (
    id           INT PRIMARY KEY AUTO_INCREMENT,
    categoria_id INT NOT NULL,
    nome         VARCHAR(100) NOT NULL,
    preco        DECIMAL(10, 2) NOT NULL,
    atributos    JSON NOT NULL,
    CONSTRAINT ck_produto_preco CHECK (preco >= 0),
    CONSTRAINT fk_produto_categoria FOREIGN KEY (categoria_id) REFERENCES categoria (id)
);

INSERT INTO categoria (nome) VALUES ('Vestuário'), ('Informática');

INSERT INTO produto (categoria_id, nome, preco, atributos) VALUES
    (1, 'Camiseta', 59.90, '{"tamanho": "M", "cores": ["azul", "preto"]}'),
    (1, 'Calça', 99.00, '{"tamanho": "42", "cores": ["preto"]}'),
    (2, 'Notebook', 3999.00, '{"memoria_gb": 16, "processador": "Ryzen 5"}'),
    (2, 'Tablet', 1500.00, '{"memoria_gb": 8}');
