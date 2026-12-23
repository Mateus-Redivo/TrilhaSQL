-- Exercício 02 do módulo 01: os empréstimos da biblioteca, agora num banco.
-- Rode este arquivo inteiro. Ele apaga e recria o banco "biblioteca".

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS biblioteca;
CREATE DATABASE biblioteca;
USE biblioteca;

CREATE TABLE aluno (
    id    INT PRIMARY KEY AUTO_INCREMENT,
    nome  VARCHAR(100) NOT NULL,
    turma VARCHAR(5) NOT NULL
);

CREATE TABLE livro (
    id     INT PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(150) NOT NULL,
    autor  VARCHAR(100) NOT NULL
);

-- data_devolucao vazia (NULL) quer dizer que o livro ainda não voltou.
CREATE TABLE emprestimo (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    aluno_id        INT NOT NULL,
    livro_id        INT NOT NULL,
    data_emprestimo DATE NOT NULL,
    data_devolucao  DATE,
    FOREIGN KEY (aluno_id) REFERENCES aluno (id),
    FOREIGN KEY (livro_id) REFERENCES livro (id)
);

INSERT INTO aluno (nome, turma) VALUES
    ('Lucas Pereira', '2A'),
    ('Mariana Costa', '2B'),
    ('Rafael Nunes', '3A'),
    ('Júlia Alves', '1C'),
    ('Pedro Henrique', '2B');

INSERT INTO livro (titulo, autor) VALUES
    ('Dom Casmurro', 'Machado de Assis'),
    ('O Cortiço', 'Aluísio Azevedo'),
    ('Memórias Póstumas de Brás Cubas', 'Machado de Assis'),
    ('Capitães da Areia', 'Jorge Amado'),
    ('Vidas Secas', 'Graciliano Ramos'),
    ('A Hora da Estrela', 'Clarice Lispector');

INSERT INTO emprestimo (aluno_id, livro_id, data_emprestimo, data_devolucao) VALUES
    (1, 1, '2026-08-03', '2026-08-10'),
    (2, 2, '2026-08-04', NULL),
    (1, 3, '2026-08-05', NULL),
    (2, 4, '2026-08-06', '2026-08-12'),
    (3, 1, '2026-08-10', NULL),
    (1, 5, '2026-08-11', NULL),
    (4, 2, '2026-08-12', '2026-08-20'),
    (3, 6, '2026-08-13', NULL),
    (5, 5, '2026-08-14', NULL),
    (4, 1, '2026-08-15', NULL);
