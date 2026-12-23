-- Módulo 23: as perguntas do sistema de entregas em SQL. Rode o banco.sql antes.

USE entregas;

-- 1. O cardápio de um restaurante.
-- Resultado esperado:
-- +----------+-------+
-- | nome     | preco |
-- +----------+-------+
-- | Lasanha  | 42.00 |
-- | Nhoque   | 36.00 |
-- | Tiramisu | 18.00 |
-- +----------+-------+
SELECT nome, preco FROM prato WHERE restaurante_id = 1 AND disponivel ORDER BY nome;

-- 2. A tela de acompanhamento do pedido 5.
-- Resultado esperado:
-- +--------------+-----------+---------+------------+----------------+
-- | restaurante  | status    | prato   | quantidade | preco_unitario |
-- +--------------+-----------+---------+------------+----------------+
-- | Cantina Bela | A CAMINHO | Lasanha |          1 |          42.00 |
-- | Cantina Bela | A CAMINHO | Nhoque  |          1 |          36.00 |
-- +--------------+-----------+---------+------------+----------------+
SELECT r.nome AS restaurante, p.status, pr.nome AS prato, i.quantidade, i.preco_unitario
FROM pedido AS p
JOIN restaurante AS r ON r.id = p.restaurante_id
JOIN item_pedido AS i ON i.pedido_id = p.id
JOIN prato AS pr ON pr.id = i.prato_id
WHERE p.id = 5
ORDER BY pr.nome;

-- 3. O histórico de um cliente, com o total de cada pedido.
-- Resultado esperado:
-- +----+------------+----------+--------+
-- | id | dia        | status   | total  |
-- +----+------------+----------+--------+
-- |  1 | 2026-09-01 | ENTREGUE | 102.00 |
-- |  3 | 2026-09-05 | ENTREGUE |  84.00 |
-- +----+------------+----------+--------+
SELECT p.id, DATE(p.data_hora) AS dia, p.status, SUM(i.quantidade * i.preco_unitario) AS total
FROM pedido AS p
JOIN item_pedido AS i ON i.pedido_id = p.id
WHERE p.cliente_id = 1
GROUP BY p.id, dia, p.status
ORDER BY p.id;

-- 4. Faturamento e nota média por restaurante, só pedidos entregues.
-- Resultado esperado:
-- +---------------+-------------+------------+
-- | nome          | faturamento | nota_media |
-- +---------------+-------------+------------+
-- | Sushi Norte   |      163.90 |        3.5 |
-- | Cantina Bela  |      102.00 |        5.0 |
-- | Burger do Zé  |        0.00 |       NULL |
-- +---------------+-------------+------------+
SELECT r.nome,
       COALESCE(SUM(t.total), 0) AS faturamento,
       ROUND(AVG(a.nota), 1) AS nota_media
FROM restaurante AS r
LEFT JOIN pedido AS p ON p.restaurante_id = r.id AND p.status = 'ENTREGUE'
LEFT JOIN (SELECT pedido_id, SUM(quantidade * preco_unitario) AS total
           FROM item_pedido GROUP BY pedido_id) AS t ON t.pedido_id = p.id
LEFT JOIN avaliacao AS a ON a.pedido_id = p.id
GROUP BY r.id, r.nome
ORDER BY faturamento DESC;

-- 5. Uma regra garantida pelo banco: uma avaliação por pedido.
-- Resultado esperado: erro 1062
INSERT INTO avaliacao VALUES (1, 1, 'de novo');
