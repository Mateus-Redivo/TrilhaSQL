-- Módulo 08: inserir, alterar e apagar.
-- Rode o banco.sql antes. Depois, um bloco de cada vez, em ordem.

USE loja;

-- ---------------------------------------------------------------------------
-- INSERT
-- ---------------------------------------------------------------------------

-- 1. A lista de colunas diz a ordem dos valores. O id e o estoque ficam de
--    fora: um é numerado pelo banco, o outro tem DEFAULT.
-- Resultado esperado: 1 linha afetada
INSERT INTO produto (nome, preco, categoria_id) VALUES ('Cabo HDMI', 29.90, 5);

-- 2. Qual número o banco escolheu?
-- Resultado esperado:
-- +------------------+
-- | LAST_INSERT_ID() |
-- +------------------+
-- |               12 |
-- +------------------+
SELECT LAST_INSERT_ID();

-- 3. Várias linhas num comando só.
-- Resultado esperado: 2 linhas afetadas
INSERT INTO produto (nome, preco, estoque, categoria_id) VALUES
    ('Adaptador USB-C', 45.00, 30, 5),
    ('Cabo de rede 5 m', 22.50, 50, 5);

-- 4. Um erro em qualquer linha recusa o comando inteiro.
-- Resultado esperado: erro 1452
INSERT INTO produto (nome, preco, categoria_id) VALUES
    ('Filtro de linha', 60.00, 5),
    ('Produto sem categoria', 10.00, 99);

-- Resultado esperado:
-- +----------+
-- | COUNT(*) |
-- +----------+
-- |        3 |
-- +----------+
SELECT COUNT(*) FROM produto WHERE categoria_id = 5;

-- ---------------------------------------------------------------------------
-- UPDATE
-- ---------------------------------------------------------------------------

-- 5. Uma linha, pela chave primária.
-- Resultado esperado: 1 linha afetada
UPDATE produto SET preco = 34.90, estoque = 20 WHERE nome = 'Cabo HDMI';

-- 6. O valor novo pode usar o antigo. Antes, um SELECT com o MESMO WHERE.
-- Resultado esperado:
-- +------------------+-------+------------+
-- | nome             | preco | novo_preco |
-- +------------------+-------+------------+
-- | Cabo HDMI        | 34.90 |    38.3900 |
-- | Adaptador USB-C  | 45.00 |    49.5000 |
-- | Cabo de rede 5 m | 22.50 |    24.7500 |
-- +------------------+-------+------------+
SELECT nome, preco, preco * 1.10 AS novo_preco FROM produto WHERE categoria_id = 5 ORDER BY id;

-- Resultado esperado: 3 linhas afetadas
UPDATE produto SET preco = preco * 1.10 WHERE categoria_id = 5;

-- 7. Gravar o valor que já está lá não altera nenhuma linha.
-- Resultado esperado: 0 linhas afetadas
UPDATE produto SET estoque = 20 WHERE nome = 'Cabo HDMI';

-- ---------------------------------------------------------------------------
-- DELETE
-- ---------------------------------------------------------------------------

-- 8. Apaga as linhas que passam no filtro.
-- Resultado esperado: 1 linha afetada
DELETE FROM produto WHERE nome = 'Cabo de rede 5 m';

-- 9. A chave estrangeira continua valendo: produto já vendido não sai.
-- Resultado esperado: erro 1451
DELETE FROM produto WHERE id = 1;

-- 10. Condição que não acha nada: não é erro.
-- Resultado esperado: 0 linhas afetadas
DELETE FROM produto WHERE id = 999;

-- ---------------------------------------------------------------------------
-- O WHERE esquecido (estamos num banco de brinquedo, de propósito)
-- ---------------------------------------------------------------------------

-- 11. Sem WHERE, o comando vale para TODAS as linhas.
-- Resultado esperado: 6 linhas afetadas
UPDATE cliente SET cidade = 'Maringá';

-- Resultado esperado:
-- +---------------------+
-- | clientes_em_maringa |
-- +---------------------+
-- |                   8 |
-- +---------------------+
SELECT COUNT(*) AS clientes_em_maringa FROM cliente WHERE cidade = 'Maringá';

-- 12. TRUNCATE esvazia a tabela inteira e não aceita WHERE. Numa tabela que é
--     apontada por uma chave estrangeira, é recusado.
-- Resultado esperado: erro 1701
TRUNCATE TABLE produto;

-- Para voltar ao normal, rode o banco.sql de novo.
