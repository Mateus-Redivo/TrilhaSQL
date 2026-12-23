-- Módulo 12: juntando tabelas.
-- Rode o banco.sql antes. Depois, uma consulta de cada vez.

USE loja;

-- 1. INNER JOIN: cada produto com o nome da sua categoria. p e c são apelidos.
-- Resultado esperado:
-- +----------------------+---------------+
-- | produto              | categoria     |
-- +----------------------+---------------+
-- | Teclado mecânico     | Periféricos   |
-- | Mouse sem fio        | Periféricos   |
-- | Monitor 24 polegadas | Monitores     |
-- | Monitor 27 polegadas | Monitores     |
-- | SSD 1 TB             | Armazenamento |
-- +----------------------+---------------+
SELECT p.nome AS produto, c.nome AS categoria
FROM produto AS p
INNER JOIN categoria AS c ON c.id = p.categoria_id
ORDER BY p.id LIMIT 5;

-- 2. Sem o ON certo, cada linha de uma se junta com todas as da outra.
-- Resultado esperado:
-- +-------------+
-- | combinacoes |
-- +-------------+
-- |          55 |
-- +-------------+
SELECT COUNT(*) AS combinacoes FROM produto CROSS JOIN categoria;

-- 3. Quatro tabelas: o caminho segue as chaves estrangeiras.
-- Resultado esperado:
-- +--------+------------+-------------------+------------+
-- | pedido | cliente    | produto           | quantidade |
-- +--------+------------+-------------------+------------+
-- |      1 | Ana Souza  | Teclado mecânico  |          1 |
-- |      1 | Ana Souza  | Mousepad grande   |          1 |
-- |      5 | Bruno Lima | SSD 1 TB          |          1 |
-- |      5 | Bruno Lima | Pendrive 64 GB    |          3 |
-- +--------+------------+-------------------+------------+
SELECT pe.id AS pedido, cl.nome AS cliente, pr.nome AS produto, i.quantidade
FROM pedido AS pe
JOIN cliente AS cl ON cl.id = pe.cliente_id
JOIN item_pedido AS i ON i.pedido_id = pe.id
JOIN produto AS pr ON pr.id = i.produto_id
WHERE pe.id IN (1, 5)
ORDER BY pe.id, pr.id;

-- 4. INNER JOIN esconde quem não tem par: só aparecem categorias com produto.
-- Resultado esperado:
-- +---------------+----------+
-- | nome          | produtos |
-- +---------------+----------+
-- | Periféricos   |        4 |
-- | Monitores     |        2 |
-- | Armazenamento |        3 |
-- | Áudio         |        2 |
-- +---------------+----------+
SELECT c.nome, COUNT(p.id) AS produtos
FROM categoria AS c
JOIN produto AS p ON p.categoria_id = c.id
GROUP BY c.id, c.nome ORDER BY c.id;

-- 5. LEFT JOIN mantém todas as da esquerda. COUNT(p.id), e não COUNT(*).
-- Resultado esperado:
-- +---------------------+----------+--------+
-- | nome                | produtos | linhas |
-- +---------------------+----------+--------+
-- | Periféricos         |        4 |      4 |
-- | Monitores           |        2 |      2 |
-- | Armazenamento       |        3 |      3 |
-- | Áudio               |        2 |      2 |
-- | Cabos e adaptadores |        0 |      1 |
-- +---------------------+----------+--------+
SELECT c.nome, COUNT(p.id) AS produtos, COUNT(*) AS linhas
FROM categoria AS c
LEFT JOIN produto AS p ON p.categoria_id = c.id
GROUP BY c.id, c.nome ORDER BY c.id;

-- 6. Anti-junção: quem NÃO tem par.
-- Resultado esperado:
-- +----------------+
-- | nome           |
-- +----------------+
-- | Felipe Araújo  |
-- +----------------+
SELECT cl.nome
FROM cliente AS cl
LEFT JOIN pedido AS pe ON pe.cliente_id = cl.id
WHERE pe.id IS NULL;

-- 7. Condição no ON x no WHERE, num LEFT JOIN.
--    No ON: todos os clientes, com os pedidos pagos quando houver.
-- Resultado esperado:
-- +----------------+-------------+
-- | nome           | pedido_pago |
-- +----------------+-------------+
-- | Ana Souza      |        NULL |
-- | Bruno Lima     |          12 |
-- | Carla Mendes   |        NULL |
-- | Diego Rocha    |        NULL |
-- | Elisa Martins  |          11 |
-- | Felipe Araújo  |        NULL |
-- | Gabriela Nunes |        NULL |
-- | Henrique Dias  |        NULL |
-- +----------------+-------------+
SELECT cl.nome, pe.id AS pedido_pago
FROM cliente AS cl
LEFT JOIN pedido AS pe ON pe.cliente_id = cl.id AND pe.status = 'PAGO'
ORDER BY cl.id;

--    No WHERE: o filtro joga fora as linhas com NULL, e o LEFT vira INNER.
-- Resultado esperado:
-- +---------------+-------------+
-- | nome          | pedido_pago |
-- +---------------+-------------+
-- | Bruno Lima    |          12 |
-- | Elisa Martins |          11 |
-- +---------------+-------------+
SELECT cl.nome, pe.id AS pedido_pago
FROM cliente AS cl
LEFT JOIN pedido AS pe ON pe.cliente_id = cl.id
WHERE pe.status = 'PAGO'
ORDER BY cl.id;

-- 8. RIGHT JOIN é o LEFT visto do outro lado.
-- Resultado esperado:
-- +------+---------------------+
-- | nome | categoria           |
-- +------+---------------------+
-- | NULL | Cabos e adaptadores |
-- +------+---------------------+
SELECT p.nome, c.nome AS categoria
FROM produto AS p
RIGHT JOIN categoria AS c ON c.id = p.categoria_id
WHERE p.id IS NULL;

-- 9. Auto-junção: a mesma tabela com dois apelidos. Pares de clientes da mesma
--    cidade. O a.id < b.id evita o par com ele mesmo e o par repetido.
-- Resultado esperado:
-- +-------------+----------------+----------+
-- | cliente_1   | cliente_2      | cidade   |
-- +-------------+----------------+----------+
-- | Diego Rocha | Henrique Dias  | Curitiba |
-- | Ana Souza   | Felipe Araújo  | Maringá  |
-- +-------------+----------------+----------+
SELECT a.nome AS cliente_1, b.nome AS cliente_2, a.cidade
FROM cliente AS a
JOIN cliente AS b ON b.cidade = a.cidade AND a.id < b.id
ORDER BY a.cidade;
