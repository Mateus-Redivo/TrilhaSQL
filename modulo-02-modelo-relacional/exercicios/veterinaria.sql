-- Exercício 03 do módulo 02: a clínica veterinária.
-- Rode este arquivo inteiro. Ele apaga e recria o banco "veterinaria".

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS veterinaria;
CREATE DATABASE veterinaria;
USE veterinaria;

-- O peso pode ficar vazio: nem todo animal foi pesado.
CREATE TABLE animal (
    id      INT PRIMARY KEY AUTO_INCREMENT,
    nome    VARCHAR(50) NOT NULL,
    especie VARCHAR(30) NOT NULL,
    peso    DECIMAL(5, 2)
);

-- Chave primária composta: as três colunas juntas identificam uma aplicação.
CREATE TABLE vacina_aplicada (
    animal_id      INT NOT NULL,
    vacina         VARCHAR(50) NOT NULL,
    data_aplicacao DATE NOT NULL,
    PRIMARY KEY (animal_id, vacina, data_aplicacao)
);

INSERT INTO animal (nome, especie, peso) VALUES
    ('Thor', 'cachorro', 32.50),
    ('Mia', 'gato', NULL),
    ('Pipoca', 'coelho', 1.80),
    ('Luna', 'gato', 4.20);

INSERT INTO vacina_aplicada (animal_id, vacina, data_aplicacao) VALUES
    (1, 'V10', '2026-03-10'),
    (1, 'Antirrábica', '2026-03-10'),
    (2, 'V4', '2026-04-02'),
    (4, 'V4', '2026-05-15');
