-- Gabarito do exercício 02 do módulo 06.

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

-- Resultado esperado:
-- +------------------+
-- | Tables_in_escola |
-- +------------------+
-- | aluno            |
-- | disciplina       |
-- | nota             |
-- | professor        |
-- | telefone_aluno   |
-- | turma            |
-- +------------------+
SHOW TABLES;

-- Resultado esperado:
-- +---------------+--------------+------+-----+---------+-------+
-- | Field         | Type         | Null | Key | Default | Extra |
-- +---------------+--------------+------+-----+---------+-------+
-- | aluno_id      | int          | NO   | PRI | NULL    |       |
-- | disciplina_id | int          | NO   | PRI | NULL    |       |
-- | bimestre      | int          | NO   | PRI | NULL    |       |
-- | valor         | decimal(3,1) | YES  |     | NULL    |       |
-- +---------------+--------------+------+-----+---------+-------+
DESCRIBE nota;
