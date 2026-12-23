-- Gabarito do exercício 02 do módulo 14.
-- Rode antes o flexempresta.sql da pasta de exercícios do módulo.

USE flexempresta;

-- 1.
START TRANSACTION;
UPDATE conta SET saldo = saldo - 1000 WHERE id = 3;
UPDATE conta SET saldo = saldo + 1000 WHERE id = 1;
COMMIT;

-- 2. O crédito passa e o débito é recusado pelo CHECK. Um COMMIT aqui criaria
--    500,00 do nada: o certo é desfazer tudo.
START TRANSACTION;
UPDATE conta SET saldo = saldo + 500 WHERE id = 1;
-- Resultado esperado: erro 3819
UPDATE conta SET saldo = saldo - 500 WHERE id = 5;
ROLLBACK;

-- Resultado esperado:
-- +----+----------+
-- | id | saldo    |
-- +----+----------+
-- |  1 |  3350.00 |
-- |  3 | 14420.75 |
-- |  5 |   320.50 |
-- +----+----------+
SELECT id, saldo FROM conta WHERE id IN (1, 3, 5) ORDER BY id;

-- 3. A consulta da segunda conexão mostra o saldo antigo, sem esperar. O UPDATE
--    dela fica parado até o COMMIT da primeira e então é aplicado sobre o
--    saldo novo: os dois débitos valem.
