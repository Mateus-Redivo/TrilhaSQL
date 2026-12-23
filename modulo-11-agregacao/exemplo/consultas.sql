-- Módulo 11: resumindo muitas linhas em poucas.
-- Rode o banco.sql antes. Depois, uma consulta de cada vez.

USE loja;

-- 1. Uma função de agregação devolve uma linha para a tabela inteira.
-- Resultado esperado:
-- +----------+-------+---------+--------+----------+
-- | produtos | menor | maior   | media  | unidades |
-- +----------+-------+---------+--------+----------+
-- |       11 | 49.90 | 1499.00 | 422.23 |      189 |
-- +----------+-------+---------+--------+----------+
SELECT COUNT(*) AS produtos, MIN(preco) AS menor, MAX(preco) AS maior,
       ROUND(AVG(preco), 2) AS media, SUM(estoque) AS unidades
FROM produto;

-- 2. COUNT(*) conta linhas; COUNT(coluna) ignora os NULL; DISTINCT conta
--    valores diferentes.
-- Resultado esperado:
-- +----------+--------------+---------+
-- | clientes | com_telefone | estados |
-- +----------+--------------+---------+
-- |        8 |            5 |       3 |
-- +----------+--------------+---------+
SELECT COUNT(*) AS clientes, COUNT(telefone) AS com_telefone, COUNT(DISTINCT uf) AS estados
FROM cliente;

-- 3. GROUP BY: uma linha por grupo.
-- Resultado esperado:
-- +----+----------+
-- | uf | clientes |
-- +----+----------+
-- | PR |        5 |
-- | SP |        2 |
-- | SC |        1 |
-- +----+----------+
SELECT uf, COUNT(*) AS clientes FROM cliente GROUP BY uf ORDER BY clientes DESC, uf;

-- 4. Agregação de uma conta: o total de cada pedido.
-- Resultado esperado:
-- +-----------+-------+---------+
-- | pedido_id | itens | total   |
-- +-----------+-------+---------+
-- |         9 |     2 | 1099.00 |
-- |         8 |     2 | 1079.70 |
-- |         4 |     1 |  899.00 |
-- |        11 |     2 |  717.80 |
-- |        10 |     2 |  618.90 |
-- +-----------+-------+---------+
SELECT pedido_id, COUNT(*) AS itens, SUM(quantidade * preco_unitario) AS total
FROM item_pedido GROUP BY pedido_id ORDER BY total DESC LIMIT 5;

-- 5. Agrupar por duas colunas.
-- Resultado esperado:
-- +------+-----------+---------+
-- | mes  | status    | pedidos |
-- +------+-----------+---------+
-- |    3 | ENTREGUE  |       4 |
-- |    4 | CANCELADO |       1 |
-- |    4 | ENTREGUE  |       2 |
-- +------+-----------+---------+
SELECT MONTH(data_pedido) AS mes, status, COUNT(*) AS pedidos
FROM pedido WHERE data_pedido < '2026-05-01'
GROUP BY mes, status ORDER BY mes, status;

-- 6. Uma coluna que não está no GROUP BY nem agregada não faz sentido:
--    qual nome o banco mostraria para o grupo?
-- Resultado esperado: erro 1055
SELECT uf, nome, COUNT(*) FROM cliente GROUP BY uf;

-- 7. HAVING filtra GRUPOS.
-- Resultado esperado:
-- +------------+----------+
-- | produto_id | vendidos |
-- +------------+----------+
-- |          2 |        7 |
-- |          5 |        4 |
-- |          7 |        4 |
-- +------------+----------+
SELECT produto_id, SUM(quantidade) AS vendidos
FROM item_pedido GROUP BY produto_id
HAVING SUM(quantidade) >= 4 ORDER BY vendidos DESC, produto_id;

-- 8. WHERE filtra linhas antes de agrupar; HAVING, depois.
-- Resultado esperado:
-- +------------+---------+
-- | cliente_id | pedidos |
-- +------------+---------+
-- |          1 |       4 |
-- |          2 |       3 |
-- |          3 |       2 |
-- |          5 |       2 |
-- +------------+---------+
SELECT cliente_id, COUNT(*) AS pedidos
FROM pedido
WHERE status <> 'CANCELADO'
GROUP BY cliente_id
HAVING COUNT(*) >= 2
ORDER BY pedidos DESC, cliente_id;

-- 9. Sem nenhuma linha, COUNT dá 0 e SUM dá NULL.
-- Resultado esperado:
-- +-------+----------+
-- | itens | unidades |
-- +-------+----------+
-- |     0 |     NULL |
-- +-------+----------+
SELECT COUNT(*) AS itens, SUM(quantidade) AS unidades FROM item_pedido WHERE produto_id = 4;
