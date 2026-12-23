-- Gabarito do exercício 03 do módulo 14.
-- Rode antes o flexempresta.sql da pasta de exercícios do módulo.

USE flexempresta;

START TRANSACTION;
INSERT INTO emprestimo (cliente_id, data_inicio, tipo, valor, prazo_meses, status)
VALUES (6, '2026-09-25', 'PESSOAL', 5000.00, 10, 'ATIVO');
SET @emprestimo = LAST_INSERT_ID();
UPDATE conta SET saldo = saldo + 5000
WHERE id = (SELECT conta_id FROM titularidade WHERE cliente_id = 6 AND tipo = 'TITULAR');
INSERT INTO pagamento (emprestimo_id, numero_parcela, data_pagamento, valor, status)
VALUES (@emprestimo, 1, '2026-09-25', 560.00, 'EM DIA');
COMMIT;

START TRANSACTION;
INSERT INTO pagamento (emprestimo_id, numero_parcela, data_pagamento, valor, status)
VALUES (@emprestimo, 2, '2026-10-25', 560.00, 'EM DIA');
SAVEPOINT parcela_2;
-- Resultado esperado: erro 1062
INSERT INTO pagamento (emprestimo_id, numero_parcela, data_pagamento, valor, status)
VALUES (@emprestimo, 2, '2026-10-26', 560.00, 'EM DIA');
ROLLBACK TO SAVEPOINT parcela_2;
COMMIT;

-- Resultado esperado:
-- +---------+----------+
-- | valor   | parcelas |
-- +---------+----------+
-- | 5000.00 |        2 |
-- +---------+----------+
SELECT e.valor, COUNT(p.id) AS parcelas FROM emprestimo e JOIN pagamento p ON p.emprestimo_id = e.id WHERE e.cliente_id = 6 GROUP BY e.id, e.valor;
