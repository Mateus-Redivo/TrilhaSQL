-- Gabarito do exercício 02 do módulo 12.
-- Rode antes o streaming.sql da pasta de exercícios do módulo.

USE streaming;

-- a)
-- Resultado esperado:
-- +---------+--------------+---------------------+
-- | posicao | titulo       | artista             |
-- +---------+--------------+---------------------+
-- |       1 | Primeira Luz | Banda Aurora        |
-- |       2 | Sal          | Marina Sol          |
-- |       3 | Frozen Lake  | The Northern Lights |
-- |       4 | Café Coado   | Trio Serrano        |
-- +---------+--------------+---------------------+
SELECT pm.posicao, m.titulo, ar.nome AS artista
FROM playlist AS p
JOIN playlist_musica AS pm ON pm.playlist_id = p.id
JOIN musica AS m ON m.id = pm.musica_id
JOIN album AS al ON al.id = m.album_id
JOIN artista AS ar ON ar.id = al.artista_id
WHERE p.nome = 'Para estudar'
ORDER BY pm.posicao;

-- b)
-- Resultado esperado:
-- +--------------+--------------+-------------+
-- | titulo       | artista      | reproducoes |
-- +--------------+--------------+-------------+
-- | Poeira       | Banda Aurora |           5 |
-- | Primeira Luz | Banda Aurora |           4 |
-- | Café Coado   | Trio Serrano |           3 |
-- +--------------+--------------+-------------+
SELECT m.titulo, ar.nome AS artista, COUNT(*) AS reproducoes
FROM reproducao AS r
JOIN musica AS m ON m.id = r.musica_id
JOIN album AS al ON al.id = m.album_id
JOIN artista AS ar ON ar.id = al.artista_id
GROUP BY m.id, m.titulo, ar.nome
ORDER BY reproducoes DESC, m.titulo
LIMIT 3;

-- c)
-- Resultado esperado:
-- +---------------+---------+
-- | nome          | minutos |
-- +---------------+---------+
-- | Nina Castro   |    28.6 |
-- | Otto Ferreira |    19.5 |
-- | Paula Nunes   |    12.7 |
-- | Rafa Moura    |    10.8 |
-- +---------------+---------+
SELECT u.nome, ROUND(SUM(m.duracao_segundos) / 60, 1) AS minutos
FROM usuario AS u
JOIN reproducao AS r ON r.usuario_id = u.id
JOIN musica AS m ON m.id = r.musica_id
GROUP BY u.id, u.nome
ORDER BY minutos DESC;

-- d)
-- Resultado esperado:
-- +---------------------+-------------+
-- | nome                | reproducoes |
-- +---------------------+-------------+
-- | Banda Aurora        |          10 |
-- | Trio Serrano        |           5 |
-- | Marina Sol          |           4 |
-- | The Northern Lights |           1 |
-- +---------------------+-------------+
SELECT ar.nome, COUNT(*) AS reproducoes
FROM artista AS ar
JOIN album AS al ON al.artista_id = ar.id
JOIN musica AS m ON m.album_id = al.id
JOIN reproducao AS r ON r.musica_id = m.id
GROUP BY ar.id, ar.nome
ORDER BY reproducoes DESC, ar.nome;
