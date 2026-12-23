-- Gabarito do exercício 03 do módulo 04.
-- Rode antes o banco.sql da pasta de exercícios do módulo.
USE financeira;

-- 1. Um segundo titular na conta 10004-2: conta conjunta.
-- Resultado esperado: 1 linha afetada
INSERT INTO titularidade VALUES (2, '10004-2', 'COTITULAR', '2026-09-01');

-- 2. O mesmo par de novo: a chave primária é (cliente_id, conta).
-- Resultado esperado: erro 1062
INSERT INTO titularidade VALUES (2, '10004-2', 'TITULAR', '2026-09-02');

-- 3. Outro cliente, mesma data: a combinação é nova.
-- Resultado esperado: 1 linha afetada
INSERT INTO emprestimo VALUES (3, '2026-05-04', 3000.00, 10, 'PENDENTE');

-- 4. Mesmo cliente, mesma data: a financeira não faz dois no mesmo dia.
-- Resultado esperado: erro 1062
INSERT INTO emprestimo VALUES (1, '2026-05-04', 500.00, 5, 'PENDENTE');

-- 5. A parcela 2 deste empréstimo já foi paga.
-- Resultado esperado: erro 1062
INSERT INTO pagamento VALUES (1, '2026-05-04', 2, '2026-08-04', 640.00);

-- 6. Não existe empréstimo do cliente 1 nessa data.
-- Resultado esperado: erro 1452
INSERT INTO pagamento VALUES (1, '2026-09-09', 1, '2026-10-09', 100.00);

-- 7. O empréstimo tem pagamentos apontando para ele.
-- Resultado esperado: erro 1451
DELETE FROM emprestimo WHERE cliente_id = 1;

-- 8. O empréstimo criado no comando 3 não tem pagamentos.
-- Resultado esperado: 1 linha afetada
DELETE FROM emprestimo WHERE cliente_id = 3;

-- A conta virou conjunta.
-- Resultado esperado:
-- +----------------------+
-- | titulares_da_10004_2 |
-- +----------------------+
-- |                    2 |
-- +----------------------+
SELECT COUNT(*) AS titulares_da_10004_2 FROM titularidade WHERE conta = '10004-2';
