-- Conferência do exercício 02 do módulo 01.
-- Rode antes o biblioteca.sql da pasta de exercícios do módulo.
-- As consultas são as do enunciado, com os resultados reais.

USE biblioteca;

-- Parte 1

-- 1. Todos os alunos.
-- Resultado esperado:
-- +----+----------------+-------+
-- | id | nome           | turma |
-- +----+----------------+-------+
-- |  1 | Lucas Pereira  | 2A    |
-- |  2 | Mariana Costa  | 2B    |
-- |  3 | Rafael Nunes   | 3A    |
-- |  4 | Júlia Alves    | 1C    |
-- |  5 | Pedro Henrique | 2B    |
-- +----+----------------+-------+
SELECT * FROM aluno;

-- 2. Livros que estão emprestados agora (ainda não devolvidos).
-- Resultado esperado:
-- +------------------------------------+----------------+-----------------+
-- | titulo                             | aluno          | data_emprestimo |
-- +------------------------------------+----------------+-----------------+
-- | O Cortiço                          | Mariana Costa  | 2026-08-04      |
-- | Memórias Póstumas de Brás Cubas    | Lucas Pereira  | 2026-08-05      |
-- | Dom Casmurro                       | Rafael Nunes   | 2026-08-10      |
-- | Vidas Secas                        | Lucas Pereira  | 2026-08-11      |
-- | A Hora da Estrela                  | Rafael Nunes   | 2026-08-13      |
-- | Vidas Secas                        | Pedro Henrique | 2026-08-14      |
-- | Dom Casmurro                       | Júlia Alves    | 2026-08-15      |
-- +------------------------------------+----------------+-----------------+
SELECT l.titulo, a.nome AS aluno, e.data_emprestimo
FROM emprestimo e
JOIN livro l ON l.id = e.livro_id
JOIN aluno a ON a.id = e.aluno_id
WHERE e.data_devolucao IS NULL
ORDER BY e.data_emprestimo;

-- 3. Quantos empréstimos cada aluno fez.
-- Resultado esperado:
-- +----------------+-------------+
-- | aluno          | emprestimos |
-- +----------------+-------------+
-- | Lucas Pereira  |           3 |
-- | Júlia Alves    |           2 |
-- | Mariana Costa  |           2 |
-- | Rafael Nunes   |           2 |
-- | Pedro Henrique |           1 |
-- +----------------+-------------+
SELECT a.nome AS aluno, COUNT(*) AS emprestimos
FROM emprestimo e
JOIN aluno a ON a.id = e.aluno_id
GROUP BY a.nome
ORDER BY emprestimos DESC, a.nome;

-- 4. Os livros do Machado de Assis.
-- Resultado esperado:
-- +------------------------------------+
-- | titulo                             |
-- +------------------------------------+
-- | Dom Casmurro                       |
-- | Memórias Póstumas de Brás Cubas    |
-- +------------------------------------+
SELECT titulo FROM livro WHERE autor = 'Machado de Assis';

-- Parte 2

-- 5. Empréstimo em 35 de agosto.
-- Resultado esperado: erro 1292
INSERT INTO emprestimo (aluno_id, livro_id, data_emprestimo)
VALUES (3, 1, '2026-08-35');

-- 6. Aluno sem nome, como a linha 9 da planilha.
-- Resultado esperado: erro 1048
INSERT INTO aluno (nome, turma) VALUES (NULL, '2B');

-- 7. Empréstimo de um livro que não existe.
-- Resultado esperado: erro 1452
INSERT INTO emprestimo (aluno_id, livro_id, data_emprestimo)
VALUES (1, 99, '2026-08-16');

-- 8. Devolução antes do empréstimo, como a linha 8 da planilha.
-- Resultado esperado: 1 linha afetada
INSERT INTO emprestimo (aluno_id, livro_id, data_emprestimo, data_devolucao)
VALUES (3, 6, '2026-08-13', '2026-08-09');

-- Conferência final: 10 empréstimos do script mais o da tentativa 8.
-- Resultado esperado:
-- +-------+
-- | total |
-- +-------+
-- |    11 |
-- +-------+
SELECT COUNT(*) AS total FROM emprestimo;
