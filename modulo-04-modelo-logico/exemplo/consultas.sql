-- Módulo 04: as chaves estrangeiras em ação.
-- Rode o banco.sql antes. Depois, um bloco de cada vez.

USE loja;

-- ---------------------------------------------------------------------------
-- Parte 1: a chave estrangeira é a ponte entre as tabelas
-- ---------------------------------------------------------------------------

-- 1. As categorias. Repare: vieram em ordem alfabética, e não pelo id. O MySQL
--    leu a tabela pelo índice do nome (que é UNIQUE). Sem ORDER BY, a ordem é
--    a que for mais cômoda para o banco, como o módulo 02 avisou.
-- Resultado esperado:
-- +----+---------------------+
-- | id | nome                |
-- +----+---------------------+
-- |  3 | Armazenamento       |
-- |  4 | Áudio               |
-- |  5 | Cabos e adaptadores |
-- |  2 | Monitores           |
-- |  1 | Periféricos         |
-- +----+---------------------+
SELECT * FROM categoria;

-- 2. Os produtos: cada um guarda só o NÚMERO da sua categoria (categoria_id).
-- Resultado esperado:
-- +----+------------------------+--------------+
-- | id | nome                   | categoria_id |
-- +----+------------------------+--------------+
-- |  1 | Teclado mecânico       |            1 |
-- |  2 | Mouse sem fio          |            1 |
-- |  3 | Monitor 24 polegadas   |            2 |
-- |  4 | Monitor 27 polegadas   |            2 |
-- |  5 | SSD 1 TB               |            3 |
-- |  6 | Pendrive 64 GB         |            3 |
-- |  7 | Headset gamer          |            4 |
-- |  8 | Caixa de som bluetooth |            4 |
-- |  9 | Webcam Full HD         |            1 |
-- | 10 | HD externo 2 TB        |            3 |
-- | 11 | Mousepad grande        |            1 |
-- +----+------------------------+--------------+
SELECT id, nome, categoria_id FROM produto;

-- 3. Seguindo a ponte: o nome da categoria de cada produto, buscado pela chave.
--    (Juntar tabelas é assunto do módulo 12. Aqui, só olhe o resultado.)
-- Resultado esperado:
-- +------------------------+---------------+
-- | produto                | categoria     |
-- +------------------------+---------------+
-- | HD externo 2 TB        | Armazenamento |
-- | Pendrive 64 GB         | Armazenamento |
-- | SSD 1 TB               | Armazenamento |
-- | Caixa de som bluetooth | Áudio         |
-- | Headset gamer          | Áudio         |
-- | Monitor 24 polegadas   | Monitores     |
-- | Monitor 27 polegadas   | Monitores     |
-- | Mouse sem fio          | Periféricos   |
-- | Mousepad grande        | Periféricos   |
-- | Teclado mecânico       | Periféricos   |
-- | Webcam Full HD         | Periféricos   |
-- +------------------------+---------------+
SELECT p.nome AS produto, c.nome AS categoria
FROM produto p
JOIN categoria c ON c.id = p.categoria_id
ORDER BY c.nome, p.nome;

-- 4. A estrutura da tabela associativa: as duas colunas marcadas com PRI formam,
--    juntas, a chave primária. E cada uma delas é também chave estrangeira.
-- Resultado esperado:
-- +----------------+---------------+------+-----+---------+-------+
-- | Field          | Type          | Null | Key | Default | Extra |
-- +----------------+---------------+------+-----+---------+-------+
-- | pedido_id      | int           | NO   | PRI | NULL    |       |
-- | produto_id     | int           | NO   | PRI | NULL    |       |
-- | quantidade     | int           | NO   |     | NULL    |       |
-- | preco_unitario | decimal(10,2) | NO   |     | NULL    |       |
-- +----------------+---------------+------+-----+---------+-------+
DESCRIBE item_pedido;

-- ---------------------------------------------------------------------------
-- Parte 2: o que a chave estrangeira recusa
-- ---------------------------------------------------------------------------

-- 5. Um produto numa categoria que não existe: seria um órfão.
-- Resultado esperado: erro 1452
INSERT INTO produto (nome, preco, estoque, categoria_id) VALUES ('Cabo HDMI', 39.90, 30, 99);

-- 6. Apagar a categoria Periféricos, que tem produtos: eles ficariam órfãos.
-- Resultado esperado: erro 1451
DELETE FROM categoria WHERE id = 1;

-- 7. Apagar a categoria Cabos e adaptadores, que não tem produto nenhum: pode.
-- Resultado esperado: 1 linha afetada
DELETE FROM categoria WHERE id = 5;

-- 8. O mesmo produto duas vezes no mesmo pedido: o par já existe.
-- Resultado esperado: erro 1062
INSERT INTO item_pedido (pedido_id, produto_id, quantidade, preco_unitario) VALUES (1, 1, 1, 250.00);

-- 9. Um segundo pagamento para o pedido 1: o 1:1 não deixa.
-- Resultado esperado: erro 1062
INSERT INTO pagamento (pedido_id, codigo_transacao, forma, valor, data_pagamento)
VALUES (1, 'PIX-260306-099', 'PIX', 309.90, '2026-03-06');

-- ---------------------------------------------------------------------------
-- Parte 3: o preço do dia (o "cheiro de código" do módulo 01, resolvido)
-- ---------------------------------------------------------------------------

-- 10. O pedido 8 comprou o SSD em promoção: o preço cobrado não é o de hoje.
-- Resultado esperado:
-- +------------------------+------------+----------------+---------------+
-- | nome                   | quantidade | preco_unitario | preco_de_hoje |
-- +------------------------+------------+----------------+---------------+
-- | Caixa de som bluetooth |          1 |         199.90 |        199.90 |
-- | SSD 1 TB               |          2 |         439.90 |        459.90 |
-- +------------------------+------------+----------------+---------------+
SELECT p.nome, i.quantidade, i.preco_unitario, p.preco AS preco_de_hoje
FROM item_pedido i
JOIN produto p ON p.id = i.produto_id
WHERE i.pedido_id = 8
ORDER BY p.nome;

-- 11. O mouse entra em promoção hoje...
-- Resultado esperado: 1 linha afetada
UPDATE produto SET preco = 79.90 WHERE id = 2;

-- 12. ...e o total do pedido 2, de março, continua o mesmo: 2 x 89,90.
-- Resultado esperado:
-- +-------------------+
-- | total_do_pedido_2 |
-- +-------------------+
-- |            179.80 |
-- +-------------------+
SELECT SUM(quantidade * preco_unitario) AS total_do_pedido_2
FROM item_pedido
WHERE pedido_id = 2;
