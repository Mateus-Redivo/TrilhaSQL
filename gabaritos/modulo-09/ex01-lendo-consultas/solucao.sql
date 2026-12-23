-- Gabarito do exercício 01 do módulo 09.
-- Rode antes o escola.sql da pasta de exercícios do módulo.

USE escola;

-- A. Só as de 160 horas. BETWEEN e >= incluiriam o 80; o > não.
-- Resultado esperado:
-- +-------------+
-- | nome        |
-- +-------------+
-- | Matemática  |
-- | Português   |
-- +-------------+
SELECT nome FROM disciplina WHERE carga_horaria > 80;

-- B. Nomes terminados em "a".
-- Resultado esperado:
-- +----------------+
-- | nome           |
-- +----------------+
-- | Fábio Moreira  |
-- | Giovana Lima   |
-- | Isabela Rocha  |
-- +----------------+
SELECT nome FROM aluno WHERE nome LIKE '%a' ORDER BY nome;

-- C. É turma 1 OU (turma 2 E sem e-mail).
-- Resultado esperado:
-- +----------------+
-- | nome           |
-- +----------------+
-- | Alice Prado    |
-- | Bernardo Luz   |
-- | Clara Neves    |
-- | Davi Reis      |
-- | Fábio Moreira  |
-- | Isabela Rocha  |
-- +----------------+
SELECT nome FROM aluno WHERE turma_id = 1 OR turma_id = 2 AND email IS NULL ORDER BY nome;

-- D. Os três mais novos.
-- Resultado esperado:
-- +-------------------+-----------------+
-- | nome              | data_nascimento |
-- +-------------------+-----------------+
-- | Heitor Dias       | 2010-07-09      |
-- | João Pedro Alves  | 2010-05-03      |
-- | Giovana Lima      | 2010-02-14      |
-- +-------------------+-----------------+
SELECT nome, data_nascimento FROM aluno ORDER BY data_nascimento DESC LIMIT 3;

-- E. Clara e Fábio são da turma 2, mas não têm e-mail: NULL <> 'x' é "não sei".
-- Resultado esperado:
-- +---------------+
-- | nome          |
-- +---------------+
-- | Élida Santos  |
-- +---------------+
SELECT nome FROM aluno WHERE email <> 'alice@escola.com' AND turma_id = 2;

-- F.
-- Resultado esperado:
-- +----------+
-- | bimestre |
-- +----------+
-- |        1 |
-- |        2 |
-- +----------+
SELECT DISTINCT bimestre FROM nota ORDER BY bimestre;
