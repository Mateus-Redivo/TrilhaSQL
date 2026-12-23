-- Gabarito do exercício 01 do módulo 14.
-- Rode antes o flexempresta.sql da pasta de exercícios do módulo.

USE flexempresta;

-- A. Sem START TRANSACTION, o UPDATE já foi confirmado: o ROLLBACK não faz nada.
UPDATE conta SET saldo = saldo + 100 WHERE id = 1;
ROLLBACK;
-- Resultado esperado:
-- +---------+
-- | saldo   |
-- +---------+
-- | 2450.00 |
-- +---------+
SELECT saldo FROM conta WHERE id = 1;

-- B.
START TRANSACTION;
UPDATE conta SET saldo = saldo - 500 WHERE id = 1;
ROLLBACK;
-- Resultado esperado:
-- +---------+
-- | saldo   |
-- +---------+
-- | 2450.00 |
-- +---------+
SELECT saldo FROM conta WHERE id = 1;

-- C. O segundo comando quebra o CHECK do saldo; o primeiro continua e é confirmado.
START TRANSACTION;
UPDATE conta SET saldo = saldo - 50 WHERE id = 1;
-- Resultado esperado: erro 3819
UPDATE conta SET saldo = saldo - 9000 WHERE id = 1;
COMMIT;
-- Resultado esperado:
-- +---------+
-- | saldo   |
-- +---------+
-- | 2400.00 |
-- +---------+
SELECT saldo FROM conta WHERE id = 1;

-- D.
START TRANSACTION;
UPDATE conta SET saldo = saldo + 10 WHERE id = 1;
SAVEPOINT meio;
UPDATE conta SET saldo = saldo + 1000 WHERE id = 1;
ROLLBACK TO SAVEPOINT meio;
COMMIT;
-- Resultado esperado:
-- +---------+
-- | saldo   |
-- +---------+
-- | 2410.00 |
-- +---------+
SELECT saldo FROM conta WHERE id = 1;
