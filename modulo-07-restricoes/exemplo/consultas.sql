-- Módulo 07: uma tentativa de violação para cada restrição.
-- Rode o banco.sql antes. Depois, um bloco de cada vez, em ordem.

USE loja;

-- 1. NOT NULL: produto sem nome.
-- Resultado esperado: erro 1048
INSERT INTO produto (nome, preco, categoria_id) VALUES (NULL, 10.00, 1);

-- 2. Coluna obrigatória esquecida, sem valor padrão.
-- Resultado esperado: erro 1364
INSERT INTO produto (nome, categoria_id) VALUES ('Cabo HDMI', 5);

-- 3. UNIQUE: e-mail repetido, com maiúsculas. Para o banco é o mesmo.
-- Resultado esperado: erro 1062
INSERT INTO cliente (nome, email, cidade, uf, data_cadastro)
VALUES ('Outra Ana', 'ANA.SOUZA@email.com', 'Maringá', 'PR', '2026-08-20');

-- 4. CHECK de faixa: preço negativo.
-- Resultado esperado: erro 3819
INSERT INTO produto (nome, preco, categoria_id) VALUES ('Cabo HDMI', -5.00, 5);

-- 5. CHECK de lista: situação que não existe.
-- Resultado esperado: erro 3819
UPDATE pedido SET status = 'EXTRAVIADO' WHERE id = 1;

-- 6. DEFAULT: sem estoque informado, entra 0.
-- Resultado esperado: 1 linha afetada
INSERT INTO produto (nome, preco, categoria_id) VALUES ('Cabo HDMI', 29.90, 5);

-- Resultado esperado:
-- +-----------+---------+
-- | nome      | estoque |
-- +-----------+---------+
-- | Cabo HDMI |       0 |
-- +-----------+---------+
SELECT nome, estoque FROM produto WHERE nome = 'Cabo HDMI';

-- 7. FOREIGN KEY: categoria que não existe.
-- Resultado esperado: erro 1452
INSERT INTO produto (nome, preco, categoria_id) VALUES ('Adaptador', 15.00, 99);

-- 8. PRIMARY KEY composta: o mesmo produto duas vezes no mesmo pedido.
-- Resultado esperado: erro 1062
INSERT INTO item_pedido VALUES (1, 1, 2, 250.00);

-- ---------------------------------------------------------------------------
-- ON DELETE: o que acontece com os filhos
-- ---------------------------------------------------------------------------

-- 9. RESTRICT (o padrão): a categoria com produtos não sai.
-- Resultado esperado: erro 1451
DELETE FROM categoria WHERE id = 1;

-- 10. O pedido 14 não tem pagamento e tem dois itens.
-- Resultado esperado:
-- +----------+
-- | COUNT(*) |
-- +----------+
-- |        2 |
-- +----------+
SELECT COUNT(*) FROM item_pedido WHERE pedido_id = 14;

-- 11. CASCADE: apagar o pedido leva os itens junto.
-- Resultado esperado: 1 linha afetada
DELETE FROM pedido WHERE id = 14;

-- Resultado esperado:
-- +----------+
-- | COUNT(*) |
-- +----------+
-- |        0 |
-- +----------+
SELECT COUNT(*) FROM item_pedido WHERE pedido_id = 14;

-- 12. O pedido 1 tem pagamento, e o pagamento não é CASCADE.
-- Resultado esperado: erro 1451
DELETE FROM pedido WHERE id = 1;

-- ---------------------------------------------------------------------------
-- Restrições depois que a tabela já existe
-- ---------------------------------------------------------------------------

-- 13. Acrescentar uma regra que os dados atuais já quebram é recusado.
-- Resultado esperado: erro 3819
ALTER TABLE cliente ADD CONSTRAINT ck_cliente_telefone CHECK (telefone IS NOT NULL);

-- 14. Uma regra que todos cumprem entra.
ALTER TABLE cliente ADD CONSTRAINT ck_cliente_uf CHECK (CHAR_LENGTH(uf) = 2);

-- 15. E sai pelo nome.
ALTER TABLE cliente DROP CONSTRAINT ck_cliente_uf;
