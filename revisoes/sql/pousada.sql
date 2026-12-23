-- A pousada das revisões de SQL. Rode o arquivo inteiro.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS pousada;
CREATE DATABASE pousada;
USE pousada;

CREATE TABLE categoria (
    id     INT PRIMARY KEY AUTO_INCREMENT,
    nome   VARCHAR(30) NOT NULL UNIQUE,
    diaria DECIMAL(8, 2) NOT NULL CHECK (diaria > 0)
);
CREATE TABLE quarto (
    numero       INT PRIMARY KEY,
    categoria_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES categoria (id)
);
CREATE TABLE hospede (
    id   INT PRIMARY KEY AUTO_INCREMENT,
    cpf  CHAR(11) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL
);
CREATE TABLE reserva (
    id            INT PRIMARY KEY AUTO_INCREMENT,
    hospede_id    INT NOT NULL,
    quarto_numero INT NOT NULL,
    entrada       DATE NOT NULL,
    saida         DATE NOT NULL,
    status        VARCHAR(12) NOT NULL DEFAULT 'CONFIRMADA',
    CHECK (saida > entrada),
    CHECK (status IN ('CONFIRMADA', 'ENCERRADA', 'CANCELADA')),
    FOREIGN KEY (hospede_id) REFERENCES hospede (id),
    FOREIGN KEY (quarto_numero) REFERENCES quarto (numero)
);

INSERT INTO categoria (nome, diaria) VALUES ('Simples', 150.00), ('Casal', 220.00), ('Família', 340.00);
INSERT INTO quarto VALUES (101, 1), (102, 1), (201, 2), (202, 2), (301, 3);
INSERT INTO hospede (cpf, nome) VALUES
    ('11111111111', 'Marina Alves'), ('22222222222', 'Otávio Reis'),
    ('33333333333', 'Paula Nunes'), ('44444444444', 'Rui Barros');
INSERT INTO reserva (hospede_id, quarto_numero, entrada, saida, status) VALUES
    (1, 201, '2026-07-02', '2026-07-05', 'ENCERRADA'),
    (2, 101, '2026-07-10', '2026-07-11', 'ENCERRADA'),
    (1, 301, '2026-08-01', '2026-08-08', 'ENCERRADA'),
    (3, 202, '2026-08-15', '2026-08-17', 'CANCELADA'),
    (3, 201, '2026-09-20', '2026-09-24', 'CONFIRMADA');
