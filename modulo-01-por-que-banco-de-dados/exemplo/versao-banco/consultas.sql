-- Módulo 01: as perguntas que a planilha respondia mal, e as sujeiras que ela aceitava.
-- Rode o banco.sql antes. Depois, rode um bloco de cada vez e compare com
-- o resultado esperado. Não se preocupe com a sintaxe: cada comando tem o seu
-- módulo mais adiante. Olhe para o RESULTADO.

USE loja;

-- ---------------------------------------------------------------------------
-- Parte 1: cada coisa num lugar só
-- ---------------------------------------------------------------------------

-- 1. Os clientes. A Ana aparece uma vez, com uma cidade e um e-mail.
-- Resultado esperado:
-- +----+---------------+-----------------------+------------+
-- | id | nome          | email                 | cidade     |
-- +----+---------------+-----------------------+------------+
-- |  1 | Ana Souza     | ana.souza@email.com   | Maringá    |
-- |  2 | Bruno Lima    | bruno.lima@email.com  | Londrina   |
-- |  3 | Carla Mendes  | carla@email.com       | São Paulo  |
-- |  4 | Diego Rocha   | diego.rocha@email.com | Curitiba   |
-- |  5 | Elisa Martins | elisa.m@email.com     | Campinas   |
-- +----+---------------+-----------------------+------------+
SELECT * FROM cliente;

-- 2. As vendas, montadas como na planilha. O nome, a cidade e o preço vêm
--    das outras tabelas, e o total é calculado na hora.
-- Resultado esperado:
-- +------------+---------------+------------+----------------------+--------+------------+--------+
-- | data_venda | cliente       | cidade     | produto              | preco  | quantidade | total  |
-- +------------+---------------+------------+----------------------+--------+------------+--------+
-- | 2026-03-05 | Ana Souza     | Maringá    | Teclado mecânico     | 250.00 |          1 | 250.00 |
-- | 2026-03-05 | Bruno Lima    | Londrina   | Mouse sem fio        |  89.90 |          2 | 179.80 |
-- | 2026-03-12 | Ana Souza     | Maringá    | Mouse sem fio        |  89.90 |          1 |  89.90 |
-- | 2026-03-18 | Carla Mendes  | São Paulo  | Monitor 24 polegadas | 899.00 |          1 | 899.00 |
-- | 2026-04-02 | Bruno Lima    | Londrina   | SSD 1 TB             | 459.90 |          1 | 459.90 |
-- | 2026-04-09 | Ana Souza     | Maringá    | Headset gamer        | 329.00 |          1 | 329.00 |
-- | 2026-04-15 | Diego Rocha   | Curitiba   | Mouse sem fio        |  89.90 |          3 | 269.70 |
-- | 2026-05-03 | Elisa Martins | Campinas   | SSD 1 TB             | 459.90 |          2 | 919.80 |
-- +------------+---------------+------------+----------------------+--------+------------+--------+
SELECT v.data_venda, c.nome AS cliente, c.cidade, p.nome AS produto,
       p.preco, v.quantidade, v.quantidade * p.preco AS total
FROM venda v
JOIN cliente c ON c.id = v.cliente_id
JOIN produto p ON p.id = v.produto_id
ORDER BY v.data_venda, v.id;

-- ---------------------------------------------------------------------------
-- Parte 2: perguntas que davam trabalho na planilha
-- ---------------------------------------------------------------------------

-- 3. Quanto cada cliente já gastou, do maior para o menor.
-- Resultado esperado:
-- +---------------+-------------+
-- | cliente       | total_gasto |
-- +---------------+-------------+
-- | Elisa Martins |      919.80 |
-- | Carla Mendes  |      899.00 |
-- | Ana Souza     |      668.90 |
-- | Bruno Lima    |      639.70 |
-- | Diego Rocha   |      269.70 |
-- +---------------+-------------+
SELECT c.nome AS cliente, SUM(v.quantidade * p.preco) AS total_gasto
FROM venda v
JOIN cliente c ON c.id = v.cliente_id
JOIN produto p ON p.id = v.produto_id
GROUP BY c.nome
ORDER BY total_gasto DESC;

-- 4. Quantas vendas foram para clientes de Maringá. Na planilha, a cidade
--    estava escrita de três jeitos; aqui ela existe uma vez só.
-- Resultado esperado:
-- +-------------------+
-- | vendas_em_maringa |
-- +-------------------+
-- |                 3 |
-- +-------------------+
SELECT COUNT(*) AS vendas_em_maringa
FROM venda v
JOIN cliente c ON c.id = v.cliente_id
WHERE c.cidade = 'Maringá';

-- 5. A Ana trocou de e-mail. A mudança é feita num lugar só...
-- Resultado esperado: 1 linha afetada
UPDATE cliente SET email = 'ana.s@email.com' WHERE id = 1;

-- 6. ...e aparece em todas as vendas dela, sem precisar corrigir linha por linha.
-- Resultado esperado:
-- +------------+-----------+-----------------+
-- | data_venda | nome      | email           |
-- +------------+-----------+-----------------+
-- | 2026-03-05 | Ana Souza | ana.s@email.com |
-- | 2026-03-12 | Ana Souza | ana.s@email.com |
-- | 2026-04-09 | Ana Souza | ana.s@email.com |
-- +------------+-----------+-----------------+
SELECT v.data_venda, c.nome, c.email
FROM venda v
JOIN cliente c ON c.id = v.cliente_id
WHERE c.id = 1
ORDER BY v.data_venda;

-- ---------------------------------------------------------------------------
-- Parte 3: o banco recusa o que não faz sentido
-- ---------------------------------------------------------------------------

-- 7. Quantidade negativa, como na linha do Diego na planilha.
--    Recusada pela regra quantidade_positiva.
-- Resultado esperado: erro 3819
INSERT INTO venda (data_venda, cliente_id, produto_id, quantidade)
VALUES ('2026-04-28', 4, 5, -2);

-- 8. Preço escrito por extenso. A coluna preco só aceita número.
-- Resultado esperado: erro 1366
INSERT INTO produto (nome, preco) VALUES ('Teclado simples', 'cento e vinte');

-- 9. 31 de fevereiro. A coluna data_venda só aceita datas que existem.
-- Resultado esperado: erro 1292
INSERT INTO venda (data_venda, cliente_id, produto_id, quantidade)
VALUES ('2026-02-31', 3, 6, 2);

-- 10. Uma venda para o cliente 99, que não existe.
-- Resultado esperado: erro 1452
INSERT INTO venda (data_venda, cliente_id, produto_id, quantidade)
VALUES ('2026-05-10', 99, 1, 1);

-- 11. Um segundo cliente com o e-mail do Bruno.
-- Resultado esperado: erro 1062
INSERT INTO cliente (nome, email, cidade)
VALUES ('Bruno L.', 'bruno.lima@email.com', 'Londrina');

-- 12. Depois de cinco tentativas, nenhuma sujeira entrou: continuam 8 vendas.
-- Resultado esperado:
-- +-----------------+
-- | total_de_vendas |
-- +-----------------+
-- |               8 |
-- +-----------------+
SELECT COUNT(*) AS total_de_vendas FROM venda;
