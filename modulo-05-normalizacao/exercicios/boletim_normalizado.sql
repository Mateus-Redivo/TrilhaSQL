-- As mesmas informações do boletim_bruto.sql, em 3FN.
-- Só abra depois de fazer o exercício 02: este arquivo é uma resposta possível.
-- Rode depois do boletim_bruto.sql.

SET NAMES utf8mb4;
USE boletim;

CREATE TABLE turma (
    nome  CHAR(2) PRIMARY KEY,
    turno VARCHAR(10) NOT NULL
);

CREATE TABLE aluno (
    matricula CHAR(7) PRIMARY KEY,
    nome      VARCHAR(100) NOT NULL,
    turma     CHAR(2) NOT NULL,
    FOREIGN KEY (turma) REFERENCES turma (nome)
);

CREATE TABLE disciplina (
    codigo    CHAR(3) PRIMARY KEY,
    nome      VARCHAR(50) NOT NULL,
    professor VARCHAR(100) NOT NULL
);

CREATE TABLE nota (
    matricula  CHAR(7) NOT NULL,
    disciplina CHAR(3) NOT NULL,
    bimestre   INT NOT NULL,
    valor      DECIMAL(4, 2) NOT NULL,
    PRIMARY KEY (matricula, disciplina, bimestre),
    FOREIGN KEY (matricula) REFERENCES aluno (matricula),
    FOREIGN KEY (disciplina) REFERENCES disciplina (codigo)
);

INSERT INTO turma VALUES ('2A', 'MANHA'), ('2B', 'TARDE');

INSERT INTO aluno VALUES
    ('2026001', 'Alice Prado', '2A'),
    ('2026002', 'Bernardo Luz', '2A'),
    ('2026003', 'Clara Neves', '2B');

INSERT INTO disciplina VALUES
    ('MAT', 'Matemática', 'Márcia Alves'),
    ('POR', 'Português', 'João Pires'),
    ('HIS', 'História', 'Renata Cruz');

INSERT INTO nota
    SELECT matricula, disciplina, bimestre, valor FROM boletim_bruto;
