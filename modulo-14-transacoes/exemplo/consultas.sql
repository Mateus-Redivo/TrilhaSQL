-- Módulo 14: tudo ou nada.
-- Rode o banco.sql antes. Depois, um comando de cada vez, em ordem, sem fechar
-- a aba: a transação vive na conexão.

USE loja;

-- ---------------------------------------------------------------------------
-- 1. Pagar o pedido 13: baixar o estoque, registrar o pagamento, mudar a
--    situação. As três coisas, ou nenhuma.
-- ---------------------------------------------------------------------------

START TRANSACTION;

UPDATE produto SET estoque = estoque - 1 WHERE id = 1;
INSERT INTO pagamento (pedido_id, codigo_transacao, forma, valor, data_pagamento)
VALUES (13, 'PIX-260815-013', 'PIX', 250.00, '2026-08-15');
UPDATE pedido SET status = 'PAGO' WHERE id = 13;

COMMIT;

-- Resultado esperado:
-- +----+--------+
-- | id | status |
-- +----+--------+
-- | 13 | PAGO   |
-- +----+--------+
SELECT id, status FROM pedido WHERE id = 13;

-- ---------------------------------------------------------------------------
-- 2. ROLLBACK: desistir.
-- ---------------------------------------------------------------------------

START TRANSACTION;

-- Resultado esperado: 12 linhas afetadas
DELETE FROM pagamento;

-- Resultado esperado:
-- +------------+
-- | pagamentos |
-- +------------+
-- |          0 |
-- +------------+
SELECT COUNT(*) AS pagamentos FROM pagamento;

ROLLBACK;

-- Resultado esperado:
-- +------------+
-- | pagamentos |
-- +------------+
-- |         12 |
-- +------------+
SELECT COUNT(*) AS pagamentos FROM pagamento;

-- ---------------------------------------------------------------------------
-- 3. Um erro NÃO desfaz a transação sozinho.
-- ---------------------------------------------------------------------------

START TRANSACTION;

UPDATE produto SET estoque = estoque - 1 WHERE id = 2;

-- O pedido 13 já tem pagamento: este comando falha.
-- Resultado esperado: erro 1062
INSERT INTO pagamento (pedido_id, codigo_transacao, forma, valor, data_pagamento)
VALUES (13, 'PIX-260815-099', 'PIX', 250.00, '2026-08-15');

-- A baixa do estoque continua valendo dentro da transação.
-- Resultado esperado:
-- +---------+
-- | estoque |
-- +---------+
-- |      39 |
-- +---------+
SELECT estoque FROM produto WHERE id = 2;

-- Quem decide é você (ou o programa).
ROLLBACK;

-- Resultado esperado:
-- +---------+
-- | estoque |
-- +---------+
-- |      40 |
-- +---------+
SELECT estoque FROM produto WHERE id = 2;

-- ---------------------------------------------------------------------------
-- 4. SAVEPOINT: desfazer só uma parte.
-- ---------------------------------------------------------------------------

START TRANSACTION;
INSERT INTO categoria (nome) VALUES ('Redes');
SAVEPOINT depois_da_categoria;
INSERT INTO categoria (nome) VALUES ('Energia');
ROLLBACK TO SAVEPOINT depois_da_categoria;
COMMIT;

-- Resultado esperado:
-- +-------+
-- | nome  |
-- +-------+
-- | Redes |
-- +-------+
SELECT nome FROM categoria WHERE nome IN ('Redes', 'Energia');

-- ---------------------------------------------------------------------------
-- 5. CREATE, ALTER e DROP fazem COMMIT por conta própria.
-- ---------------------------------------------------------------------------

START TRANSACTION;
DELETE FROM categoria WHERE nome = 'Redes';
CREATE TABLE rascunho (id INT PRIMARY KEY);
ROLLBACK;

-- A categoria não voltou.
-- Resultado esperado:
-- +-------+
-- | redes |
-- +-------+
-- |     0 |
-- +-------+
SELECT COUNT(*) AS redes FROM categoria WHERE nome = 'Redes';

DROP TABLE rascunho;
