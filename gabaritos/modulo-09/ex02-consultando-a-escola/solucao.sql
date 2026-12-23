-- Gabarito do exercício 02 do módulo 09.
-- Rode antes o escola.sql da pasta de exercícios do módulo.

USE escola;

-- a)
-- Resultado esperado:
-- +-------------------+-----------+
-- | nome              | matricula |
-- +-------------------+-----------+
-- | Alice Prado       | 2026001   |
-- | Bernardo Luz      | 2026002   |
-- | Clara Neves       | 2026003   |
-- | Davi Reis         | 2026004   |
-- | Élida Santos      | 2026005   |
-- | Fábio Moreira     | 2026006   |
-- | Giovana Lima      | 2026007   |
-- | Heitor Dias       | 2026008   |
-- | Isabela Rocha     | 2026009   |
-- | João Pedro Alves  | 2026010   |
-- +-------------------+-----------+
SELECT nome, matricula FROM aluno ORDER BY nome;

-- b)
-- Resultado esperado:
-- +--------+-------------+---------------+
-- | codigo | nome        | carga_horaria |
-- +--------+-------------+---------------+
-- | MAT    | Matemática  |           160 |
-- | POR    | Português   |           160 |
-- | FIS    | Física      |            80 |
-- | GEO    | Geografia   |            80 |
-- | HIS    | História    |            80 |
-- +--------+-------------+---------------+
SELECT codigo, nome, carga_horaria FROM disciplina ORDER BY carga_horaria DESC, nome;

-- c)
-- Resultado esperado:
-- +---------------+-----------------+
-- | nome          | data_nascimento |
-- +---------------+-----------------+
-- | Davi Reis     | 2009-01-17      |
-- | Alice Prado   | 2009-03-12      |
-- | Élida Santos  | 2009-06-21      |
-- | Bernardo Luz  | 2009-08-30      |
-- | Isabela Rocha | 2009-10-28      |
-- +---------------+-----------------+
SELECT nome, data_nascimento FROM aluno
WHERE data_nascimento >= '2009-01-01' AND data_nascimento < '2010-01-01'
ORDER BY data_nascimento;

-- d)
-- Resultado esperado:
-- +----------+---------------+----------+-------+
-- | aluno_id | disciplina_id | bimestre | valor |
-- +----------+---------------+----------+-------+
-- |        6 |             1 |        1 |   3.5 |
-- |        3 |             1 |        1 |   4.0 |
-- |        3 |             1 |        2 |   5.0 |
-- |        6 |             2 |        1 |   5.0 |
-- |        2 |             1 |        1 |   5.5 |
-- +----------+---------------+----------+-------+
SELECT aluno_id, disciplina_id, bimestre, valor FROM nota
WHERE valor < 6 ORDER BY valor, aluno_id;

-- e)
-- Resultado esperado:
-- +-------------------+
-- | nome              |
-- +-------------------+
-- | Clara Neves       |
-- | Fábio Moreira     |
-- | João Pedro Alves  |
-- +-------------------+
SELECT nome FROM aluno WHERE email IS NULL ORDER BY nome;
