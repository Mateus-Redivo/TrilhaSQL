-- Gabarito do exercício 01 do módulo 13.
-- Rode antes o streaming.sql da pasta de exercícios do módulo.

USE streaming;

-- A.
-- Resultado esperado:
-- +-------------+
-- | titulo      |
-- +-------------+
-- | Frozen Lake |
-- +-------------+
SELECT titulo FROM musica WHERE duracao_segundos = (SELECT MAX(duracao_segundos) FROM musica);

-- B.
-- Resultado esperado:
-- +--------------+
-- | nome         |
-- +--------------+
-- | Banda Aurora |
-- | Trio Serrano |
-- +--------------+
SELECT nome FROM artista WHERE id IN (SELECT artista_id FROM album WHERE ano_lancamento >= 2024);

-- C.
-- Resultado esperado:
-- +-------------+
-- | nome        |
-- +-------------+
-- | Lucía Vega  |
-- +-------------+
SELECT nome FROM artista AS a WHERE NOT EXISTS (SELECT 1 FROM album AS al WHERE al.artista_id = a.id);

-- D. Há vários artistas brasileiros, e o = espera um valor só.
-- Resultado esperado: erro 1242
SELECT titulo FROM album WHERE artista_id = (SELECT id FROM artista WHERE pais = 'BR');

-- A correção é trocar o = por IN.
-- Resultado esperado:
-- +-----------+
-- | titulo    |
-- +-----------+
-- | Amanhecer |
-- | Estrada   |
-- | Maré      |
-- | Raízes    |
-- +-----------+
SELECT titulo FROM album WHERE artista_id IN (SELECT id FROM artista WHERE pais = 'BR') ORDER BY titulo;
