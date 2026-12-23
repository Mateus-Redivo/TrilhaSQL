-- Gabarito do exercício 02 do módulo 13.
-- Rode antes o streaming.sql da pasta de exercícios do módulo.

USE streaming;

-- a)
-- Resultado esperado:
-- +----------------+------------------+
-- | titulo         | duracao_segundos |
-- +----------------+------------------+
-- | Frozen Lake    |              305 |
-- | Farol          |              264 |
-- | Saudade do Sul |              254 |
-- | Poeira         |              242 |
-- | Vento Leste    |              230 |
-- | Serra Alta     |              222 |
-- +----------------+------------------+
SELECT titulo, duracao_segundos FROM musica
WHERE duracao_segundos > (SELECT AVG(duracao_segundos) FROM musica)
ORDER BY duracao_segundos DESC;

-- b)
-- Resultado esperado:
-- +---------------+
-- | nome          |
-- +---------------+
-- | Nina Castro   |
-- | Otto Ferreira |
-- | Paula Nunes   |
-- | Rafa Moura    |
-- +---------------+
SELECT u.nome FROM usuario AS u
WHERE EXISTS (SELECT 1 FROM playlist AS p WHERE p.usuario_id = u.id)
ORDER BY u.nome;

-- c)
-- Resultado esperado:
-- +------------+
-- | nome       |
-- +------------+
-- | Rafa Moura |
-- | Sara Lopes |
-- +------------+
SELECT u.nome FROM usuario AS u
WHERE NOT EXISTS (
    SELECT 1 FROM reproducao AS r
    JOIN musica AS m ON m.id = r.musica_id
    JOIN album AS al ON al.id = m.album_id
    JOIN artista AS a ON a.id = al.artista_id
    WHERE a.nome = 'Marina Sol' AND r.usuario_id = u.id
)
ORDER BY u.nome;

-- d)
-- Resultado esperado:
-- +--------+
-- | media  |
-- +--------+
-- | 5.0000 |
-- +--------+
SELECT AVG(total) AS media
FROM (SELECT usuario_id, COUNT(*) AS total FROM reproducao GROUP BY usuario_id) AS por_usuario;
