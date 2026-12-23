-- Gabarito do exercício 01 do módulo 11.
-- Rode antes o streaming.sql da pasta de exercícios do módulo.

USE streaming;

-- Resultado esperado:
-- +----------+---------+
-- | album_id | musicas |
-- +----------+---------+
-- |        1 |       2 |
-- |        2 |       2 |
-- |        3 |       3 |
-- |        4 |       2 |
-- |        5 |       3 |
-- +----------+---------+
SELECT album_id, COUNT(*) AS musicas FROM musica GROUP BY album_id ORDER BY album_id;

-- O HAVING descarta álbuns inteiros, depois de somar.
-- Resultado esperado:
-- +----------+----------+
-- | album_id | segundos |
-- +----------+----------+
-- |        3 |      670 |
-- |        4 |      503 |
-- |        5 |      643 |
-- +----------+----------+
SELECT album_id, SUM(duracao_segundos) AS segundos FROM musica GROUP BY album_id HAVING SUM(duracao_segundos) > 500 ORDER BY album_id;

-- O WHERE descarta músicas, antes de agrupar.
-- Resultado esperado:
-- +----------+-------+
-- | album_id | maior |
-- +----------+-------+
-- |        1 |   215 |
-- |        2 |   242 |
-- |        3 |   230 |
-- |        4 |   198 |
-- |        5 |   222 |
-- +----------+-------+
SELECT album_id, MAX(duracao_segundos) AS maior FROM musica WHERE duracao_segundos < 250 GROUP BY album_id ORDER BY album_id;

-- Uma contagem sem grupos devolve uma linha, mesmo que o número seja 0.
-- Resultado esperado:
-- +--------+
-- | longas |
-- +--------+
-- |      0 |
-- +--------+
SELECT COUNT(*) AS longas FROM musica WHERE duracao_segundos > 400;
