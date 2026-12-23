-- Gabarito do exercício 01 do módulo 12.
-- Rode antes o streaming.sql da pasta de exercícios do módulo.

USE streaming;

-- A. Um por álbum.
-- Resultado esperado:
-- +---+
-- | a |
-- +---+
-- | 5 |
-- +---+
SELECT COUNT(*) AS a FROM album JOIN artista ON artista.id = album.artista_id;

-- B. Os álbuns, mais a artista sem álbum (Lucía Vega).
-- Resultado esperado:
-- +---+
-- | b |
-- +---+
-- | 6 |
-- +---+
SELECT COUNT(*) AS b FROM artista LEFT JOIN album ON album.artista_id = artista.id;

-- C. 5 artistas vezes 5 álbuns.
-- Resultado esperado:
-- +----+
-- | c  |
-- +----+
-- | 25 |
-- +----+
SELECT COUNT(*) AS c FROM artista CROSS JOIN album;

-- D.
-- Resultado esperado:
-- +----+
-- | d  |
-- +----+
-- | 12 |
-- +----+
SELECT COUNT(*) AS d FROM playlist JOIN playlist_musica ON playlist_musica.playlist_id = playlist.id;

-- E. Uma a mais: a playlist "Vazia".
-- Resultado esperado:
-- +----+
-- | e  |
-- +----+
-- | 13 |
-- +----+
SELECT COUNT(*) AS e FROM playlist LEFT JOIN playlist_musica ON playlist_musica.playlist_id = playlist.id;
