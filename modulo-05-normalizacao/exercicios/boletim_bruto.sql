-- O boletim guardado numa tabela só, em 1FN e cheio de repetições.
-- Rode este arquivo inteiro: ele apaga e recria o banco "boletim".

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS boletim;
CREATE DATABASE boletim;
USE boletim;

CREATE TABLE boletim_bruto (
    matricula       CHAR(7)      NOT NULL,
    disciplina      CHAR(3)      NOT NULL,
    bimestre        INT          NOT NULL,
    aluno           VARCHAR(100) NOT NULL,
    turma           CHAR(2)      NOT NULL,
    turno           VARCHAR(10)  NOT NULL,
    nome_disciplina VARCHAR(50)  NOT NULL,
    professor       VARCHAR(100) NOT NULL,
    valor           DECIMAL(4, 2) NOT NULL,
    PRIMARY KEY (matricula, disciplina, bimestre)
);

INSERT INTO boletim_bruto VALUES
    ('2026001', 'MAT', 1, 'Alice Prado',  '2A', 'MANHA', 'Matemática', 'Márcia Alves', 8.00),
    ('2026001', 'MAT', 2, 'Alice Prado',  '2A', 'MANHA', 'Matemática', 'Márcia Alves', 7.50),
    ('2026001', 'POR', 1, 'Alice Prado',  '2A', 'MANHA', 'Português',  'João Pires',   9.00),
    ('2026002', 'MAT', 1, 'Bernardo Luz', '2A', 'MANHA', 'Matemática', 'Márcia Alves', 5.50),
    ('2026002', 'MAT', 2, 'Bernardo Luz', '2A', 'MANHA', 'Matemática', 'Márcia Alves', 6.00),
    ('2026003', 'HIS', 1, 'Clara Neves',  '2B', 'TARDE', 'História',   'Renata Cruz',  7.00);
