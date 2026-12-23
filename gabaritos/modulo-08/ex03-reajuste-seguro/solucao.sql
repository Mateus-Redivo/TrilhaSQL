-- Gabarito do exercício 03 do módulo 08.
-- Rode antes o banco.sql do exemplo do módulo.

USE loja;

-- 1.
SELECT id, nome, preco FROM produto WHERE categoria_id = 3;
UPDATE produto SET preco = preco * 1.08 WHERE categoria_id = 3;

-- 2.
SELECT id, nome, estoque FROM produto WHERE estoque = 0;
UPDATE produto SET estoque = 10 WHERE estoque = 0;

-- 3.
SELECT * FROM pedido WHERE id = 13;
INSERT INTO pagamento (pedido_id, codigo_transacao, forma, valor, data_pagamento)
VALUES (13, 'PIX-260815-013', 'PIX', 250.00, '2026-08-15');
UPDATE pedido SET status = 'PAGO' WHERE id = 13;

-- 4. O Felipe nunca comprou, então nada o segura.
SELECT * FROM cliente WHERE email = 'felipe.araujo@email.com';
DELETE FROM cliente WHERE email = 'felipe.araujo@email.com';

-- 5. Os itens saem junto (ON DELETE CASCADE).
SELECT * FROM pedido WHERE status = 'CANCELADO';
DELETE FROM pedido WHERE status = 'CANCELADO';

-- 6.
SELECT id, preco FROM produto WHERE nome = 'Mousepad grande';
INSERT INTO item_pedido (pedido_id, produto_id, quantidade, preco_unitario)
VALUES (14, 11, 1, 59.90);

-- Resultado esperado:
-- +----+-----------------+--------+---------+
-- | id | nome            | preco  | estoque |
-- +----+-----------------+--------+---------+
-- |  5 | SSD 1 TB        | 496.69 |      20 |
-- |  6 | Pendrive 64 GB  |  53.89 |      10 |
-- | 10 | HD externo 2 TB | 571.32 |       6 |
-- +----+-----------------+--------+---------+
SELECT id, nome, preco, estoque FROM produto WHERE categoria_id = 3 ORDER BY id;
