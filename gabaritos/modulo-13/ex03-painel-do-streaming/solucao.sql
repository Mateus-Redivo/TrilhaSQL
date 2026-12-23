-- Gabarito do exercício 03 do módulo 13.
-- Rode antes o streaming.sql da pasta de exercícios do módulo.

USE streaming;

CREATE VIEW painel_artista AS
WITH seguidores AS (
    SELECT artista_id, COUNT(*) AS total FROM segue GROUP BY artista_id
),
ouvidas AS (
    SELECT al.artista_id, COUNT(*) AS total
    FROM reproducao AS r
    JOIN musica AS m ON m.id = r.musica_id
    JOIN album AS al ON al.id = m.album_id
    GROUP BY al.artista_id
)
SELECT a.nome AS artista,
       COALESCE(s.total, 0) AS seguidores,
       COALESCE(o.total, 0) AS reproducoes,
       CASE
           WHEN o.total >= 6 THEN 'em alta'
           WHEN o.total > 0 THEN 'ativo'
           ELSE 'parado'
       END AS perfil
FROM artista AS a
LEFT JOIN seguidores AS s ON s.artista_id = a.id
LEFT JOIN ouvidas AS o ON o.artista_id = a.id;

-- Resultado esperado:
-- +---------------------+------------+-------------+---------+
-- | artista             | seguidores | reproducoes | perfil  |
-- +---------------------+------------+-------------+---------+
-- | Banda Aurora        |          3 |          10 | em alta |
-- | Trio Serrano        |          2 |           5 | ativo   |
-- | Marina Sol          |          2 |           4 | ativo   |
-- | The Northern Lights |          0 |           1 | ativo   |
-- | Lucía Vega          |          0 |           0 | parado  |
-- +---------------------+------------+-------------+---------+
SELECT * FROM painel_artista ORDER BY reproducoes DESC, artista;

-- 3. Para cada usuário, a subconsulta correlacionada escolhe a música campeã.
-- Resultado esperado:
-- +---------------+--------------+-------+
-- | nome          | titulo       | vezes |
-- +---------------+--------------+-------+
-- | Nina Castro   | Primeira Luz |     2 |
-- | Otto Ferreira | Poeira       |     3 |
-- | Paula Nunes   | Café Coado   |     2 |
-- | Rafa Moura    | Primeira Luz |     1 |
-- +---------------+--------------+-------+
WITH contagem AS (
    SELECT usuario_id, musica_id, COUNT(*) AS vezes FROM reproducao GROUP BY usuario_id, musica_id
)
SELECT u.nome, m.titulo, c.vezes
FROM contagem AS c
JOIN usuario AS u ON u.id = c.usuario_id
JOIN musica AS m ON m.id = c.musica_id
WHERE c.musica_id = (
    SELECT c2.musica_id FROM contagem AS c2
    WHERE c2.usuario_id = c.usuario_id
    ORDER BY c2.vezes DESC, c2.musica_id
    LIMIT 1
)
ORDER BY u.nome;
