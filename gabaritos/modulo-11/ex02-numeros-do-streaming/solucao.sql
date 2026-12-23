-- Gabarito do exercício 02 do módulo 11.
-- Rode antes o streaming.sql da pasta de exercícios do módulo.

USE streaming;

-- a)
-- Resultado esperado:
-- +---------+---------+
-- | musicas | minutos |
-- +---------+---------+
-- |      12 |    44.4 |
-- +---------+---------+
SELECT COUNT(*) AS musicas, ROUND(SUM(duracao_segundos) / 60, 1) AS minutos FROM musica;

-- b)
-- Resultado esperado:
-- +---------+----------+
-- | plano   | usuarios |
-- +---------+----------+
-- | GRATIS  |        2 |
-- | PREMIUM |        2 |
-- | FAMILIA |        1 |
-- +---------+----------+
SELECT plano, COUNT(*) AS usuarios FROM usuario GROUP BY plano ORDER BY usuarios DESC, plano;

-- c)
-- Resultado esperado:
-- +------------+-------------+---------+
-- | usuario_id | reproducoes | musicas |
-- +------------+-------------+---------+
-- |          1 |           8 |       6 |
-- |          2 |           5 |       3 |
-- |          3 |           4 |       3 |
-- |          4 |           3 |       3 |
-- +------------+-------------+---------+
SELECT usuario_id, COUNT(*) AS reproducoes, COUNT(DISTINCT musica_id) AS musicas
FROM reproducao GROUP BY usuario_id ORDER BY usuario_id;

-- d)
-- Resultado esperado:
-- +------+-------------+
-- | mes  | reproducoes |
-- +------+-------------+
-- |    7 |           9 |
-- |    8 |          11 |
-- +------+-------------+
SELECT MONTH(data_hora) AS mes, COUNT(*) AS reproducoes FROM reproducao GROUP BY mes ORDER BY mes;

-- e) A playlist vazia não aparece: não há linha dela em playlist_musica.
-- Resultado esperado:
-- +-------------+---------+------------+
-- | playlist_id | musicas | ultima     |
-- +-------------+---------+------------+
-- |           1 |       4 | 2026-05-10 |
-- |           2 |       3 | 2026-04-11 |
-- |           3 |       2 | 2026-05-05 |
-- |           4 |       3 | 2026-06-19 |
-- +-------------+---------+------------+
SELECT playlist_id, COUNT(*) AS musicas, MAX(adicionada_em) AS ultima
FROM playlist_musica GROUP BY playlist_id ORDER BY playlist_id;
