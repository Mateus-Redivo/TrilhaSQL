-- Módulo 00: as primeiras consultas.
-- Rode o banco.sql antes. Depois, rode uma consulta de cada vez
-- (no Workbench: clique na linha e aperte Ctrl + Enter) e compare
-- o que aparece com o resultado esperado escrito acima dela.

USE loja;

-- 1. Tudo o que existe na tabela de produtos.
-- Resultado esperado:
-- +----+----------------------+--------+---------+
-- | id | nome                 | preco  | estoque |
-- +----+----------------------+--------+---------+
-- |  1 | Teclado mecânico     | 250.00 |      15 |
-- |  2 | Mouse sem fio        |  89.90 |      40 |
-- |  3 | Monitor 24 polegadas | 899.00 |       8 |
-- |  4 | SSD 1 TB             | 459.90 |      20 |
-- |  5 | Pendrive 64 GB       |  49.90 |       0 |
-- |  6 | Headset gamer        | 329.00 |      12 |
-- +----+----------------------+--------+---------+
SELECT * FROM produto;

-- 2. Só o nome e o preço de cada produto.
-- Resultado esperado:
-- +----------------------+--------+
-- | nome                 | preco  |
-- +----------------------+--------+
-- | Teclado mecânico     | 250.00 |
-- | Mouse sem fio        |  89.90 |
-- | Monitor 24 polegadas | 899.00 |
-- | SSD 1 TB             | 459.90 |
-- | Pendrive 64 GB       |  49.90 |
-- | Headset gamer        | 329.00 |
-- +----------------------+--------+
SELECT nome, preco FROM produto;

-- 3. Só os produtos que custam menos de 100 reais.
-- Resultado esperado:
-- +----------------+-------+
-- | nome           | preco |
-- +----------------+-------+
-- | Mouse sem fio  | 89.90 |
-- | Pendrive 64 GB | 49.90 |
-- +----------------+-------+
SELECT nome, preco FROM produto WHERE preco < 100;

-- 4. Quantos produtos a loja tem cadastrados.
-- Resultado esperado:
-- +----------+
-- | COUNT(*) |
-- +----------+
-- |        6 |
-- +----------+
SELECT COUNT(*) FROM produto;
