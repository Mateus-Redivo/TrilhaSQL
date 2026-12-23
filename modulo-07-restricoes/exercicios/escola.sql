-- A escola como ficou no módulo 06, sem restrições, com alguns dados.
-- Rode este arquivo inteiro antes de começar o exercício.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS escola;
CREATE DATABASE escola;
USE escola;

CREATE TABLE turma (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    nome       VARCHAR(10),
    ano_letivo INT,
    turno      VARCHAR(10)
);

CREATE TABLE aluno (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    matricula       CHAR(7),
    nome            VARCHAR(100),
    email           VARCHAR(100),
    data_nascimento DATE,
    turma_id        INT
);

CREATE TABLE telefone_aluno (
    aluno_id INT,
    telefone VARCHAR(20),
    PRIMARY KEY (aluno_id, telefone)
);

CREATE TABLE professor (
    id               INT PRIMARY KEY AUTO_INCREMENT,
    codigo_funcional CHAR(4),
    nome             VARCHAR(100),
    email            VARCHAR(100)
);

CREATE TABLE disciplina (
    id            INT PRIMARY KEY AUTO_INCREMENT,
    codigo        CHAR(3),
    nome          VARCHAR(50),
    carga_horaria INT,
    professor_id  INT
);

CREATE TABLE nota (
    aluno_id      INT,
    disciplina_id INT,
    bimestre      INT,
    valor         DECIMAL(3, 1),
    PRIMARY KEY (aluno_id, disciplina_id, bimestre)
);

INSERT INTO turma (nome, ano_letivo, turno) VALUES ('2A', 2026, 'MANHA'), ('2B', 2026, 'TARDE');
INSERT INTO professor (codigo_funcional, nome, email) VALUES
    ('P001', 'Márcia Alves', 'marcia@escola.com'),
    ('P002', 'João Pires', 'joao@escola.com');
INSERT INTO disciplina (codigo, nome, carga_horaria, professor_id) VALUES
    ('MAT', 'Matemática', 160, 1), ('POR', 'Português', 160, 2);
INSERT INTO aluno (matricula, nome, email, data_nascimento, turma_id) VALUES
    ('2026001', 'Alice Prado', 'alice@escola.com', '2009-03-12', 1),
    ('2026002', 'Bernardo Luz', 'bernardo@escola.com', '2009-08-30', 1),
    ('2026003', 'Clara Neves', 'clara@escola.com', '2008-11-05', 2);
INSERT INTO telefone_aluno VALUES (1, '(44) 99911-0001');
INSERT INTO nota VALUES (1, 1, 1, 8.0), (2, 1, 1, 5.5);
