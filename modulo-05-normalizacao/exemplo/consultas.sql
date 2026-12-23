-- Módulo 05: as anomalias da tabela não normalizada, e a tabela normalizada sem elas.
-- Rode o banco.sql antes. Depois, um bloco de cada vez, EM ORDEM:
-- alguns blocos mudam os dados que os seguintes consultam.

USE loja;

-- ---------------------------------------------------------------------------
-- Parte 1: a primeira forma normal
-- ---------------------------------------------------------------------------

-- 1. Os itens numa célula só: para saber quantos mouses foram vendidos,
--    seria preciso ler e recortar o texto de cada linha.
-- Resultado esperado:
-- +-----------+-----------------------------------------------------------+
-- | pedido_id | itens                                                     |
-- +-----------+-----------------------------------------------------------+
-- |         1 | Teclado mecânico x1 (250.00); Mousepad grande x1 (59.90)  |
-- |         2 | Mouse sem fio x2 (89.90)                                  |
-- |         3 | Mouse sem fio x1 (89.90)                                  |
-- |         4 | Monitor 24 polegadas x1 (899.00)                          |
-- |         5 | SSD 1 TB x1 (459.90); Pendrive 64 GB x3 (49.90)           |
-- |         6 | Headset gamer x1 (329.00)                                 |
-- +-----------+-----------------------------------------------------------+
SELECT pedido_id, itens FROM pedido_planilha;

-- 2. Em 1FN, um item por linha. Agora dá para perguntar direto.
-- Resultado esperado:
-- +-----------+---------------+------------+
-- | pedido_id | produto       | quantidade |
-- +-----------+---------------+------------+
-- |         2 | Mouse sem fio |          2 |
-- |         3 | Mouse sem fio |          1 |
-- +-----------+---------------+------------+
SELECT pedido_id, produto, quantidade FROM item_bruto WHERE produto = 'Mouse sem fio';

-- ---------------------------------------------------------------------------
-- Parte 2: as anomalias da item_bruto
-- ---------------------------------------------------------------------------

-- 3. A repetição: o nome e a cidade da Ana aparecem em quatro linhas.
-- Resultado esperado:
-- +-----------+-------------------+--------------+----------------+
-- | pedido_id | produto           | cliente_nome | cliente_cidade |
-- +-----------+-------------------+--------------+----------------+
-- |         1 | Mousepad grande   | Ana Souza    | Maringá        |
-- |         1 | Teclado mecânico  | Ana Souza    | Maringá        |
-- |         3 | Mouse sem fio     | Ana Souza    | Maringá        |
-- |         6 | Headset gamer     | Ana Souza    | Maringá        |
-- +-----------+-------------------+--------------+----------------+
SELECT pedido_id, produto, cliente_nome, cliente_cidade
FROM item_bruto
WHERE cliente_email = 'ana.souza@email.com';

-- 4. Anomalia de atualização: a Ana mudou para Sarandi, mas alguém corrigiu
--    só o pedido mais recente dela.
-- Resultado esperado: 1 linha afetada
UPDATE item_bruto SET cliente_cidade = 'Sarandi' WHERE pedido_id = 6;

-- 5. Agora a mesma cliente mora em duas cidades.
-- Resultado esperado:
-- +--------------+----------------+
-- | cliente_nome | cliente_cidade |
-- +--------------+----------------+
-- | Ana Souza    | Maringá        |
-- | Ana Souza    | Sarandi        |
-- +--------------+----------------+
SELECT DISTINCT cliente_nome, cliente_cidade
FROM item_bruto
WHERE cliente_email = 'ana.souza@email.com'
ORDER BY cliente_cidade;

-- 6. Anomalia de inserção: um produto novo, que ainda não foi vendido,
--    não cabe na tabela, porque a chave pede um pedido.
-- Resultado esperado: erro 1048
INSERT INTO item_bruto (pedido_id, produto, data_pedido, cliente_email, cliente_nome,
                        cliente_cidade, categoria, quantidade, preco_unitario)
VALUES (NULL, 'Webcam Full HD', '2026-04-10', '-', '-', '-', 'Periféricos', 0, 279.00);

-- 7. Anomalia de exclusão: o pedido 5 foi cancelado e apagado...
-- Resultado esperado: 2 linhas afetadas
DELETE FROM item_bruto WHERE pedido_id = 5;

-- 8. ...e, junto com ele, sumiu a única informação de que o Pendrive
--    existe e é da categoria Armazenamento.
-- Resultado esperado: vazio
SELECT DISTINCT produto, categoria FROM item_bruto WHERE produto = 'Pendrive 64 GB';

-- ---------------------------------------------------------------------------
-- Parte 3: as mesmas operações nas tabelas normalizadas
-- ---------------------------------------------------------------------------

-- 9. A mudança da Ana é feita numa linha só, e vale para todos os pedidos dela.
-- Resultado esperado: 1 linha afetada
UPDATE cliente SET cidade = 'Sarandi' WHERE email = 'ana.souza@email.com';

-- 10. Um produto novo entra sem precisar de pedido nenhum.
-- Resultado esperado: 1 linha afetada
INSERT INTO produto (nome, preco, estoque, categoria_id) VALUES ('Cabo USB-C', 29.90, 50, 5);

-- 11. O Pendrive continua existindo, com a sua categoria, vendido ou não.
-- Resultado esperado:
-- +----------------+---------------+
-- | nome           | categoria     |
-- +----------------+---------------+
-- | Pendrive 64 GB | Armazenamento |
-- +----------------+---------------+
SELECT p.nome, c.nome AS categoria
FROM produto p
JOIN categoria c ON c.id = p.categoria_id
WHERE p.nome = 'Pendrive 64 GB';
