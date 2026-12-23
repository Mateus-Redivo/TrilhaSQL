-- Uma biblioteca com 20 mil empréstimos. Rode o arquivo inteiro.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS biblioteca_grande;
CREATE DATABASE biblioteca_grande;
USE biblioteca_grande;

CREATE TABLE leitor (
    id    INT PRIMARY KEY,
    cpf   CHAR(11) NOT NULL,
    nome  VARCHAR(100) NOT NULL,
    cidade VARCHAR(50) NOT NULL
);

CREATE TABLE emprestimo (
    id              INT PRIMARY KEY AUTO_INCREMENT,
    leitor_id       INT NOT NULL,
    livro_codigo    CHAR(8) NOT NULL,
    data_retirada   DATE NOT NULL,
    data_devolucao  DATE,
    FOREIGN KEY (leitor_id) REFERENCES leitor (id)
);

SET SESSION cte_max_recursion_depth = 100000;

INSERT INTO leitor
WITH RECURSIVE n AS (SELECT 1 AS i UNION ALL SELECT i + 1 FROM n WHERE i < 2000)
SELECT i, LPAD(i, 11, '0'), CONCAT('Leitor ', i),
       ELT(i % 4 + 1, 'Maringá', 'Londrina', 'Curitiba', 'Cascavel')
FROM n;

INSERT INTO emprestimo (leitor_id, livro_codigo, data_retirada, data_devolucao)
WITH RECURSIVE n AS (SELECT 1 AS i UNION ALL SELECT i + 1 FROM n WHERE i < 20000)
SELECT i % 2000 + 1,
       CONCAT('LV', LPAD(i % 500, 6, '0')),
       DATE('2024-01-01') + INTERVAL i % 900 DAY,
       IF(i % 50 = 0, NULL, DATE('2024-01-01') + INTERVAL i % 900 + 7 DAY)
FROM n;

ANALYZE TABLE leitor, emprestimo;
