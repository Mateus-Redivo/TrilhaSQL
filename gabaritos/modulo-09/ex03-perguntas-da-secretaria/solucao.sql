-- Gabarito do exercício 03 do módulo 09.
-- Rode antes o escola.sql da pasta de exercícios do módulo.

USE escola;

-- a)
-- Resultado esperado:
-- +-------------------+----------+-------+
-- | nome              | turma_id | email |
-- +-------------------+----------+-------+
-- | Clara Neves       |        2 | NULL  |
-- | Fábio Moreira     |        2 | NULL  |
-- | João Pedro Alves  |        3 | NULL  |
-- +-------------------+----------+-------+
SELECT nome, turma_id, email FROM aluno
WHERE turma_id IN (2, 3) AND email IS NULL ORDER BY nome;

-- b) Sem os parênteses, o OR soltaria o filtro do bimestre.
-- Resultado esperado:
-- +----------+---------------+-------+
-- | aluno_id | disciplina_id | valor |
-- +----------+---------------+-------+
-- |        6 |             1 |   3.5 |
-- |        3 |             1 |   4.0 |
-- |        4 |             1 |   9.5 |
-- |        7 |             2 |   9.5 |
-- |        9 |             1 |  10.0 |
-- +----------+---------------+-------+
SELECT aluno_id, disciplina_id, valor FROM nota
WHERE bimestre = 1 AND (valor < 5 OR valor >= 9.5)
ORDER BY valor, aluno_id, disciplina_id;

-- c)
-- Resultado esperado:
-- +-------------------+
-- | nome              |
-- +-------------------+
-- | João Pedro Alves  |
-- +-------------------+
SELECT nome FROM aluno WHERE nome LIKE '% % %';

-- d) A turma 1 é a 2A. Quem não tem e-mail também não é de fora do domínio.
-- Resultado esperado:
-- +-------------------+-------+
-- | nome              | email |
-- +-------------------+-------+
-- | Clara Neves       | NULL  |
-- | Fábio Moreira     | NULL  |
-- | João Pedro Alves  | NULL  |
-- +-------------------+-------+
SELECT nome, email FROM aluno
WHERE email IS NULL OR email NOT LIKE '%@escola.com'
ORDER BY nome;

-- e) Ordenados do mais velho para o mais novo, pulando os três primeiros.
-- Resultado esperado:
-- +---------------+-----------------+
-- | nome          | data_nascimento |
-- +---------------+-----------------+
-- | Alice Prado   | 2009-03-12      |
-- | Élida Santos  | 2009-06-21      |
-- | Bernardo Luz  | 2009-08-30      |
-- +---------------+-----------------+
SELECT nome, data_nascimento FROM aluno ORDER BY data_nascimento LIMIT 3 OFFSET 3;
