-- Gabarito do exercício 01 do módulo 10.

SET NAMES utf8mb4;

-- Resultado esperado:
-- +-----------+------------+
-- | juncao    | maiusculas |
-- +-----------+------------+
-- | 2A - 2026 | MARÇO      |
-- +-----------+------------+
SELECT CONCAT('2', 'A', ' - ', 2026) AS juncao, UPPER('março') AS maiusculas;

-- O ã ocupa dois bytes.
-- Resultado esperado:
-- +--------+-------+---------+
-- | letras | bytes | recorte |
-- +--------+-------+---------+
-- |      4 |     5 | 001     |
-- +--------+-------+---------+
SELECT CHAR_LENGTH('João') AS letras, LENGTH('João') AS bytes, SUBSTRING('2026001', 5) AS recorte;

-- Resultado esperado:
-- +-----------+-------+---------+-------+
-- | arredonda | corta | inteira | resto |
-- +-----------+-------+---------+-------+
-- |       7.5 |   7.4 |       3 |     2 |
-- +-----------+-------+---------+-------+
SELECT ROUND(7.456, 1) AS arredonda, TRUNCATE(7.456, 1) AS corta, 17 DIV 5 AS inteira, 17 % 5 AS resto;

-- Fevereiro de 2026 tem 28 dias, e 31/01 mais um mês para no último dia.
-- Resultado esperado:
-- +------+-------------+
-- | dias | mais_um_mes |
-- +------+-------------+
-- |   28 | 2026-02-28  |
-- +------+-------------+
SELECT DATEDIFF('2026-03-01', '2026-02-01') AS dias, DATE_ADD('2026-01-31', INTERVAL 1 MONTH) AS mais_um_mes;

-- Falta um dia para o aniversário: ainda 16.
-- Resultado esperado:
-- +-------+----------+------+
-- | idade | primeiro | soma |
-- +-------+----------+------+
-- |    16 | c        | NULL |
-- +-------+----------+------+
SELECT TIMESTAMPDIFF(YEAR, '2009-08-30', '2026-08-29') AS idade, COALESCE(NULL, NULL, 'c', 'd') AS primeiro, 10 + NULL AS soma;
