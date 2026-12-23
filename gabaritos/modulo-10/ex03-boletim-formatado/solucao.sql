-- Gabarito do exercício 03 do módulo 10.
-- Rode antes o escola.sql da pasta de exercícios do módulo.

USE escola;

-- Resultado esperado:
-- +----------+-------+----------+-------------+--------------+
-- | aluno_id | valor | conceito | situacao    | falta_para_6 |
-- +----------+-------+----------+-------------+--------------+
-- |        9 |  10.0 | A        | aprovado    |          0.0 |
-- |        4 |   9.5 | A        | aprovado    |          0.0 |
-- |        1 |   8.0 | B        | aprovado    |          0.0 |
-- |        7 |   7.0 | B        | aprovado    |          0.0 |
-- |        8 |   6.5 | C        | aprovado    |          0.0 |
-- |        5 |   6.0 | C        | aprovado    |          0.0 |
-- |        2 |   5.5 | C        | recuperacao |          0.5 |
-- |        3 |   4.0 | D        | recuperacao |          2.0 |
-- |        6 |   3.5 | D        | recuperacao |          2.5 |
-- +----------+-------+----------+-------------+--------------+
SELECT aluno_id,
       valor,
       CASE
           WHEN valor >= 9 THEN 'A'
           WHEN valor >= 7 THEN 'B'
           WHEN valor >= 5 THEN 'C'
           ELSE 'D'
       END AS conceito,
       CASE WHEN valor >= 6 THEN 'aprovado' ELSE 'recuperacao' END AS situacao,
       GREATEST(6 - valor, 0) AS falta_para_6
FROM nota
WHERE disciplina_id = 1 AND bimestre = 1
ORDER BY conceito, valor DESC, aluno_id;
