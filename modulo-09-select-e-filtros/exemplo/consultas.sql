-- Módulo 09: perguntando ao banco.
-- Rode o banco.sql antes. Depois, uma consulta de cada vez.

USE loja;

-- 1. Escolher colunas e dar outro nome a elas (alias).
-- Resultado esperado:
-- +----------------------+---------+
-- | produto              | preco   |
-- +----------------------+---------+
-- | Teclado mecânico     |  250.00 |
-- | Mouse sem fio        |   89.90 |
-- | Monitor 24 polegadas |  899.00 |
-- | Monitor 27 polegadas | 1499.00 |
-- +----------------------+---------+
SELECT nome AS produto, preco FROM produto ORDER BY id LIMIT 4;

-- 2. Uma coluna calculada. A tabela não muda.
-- Resultado esperado:
-- +----------------------+---------+---------+------------------+
-- | nome                 | preco   | estoque | valor_em_estoque |
-- +----------------------+---------+---------+------------------+
-- | Monitor 24 polegadas |  899.00 |       8 |          7192.00 |
-- | Monitor 27 polegadas | 1499.00 |       3 |          4497.00 |
-- +----------------------+---------+---------+------------------+
SELECT nome, preco, estoque, preco * estoque AS valor_em_estoque FROM produto WHERE categoria_id = 2;

-- 3. DISTINCT: cada valor uma vez só.
-- Resultado esperado:
-- +----+
-- | uf |
-- +----+
-- | PR |
-- | SC |
-- | SP |
-- +----+
SELECT DISTINCT uf FROM cliente ORDER BY uf;

-- 4. Comparação.
-- Resultado esperado:
-- +----------------------+---------+
-- | nome                 | preco   |
-- +----------------------+---------+
-- | Monitor 27 polegadas | 1499.00 |
-- | Monitor 24 polegadas |  899.00 |
-- | HD externo 2 TB      |  529.00 |
-- +----------------------+---------+
SELECT nome, preco FROM produto WHERE preco >= 500 ORDER BY preco DESC;

-- 5. AND e OR: o AND é avaliado primeiro. Esta consulta traz TODOS os da
--    categoria 1 e, além deles, os da categoria 3 com menos de 100.
-- Resultado esperado:
-- +-------------------+--------+--------------+
-- | nome              | preco  | categoria_id |
-- +-------------------+--------+--------------+
-- | Teclado mecânico  | 250.00 |            1 |
-- | Mouse sem fio     |  89.90 |            1 |
-- | Pendrive 64 GB    |  49.90 |            3 |
-- | Webcam Full HD    | 279.00 |            1 |
-- | Mousepad grande   |  59.90 |            1 |
-- +-------------------+--------+--------------+
SELECT nome, preco, categoria_id FROM produto
WHERE categoria_id = 1 OR categoria_id = 3 AND preco < 100 ORDER BY id;

-- 6. Com parênteses, o sentido muda.
-- Resultado esperado:
-- +-----------------+-------+--------------+
-- | nome            | preco | categoria_id |
-- +-----------------+-------+--------------+
-- | Mouse sem fio   | 89.90 |            1 |
-- | Pendrive 64 GB  | 49.90 |            3 |
-- | Mousepad grande | 59.90 |            1 |
-- +-----------------+-------+--------------+
SELECT nome, preco, categoria_id FROM produto
WHERE (categoria_id = 1 OR categoria_id = 3) AND preco < 100 ORDER BY id;

-- 7. BETWEEN inclui as duas pontas.
-- Resultado esperado:
-- +------------------------+--------+
-- | nome                   | preco  |
-- +------------------------+--------+
-- | Mouse sem fio          |  89.90 |
-- | Caixa de som bluetooth | 199.90 |
-- | Teclado mecânico       | 250.00 |
-- +------------------------+--------+
SELECT nome, preco FROM produto WHERE preco BETWEEN 89.90 AND 250 ORDER BY preco;

-- 8. IN: qualquer um da lista.
-- Resultado esperado:
-- +----------------+----------------+----+
-- | nome           | cidade         | uf |
-- +----------------+----------------+----+
-- | Carla Mendes   | São Paulo      | SP |
-- | Elisa Martins  | Campinas       | SP |
-- | Gabriela Nunes | Florianópolis  | SC |
-- +----------------+----------------+----+
SELECT nome, cidade, uf FROM cliente WHERE uf IN ('SP', 'SC') ORDER BY nome;

-- 9. LIKE: % é qualquer sequência, _ é um caractere.
-- Resultado esperado:
-- +----------------------+
-- | nome                 |
-- +----------------------+
-- | Monitor 24 polegadas |
-- | Monitor 27 polegadas |
-- +----------------------+
SELECT nome FROM produto WHERE nome LIKE 'Monitor%';

-- 10. A collation ignora acento e maiúscula.
-- Resultado esperado:
-- +----------------+----------+
-- | nome           | cidade   |
-- +----------------+----------+
-- | Ana Souza      | Maringá  |
-- | Felipe Araújo  | Maringá  |
-- +----------------+----------+
SELECT nome, cidade FROM cliente WHERE cidade = 'MARINGA';

-- 11. NULL não é igual a nada, nem a NULL.
-- Resultado esperado: vazio
SELECT nome FROM cliente WHERE telefone = NULL;

-- Resultado esperado:
-- +----------------+
-- | nome           |
-- +----------------+
-- | Bruno Lima     |
-- | Diego Rocha    |
-- | Gabriela Nunes |
-- +----------------+
SELECT nome FROM cliente WHERE telefone IS NULL ORDER BY nome;

-- 12. Datas comparam como datas. Para um DATETIME, o fim do período é
--     "antes do primeiro dia do mês seguinte".
-- Resultado esperado:
-- +----+---------------------+-----------+
-- | id | data_pedido         | status    |
-- +----+---------------------+-----------+
-- |  5 | 2026-04-02 11:00:00 | ENTREGUE  |
-- |  6 | 2026-04-09 16:45:00 | ENTREGUE  |
-- |  7 | 2026-04-15 08:20:00 | CANCELADO |
-- +----+---------------------+-----------+
SELECT id, data_pedido, status FROM pedido
WHERE data_pedido >= '2026-04-01' AND data_pedido < '2026-05-01' ORDER BY data_pedido;

-- 13. ORDER BY com dois critérios.
-- Resultado esperado:
-- +----+----------------+----------------+
-- | uf | cidade         | nome           |
-- +----+----------------+----------------+
-- | PR | Maringá        | Ana Souza      |
-- | PR | Londrina       | Bruno Lima     |
-- | PR | Curitiba       | Diego Rocha    |
-- | PR | Maringá        | Felipe Araújo  |
-- | PR | Curitiba       | Henrique Dias  |
-- | SC | Florianópolis  | Gabriela Nunes |
-- | SP | São Paulo      | Carla Mendes   |
-- | SP | Campinas       | Elisa Martins  |
-- +----+----------------+----------------+
SELECT uf, cidade, nome FROM cliente ORDER BY uf, nome;

-- 14. LIMIT e OFFSET: a segunda página, de três em três, dos mais caros.
-- Resultado esperado:
-- +----------------+--------+
-- | nome           | preco  |
-- +----------------+--------+
-- | SSD 1 TB       | 459.90 |
-- | Headset gamer  | 329.00 |
-- | Webcam Full HD | 279.00 |
-- +----------------+--------+
SELECT nome, preco FROM produto ORDER BY preco DESC LIMIT 3 OFFSET 3;
