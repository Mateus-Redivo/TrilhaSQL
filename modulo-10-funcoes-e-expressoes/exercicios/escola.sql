-- A escola completa, com dados. Rode o arquivo inteiro: ele recria o banco "escola".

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

ALTER TABLE turma
    MODIFY COLUMN nome VARCHAR(10) NOT NULL,
    MODIFY COLUMN ano_letivo INT NOT NULL,
    MODIFY COLUMN turno VARCHAR(10) NOT NULL,
    ADD CONSTRAINT uq_turma_nome_ano UNIQUE (nome, ano_letivo),
    ADD CONSTRAINT ck_turma_turno CHECK (turno IN ('MANHA', 'TARDE', 'NOITE'));

ALTER TABLE aluno
    MODIFY COLUMN matricula CHAR(7) NOT NULL,
    MODIFY COLUMN nome VARCHAR(100) NOT NULL,
    MODIFY COLUMN data_nascimento DATE NOT NULL,
    MODIFY COLUMN turma_id INT NOT NULL,
    ADD CONSTRAINT uq_aluno_matricula UNIQUE (matricula),
    ADD CONSTRAINT fk_aluno_turma FOREIGN KEY (turma_id) REFERENCES turma (id);

ALTER TABLE telefone_aluno
    ADD CONSTRAINT fk_telefone_aluno
        FOREIGN KEY (aluno_id) REFERENCES aluno (id) ON DELETE CASCADE;

ALTER TABLE professor
    MODIFY COLUMN codigo_funcional CHAR(4) NOT NULL,
    MODIFY COLUMN nome VARCHAR(100) NOT NULL,
    MODIFY COLUMN email VARCHAR(100) NOT NULL,
    ADD CONSTRAINT uq_professor_codigo UNIQUE (codigo_funcional);

ALTER TABLE disciplina
    MODIFY COLUMN codigo CHAR(3) NOT NULL,
    MODIFY COLUMN nome VARCHAR(50) NOT NULL,
    MODIFY COLUMN carga_horaria INT NOT NULL,
    MODIFY COLUMN professor_id INT NOT NULL,
    ADD CONSTRAINT uq_disciplina_codigo UNIQUE (codigo),
    ADD CONSTRAINT ck_disciplina_carga CHECK (carga_horaria > 0),
    ADD CONSTRAINT fk_disciplina_professor
        FOREIGN KEY (professor_id) REFERENCES professor (id);

ALTER TABLE nota
    MODIFY COLUMN valor DECIMAL(3, 1) NOT NULL,
    ADD CONSTRAINT ck_nota_bimestre CHECK (bimestre BETWEEN 1 AND 4),
    ADD CONSTRAINT ck_nota_valor CHECK (valor BETWEEN 0 AND 10),
    ADD CONSTRAINT fk_nota_aluno
        FOREIGN KEY (aluno_id) REFERENCES aluno (id) ON DELETE CASCADE,
    ADD CONSTRAINT fk_nota_disciplina
        FOREIGN KEY (disciplina_id) REFERENCES disciplina (id);

INSERT INTO turma (nome, ano_letivo, turno) VALUES
    ('2A', 2026, 'MANHA'), ('2B', 2026, 'TARDE'), ('1A', 2026, 'MANHA');

INSERT INTO professor (codigo_funcional, nome, email) VALUES
    ('P001', 'Márcia Alves', 'marcia@escola.com'),
    ('P002', 'João Pires', 'joao@escola.com'),
    ('P003', 'Renata Cruz', 'renata@escola.com'),
    ('P004', 'Sérgio Melo', 'sergio@escola.com');

INSERT INTO disciplina (codigo, nome, carga_horaria, professor_id) VALUES
    ('MAT', 'Matemática', 160, 1),
    ('POR', 'Português', 160, 2),
    ('HIS', 'História', 80, 3),
    ('GEO', 'Geografia', 80, 3),
    ('FIS', 'Física', 80, 1);

INSERT INTO aluno (matricula, nome, email, data_nascimento, turma_id) VALUES
    ('2026001', 'Alice Prado', 'alice@escola.com', '2009-03-12', 1),
    ('2026002', 'Bernardo Luz', 'bernardo@escola.com', '2009-08-30', 1),
    ('2026003', 'Clara Neves', NULL, '2008-11-05', 2),
    ('2026004', 'Davi Reis', 'davi@escola.com', '2009-01-17', 1),
    ('2026005', 'Élida Santos', 'elida@escola.com', '2009-06-21', 2),
    ('2026006', 'Fábio Moreira', NULL, '2008-12-02', 2),
    ('2026007', 'Giovana Lima', 'giovana@escola.com', '2010-02-14', 3),
    ('2026008', 'Heitor Dias', 'heitor@escola.com', '2010-07-09', 3),
    ('2026009', 'Isabela Rocha', 'isabela@escola.com', '2009-10-28', 1),
    ('2026010', 'João Pedro Alves', NULL, '2010-05-03', 3);

INSERT INTO telefone_aluno (aluno_id, telefone) VALUES
    (1, '(44) 99911-0001'), (1, '(44) 3025-7000'), (4, '(44) 99922-0002'), (7, '(43) 99933-0003');

INSERT INTO nota (aluno_id, disciplina_id, bimestre, valor) VALUES
    (1, 1, 1, 8.0), (1, 1, 2, 7.5), (1, 2, 1, 9.0), (1, 2, 2, 8.5),
    (2, 1, 1, 5.5), (2, 1, 2, 6.0), (2, 2, 1, 7.0), (2, 2, 2, 6.5),
    (3, 1, 1, 4.0), (3, 1, 2, 5.0), (3, 2, 1, 7.0), (3, 3, 1, 8.0),
    (4, 1, 1, 9.5), (4, 1, 2, 10.0), (4, 2, 1, 8.0),
    (5, 1, 1, 6.0), (5, 3, 1, 9.0), (5, 4, 1, 8.5),
    (6, 1, 1, 3.5), (6, 2, 1, 5.0),
    (7, 1, 1, 7.0), (7, 2, 1, 9.5),
    (8, 1, 1, 6.5),
    (9, 1, 1, 10.0), (9, 2, 1, 9.0), (9, 3, 1, 7.5);
