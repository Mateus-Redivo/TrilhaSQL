-- Módulo 13: consulta dentro de consulta, CTE e view.
-- Rode o banco.sql antes. Depois, um bloco de cada vez, em ordem.

USE loja;

-- 1. Subconsulta escalar: devolve UM valor.
-- Resultado esperado:
-- +----------------------+---------+
-- | nome                 | preco   |
-- +----------------------+---------+
-- | Monitor 27 polegadas | 1499.00 |
-- | Monitor 24 polegadas |  899.00 |
-- | HD externo 2 TB      |  529.00 |
-- | SSD 1 TB             |  459.90 |
-- +----------------------+---------+
SELECT nome, preco FROM produto
WHERE preco > (SELECT AVG(preco) FROM produto)
ORDER BY preco DESC;

-- 2. IN: a subconsulta devolve uma lista.
-- Resultado esperado:
-- +---------------+
-- | nome          |
-- +---------------+
-- | Ana Souza     |
-- | Henrique Dias |
-- +---------------+
SELECT nome FROM cliente
WHERE id IN (SELECT cliente_id FROM pedido WHERE status = 'ABERTO')
ORDER BY nome;

-- 3. NOT EXISTS: clientes sem pedido.
-- Resultado esperado:
-- +----------------+
-- | nome           |
-- +----------------+
-- | Felipe Araújo  |
-- +----------------+
SELECT c.nome FROM cliente AS c
WHERE NOT EXISTS (SELECT 1 FROM pedido AS p WHERE p.cliente_id = c.id);

-- 4. A armadilha do NOT IN com NULL: um NULL na lista e nada volta.
-- Resultado esperado: vazio
SELECT nome FROM produto WHERE id NOT IN (1, 2, NULL);

-- 5. Correlacionada: é recalculada para cada linha de fora.
-- Resultado esperado:
-- +----------------------+--------------+---------+
-- | nome                 | categoria_id | preco   |
-- +----------------------+--------------+---------+
-- | Webcam Full HD       |            1 |  279.00 |
-- | Monitor 27 polegadas |            2 | 1499.00 |
-- | HD externo 2 TB      |            3 |  529.00 |
-- | Headset gamer        |            4 |  329.00 |
-- +----------------------+--------------+---------+
SELECT p.nome, p.categoria_id, p.preco
FROM produto AS p
WHERE p.preco = (SELECT MAX(p2.preco) FROM produto AS p2 WHERE p2.categoria_id = p.categoria_id)
ORDER BY p.categoria_id;

-- 6. No FROM: agregar o resultado de uma agregação. A média do total dos pedidos.
-- Resultado esperado:
-- +--------------+
-- | ticket_medio |
-- +--------------+
-- |       545.79 |
-- +--------------+
SELECT ROUND(AVG(total), 2) AS ticket_medio
FROM (SELECT pedido_id, SUM(quantidade * preco_unitario) AS total
      FROM item_pedido GROUP BY pedido_id) AS totais;

-- 7. O mesmo com CTE: a etapa ganha um nome e vem antes.
-- Resultado esperado:
-- +-----------+---------+
-- | pedido_id | total   |
-- +-----------+---------+
-- |         9 | 1099.00 |
-- |         8 | 1079.70 |
-- |         4 |  899.00 |
-- |        11 |  717.80 |
-- |        10 |  618.90 |
-- |         5 |  609.60 |
-- |        14 |  549.80 |
-- +-----------+---------+
WITH totais AS (
    SELECT pedido_id, SUM(quantidade * preco_unitario) AS total
    FROM item_pedido GROUP BY pedido_id
)
SELECT pedido_id, total FROM totais
WHERE total > (SELECT AVG(total) FROM totais)
ORDER BY total DESC;

-- 8. CTE recursiva, só para conhecer: gera uma sequência.
-- Resultado esperado:
-- +------+
-- | n    |
-- +------+
-- |    1 |
-- |    2 |
-- |    3 |
-- |    4 |
-- |    5 |
-- +------+
WITH RECURSIVE numeros AS (
    SELECT 1 AS n
    UNION ALL
    SELECT n + 1 FROM numeros WHERE n < 5
)
SELECT n FROM numeros;

-- 9. View: uma consulta com nome, guardada no banco.
CREATE VIEW resumo_pedido AS
SELECT p.id AS pedido, c.nome AS cliente, p.status,
       SUM(i.quantidade * i.preco_unitario) AS total
FROM pedido AS p
JOIN cliente AS c ON c.id = p.cliente_id
JOIN item_pedido AS i ON i.pedido_id = p.id
GROUP BY p.id, c.nome, p.status;

-- Resultado esperado:
-- +--------+-----------+----------+--------+
-- | pedido | cliente   | status   | total  |
-- +--------+-----------+----------+--------+
-- |      1 | Ana Souza | ENTREGUE | 309.90 |
-- |      3 | Ana Souza | ENTREGUE |  89.90 |
-- |      6 | Ana Souza | ENTREGUE | 329.00 |
-- |     14 | Ana Souza | ABERTO   | 549.80 |
-- +--------+-----------+----------+--------+
SELECT * FROM resumo_pedido WHERE cliente = 'Ana Souza' ORDER BY pedido;

-- 10. A view não guarda dados: muda a tabela, muda a view.
UPDATE pedido SET status = 'PAGO' WHERE id = 14;

-- Resultado esperado:
-- +--------+-----------+--------+--------+
-- | pedido | cliente   | status | total  |
-- +--------+-----------+--------+--------+
-- |     14 | Ana Souza | PAGO   | 549.80 |
-- +--------+-----------+--------+--------+
SELECT * FROM resumo_pedido WHERE pedido = 14;

DROP VIEW resumo_pedido;
