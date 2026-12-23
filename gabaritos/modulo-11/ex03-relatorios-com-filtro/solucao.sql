-- Gabarito do exercício 03 do módulo 11.
-- Rode antes o streaming.sql da pasta de exercícios do módulo.

USE streaming;

-- a)
-- Resultado esperado:
-- +-----------+-------------+
-- | musica_id | reproducoes |
-- +-----------+-------------+
-- |         3 |           5 |
-- |         1 |           4 |
-- |         5 |           3 |
-- +-----------+-------------+
SELECT musica_id, COUNT(*) AS reproducoes FROM reproducao
GROUP BY musica_id ORDER BY reproducoes DESC, musica_id LIMIT 3;

-- b)
-- Resultado esperado:
-- +-----------+----------+
-- | musica_id | ouvintes |
-- +-----------+----------+
-- |         1 |        3 |
-- |         3 |        3 |
-- |         5 |        2 |
-- |        11 |        2 |
-- +-----------+----------+
SELECT musica_id, COUNT(DISTINCT usuario_id) AS ouvintes FROM reproducao
GROUP BY musica_id HAVING COUNT(DISTINCT usuario_id) >= 2
ORDER BY ouvintes DESC, musica_id;

-- c)
-- Resultado esperado:
-- +------------+-------------+
-- | usuario_id | reproducoes |
-- +------------+-------------+
-- |          1 |           4 |
-- |          4 |           3 |
-- +------------+-------------+
SELECT usuario_id, COUNT(*) AS reproducoes FROM reproducao
WHERE data_hora >= '2026-08-01' AND data_hora < '2026-09-01'
GROUP BY usuario_id HAVING COUNT(*) >= 3
ORDER BY usuario_id;

-- d)
-- Resultado esperado:
-- +------------+-------+
-- | artista_id | novos |
-- +------------+-------+
-- |          1 |     2 |
-- |          2 |     2 |
-- |          4 |     2 |
-- +------------+-------+
SELECT artista_id, COUNT(*) AS novos FROM segue
WHERE desde >= '2026-01-01'
GROUP BY artista_id HAVING COUNT(*) >= 2
ORDER BY artista_id;

-- e)
-- Resultado esperado:
-- +------------+------------+-------------+
-- | dia        | usuario_id | reproducoes |
-- +------------+------------+-------------+
-- | 2026-07-01 |          1 |           2 |
-- | 2026-07-04 |          2 |           2 |
-- | 2026-07-12 |          3 |           2 |
-- | 2026-08-03 |          4 |           2 |
-- | 2026-08-21 |          1 |           2 |
-- +------------+------------+-------------+
SELECT DATE(data_hora) AS dia, usuario_id, COUNT(*) AS reproducoes FROM reproducao
GROUP BY dia, usuario_id HAVING COUNT(*) > 1
ORDER BY dia, usuario_id;
