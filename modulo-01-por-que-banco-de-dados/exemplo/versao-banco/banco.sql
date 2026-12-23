-- Módulo 01: as mesmas vendas da planilha, agora num banco de dados.
-- Rode este arquivo inteiro. Ele apaga e recria o banco "loja".
-- A sintaxe de cada comando é explicada a partir do módulo 06; aqui o
-- que importa é comparar o resultado com a planilha.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS loja;
CREATE DATABASE loja;
USE loja;

-- Cada cliente aparece UMA vez, com um e-mail que não se repete.
CREATE TABLE cliente (
    id     INT PRIMARY KEY AUTO_INCREMENT,
    nome   VARCHAR(100) NOT NULL,
    email  VARCHAR(100) NOT NULL UNIQUE,
    cidade VARCHAR(50) NOT NULL
);

-- Cada produto aparece UMA vez, com um preço que precisa ser número e positivo.
CREATE TABLE produto (
    id    INT PRIMARY KEY AUTO_INCREMENT,
    nome  VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    CONSTRAINT preco_positivo CHECK (preco > 0)
);

-- Uma venda só aponta para um cliente e um produto que existem.
-- O total não é guardado: ele é calculado na hora, então nunca fica errado.
CREATE TABLE venda (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    data_venda DATE NOT NULL,
    cliente_id INT NOT NULL,
    produto_id INT NOT NULL,
    quantidade INT NOT NULL,
    CONSTRAINT quantidade_positiva CHECK (quantidade > 0),
    FOREIGN KEY (cliente_id) REFERENCES cliente (id),
    FOREIGN KEY (produto_id) REFERENCES produto (id)
);

INSERT INTO cliente (nome, email, cidade) VALUES
    ('Ana Souza', 'ana.souza@email.com', 'Maringá'),
    ('Bruno Lima', 'bruno.lima@email.com', 'Londrina'),
    ('Carla Mendes', 'carla@email.com', 'São Paulo'),
    ('Diego Rocha', 'diego.rocha@email.com', 'Curitiba'),
    ('Elisa Martins', 'elisa.m@email.com', 'Campinas');

INSERT INTO produto (nome, preco) VALUES
    ('Teclado mecânico', 250.00),
    ('Mouse sem fio', 89.90),
    ('Monitor 24 polegadas', 899.00),
    ('SSD 1 TB', 459.90),
    ('Headset gamer', 329.00),
    ('Pendrive 64 GB', 49.90);

-- As vendas válidas da planilha. As linhas com data impossível, preço por
-- extenso e quantidade negativa ficaram de fora: o banco não as aceitaria
-- (o consultas.sql tenta gravá-las, e você vê a recusa).
INSERT INTO venda (data_venda, cliente_id, produto_id, quantidade) VALUES
    ('2026-03-05', 1, 1, 1),
    ('2026-03-05', 2, 2, 2),
    ('2026-03-12', 1, 2, 1),
    ('2026-03-18', 3, 3, 1),
    ('2026-04-02', 2, 4, 1),
    ('2026-04-09', 1, 5, 1),
    ('2026-04-15', 4, 2, 3),
    ('2026-05-03', 5, 4, 2);
