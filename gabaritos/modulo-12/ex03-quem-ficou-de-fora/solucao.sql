-- Gabarito do exercício 03 do módulo 12.
-- Rode antes o streaming.sql da pasta de exercícios do módulo.

USE streaming;

-- a)
-- Resultado esperado:
-- +---------+
-- | titulo  |
-- +---------+
-- | Aurora  |
-- | Farol   |
-- | Retorno |
-- +---------+
SELECT m.titulo FROM musica AS m
LEFT JOIN reproducao AS r ON r.musica_id = m.id
WHERE r.id IS NULL ORDER BY m.titulo;

-- b)
-- Resultado esperado:
-- +------------+
-- | nome       |
-- +------------+
-- | Sara Lopes |
-- +------------+
SELECT u.nome FROM usuario AS u
LEFT JOIN segue AS s ON s.usuario_id = u.id
WHERE s.usuario_id IS NULL;

-- c)
-- Resultado esperado:
-- +---------------------+------------+
-- | nome                | seguidores |
-- +---------------------+------------+
-- | Banda Aurora        |          3 |
-- | Marina Sol          |          2 |
-- | Trio Serrano        |          2 |
-- | Lucía Vega          |          0 |
-- | The Northern Lights |          0 |
-- +---------------------+------------+
SELECT ar.nome, COUNT(s.usuario_id) AS seguidores
FROM artista AS ar
LEFT JOIN segue AS s ON s.artista_id = ar.id
GROUP BY ar.id, ar.nome
ORDER BY seguidores DESC, ar.nome;

-- d) O filtro de data fica no ON.
-- Resultado esperado:
-- +---------------+-----------+
-- | nome          | em_agosto |
-- +---------------+-----------+
-- | Nina Castro   |         4 |
-- | Rafa Moura    |         3 |
-- | Otto Ferreira |         2 |
-- | Paula Nunes   |         2 |
-- | Sara Lopes    |         0 |
-- +---------------+-----------+
SELECT u.nome, COUNT(r.id) AS em_agosto
FROM usuario AS u
LEFT JOIN reproducao AS r ON r.usuario_id = u.id
     AND r.data_hora >= '2026-08-01' AND r.data_hora < '2026-09-01'
GROUP BY u.id, u.nome
ORDER BY em_agosto DESC, u.nome;

-- e)
-- Resultado esperado:
-- +--------------+---------------+---------------+
-- | artista      | usuario_1     | usuario_2     |
-- +--------------+---------------+---------------+
-- | Banda Aurora | Nina Castro   | Otto Ferreira |
-- | Banda Aurora | Nina Castro   | Rafa Moura    |
-- | Banda Aurora | Otto Ferreira | Rafa Moura    |
-- | Marina Sol   | Nina Castro   | Paula Nunes   |
-- | Trio Serrano | Nina Castro   | Paula Nunes   |
-- +--------------+---------------+---------------+
SELECT ar.nome AS artista, u1.nome AS usuario_1, u2.nome AS usuario_2
FROM segue AS s1
JOIN segue AS s2 ON s2.artista_id = s1.artista_id AND s1.usuario_id < s2.usuario_id
JOIN usuario AS u1 ON u1.id = s1.usuario_id
JOIN usuario AS u2 ON u2.id = s2.usuario_id
JOIN artista AS ar ON ar.id = s1.artista_id
ORDER BY ar.nome, u1.nome, u2.nome;
