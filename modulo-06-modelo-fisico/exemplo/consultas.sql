-- Módulo 06: criando, alterando e apagando tabelas.
-- Rode o banco.sql antes. Depois, um bloco de cada vez, em ordem.

USE loja;

-- ---------------------------------------------------------------------------
-- Parte 1: criar
-- ---------------------------------------------------------------------------

-- 1. A primeira tabela. Cada linha é uma coluna: nome e tipo.
CREATE TABLE categoria (
    id   INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50)
);

-- 2. Uma tabela com um tipo para cada natureza de dado.
CREATE TABLE produto (
    id           INT PRIMARY KEY AUTO_INCREMENT,
    nome         VARCHAR(100),
    preco        DECIMAL(10, 2),
    estoque      INT,
    categoria_id INT
);

-- 3. As tabelas que existem agora.
-- Resultado esperado:
-- +----------------+
-- | Tables_in_loja |
-- +----------------+
-- | categoria      |
-- | produto        |
-- +----------------+
SHOW TABLES;

-- 4. A estrutura de uma delas.
-- Resultado esperado:
-- +--------------+---------------+------+-----+---------+----------------+
-- | Field        | Type          | Null | Key | Default | Extra          |
-- +--------------+---------------+------+-----+---------+----------------+
-- | id           | int           | NO   | PRI | NULL    | auto_increment |
-- | nome         | varchar(100)  | YES  |     | NULL    |                |
-- | preco        | decimal(10,2) | YES  |     | NULL    |                |
-- | estoque      | int           | YES  |     | NULL    |                |
-- | categoria_id | int           | YES  |     | NULL    |                |
-- +--------------+---------------+------+-----+---------+----------------+
DESCRIBE produto;

-- 5. Criar de novo uma tabela que já existe é erro.
-- Resultado esperado: erro 1050
CREATE TABLE categoria (id INT PRIMARY KEY);

-- 6. Com IF NOT EXISTS, o mesmo pedido só gera um aviso.
CREATE TABLE IF NOT EXISTS categoria (id INT PRIMARY KEY);

-- ---------------------------------------------------------------------------
-- Parte 2: o tipo decide o que entra
-- ---------------------------------------------------------------------------

-- 7. Uma linha comportada.
-- Resultado esperado: 1 linha afetada
INSERT INTO produto (nome, preco, estoque, categoria_id) VALUES ('Teclado mecânico', 250.00, 15, 1);

-- 8. Texto numa coluna de número: recusado.
-- Resultado esperado: erro 1366
INSERT INTO produto (nome, preco) VALUES ('Mouse', 'oitenta');

-- 9. Número com casas demais para DECIMAL(10, 2): é arredondado, com aviso.
-- Resultado esperado: 1 linha afetada
INSERT INTO produto (nome, preco) VALUES ('Cabo', 19.999);

-- Resultado esperado:
-- +-------------------+--------+
-- | nome              | preco  |
-- +-------------------+--------+
-- | Teclado mecânico  | 250.00 |
-- | Cabo              |  20.00 |
-- +-------------------+--------+
SELECT nome, preco FROM produto ORDER BY id;

-- 10. A armadilha do FLOAT: três moedas de 10 centavos.
CREATE TABLE moeda (
    com_float   FLOAT,
    com_decimal DECIMAL(10, 2)
);
INSERT INTO moeda VALUES (0.1, 0.1), (0.1, 0.1), (0.1, 0.1);

-- Resultado esperado:
-- +---------------------+------------------+
-- | SUM(com_float)      | SUM(com_decimal) |
-- +---------------------+------------------+
-- | 0.30000000447034836 |             0.30 |
-- +---------------------+------------------+
SELECT SUM(com_float), SUM(com_decimal) FROM moeda;

-- ---------------------------------------------------------------------------
-- Parte 3: alterar
-- ---------------------------------------------------------------------------

-- 11. Acrescentar uma coluna. As linhas que já existem ficam com NULL nela.
ALTER TABLE produto ADD COLUMN descricao TEXT;

-- 12. Mudar o tipo de uma coluna.
ALTER TABLE produto MODIFY COLUMN nome VARCHAR(150);

-- 13. Mudar o nome de uma coluna.
ALTER TABLE produto RENAME COLUMN estoque TO quantidade_estoque;

-- 14. Remover uma coluna. Os dados dela vão junto, sem volta.
ALTER TABLE produto DROP COLUMN descricao;

-- Resultado esperado:
-- +--------------------+---------------+------+-----+---------+----------------+
-- | Field              | Type          | Null | Key | Default | Extra          |
-- +--------------------+---------------+------+-----+---------+----------------+
-- | id                 | int           | NO   | PRI | NULL    | auto_increment |
-- | nome               | varchar(150)  | YES  |     | NULL    |                |
-- | preco              | decimal(10,2) | YES  |     | NULL    |                |
-- | quantidade_estoque | int           | YES  |     | NULL    |                |
-- | categoria_id       | int           | YES  |     | NULL    |                |
-- +--------------------+---------------+------+-----+---------+----------------+
DESCRIBE produto;

-- 15. O banco guarda o comando que recria a tabela.
SHOW CREATE TABLE produto;

-- 16. Diminuir uma coluna não pode cortar o que já está gravado.
-- Resultado esperado: erro 1406
ALTER TABLE produto MODIFY COLUMN nome VARCHAR(5);

-- ---------------------------------------------------------------------------
-- Parte 4: apagar
-- ---------------------------------------------------------------------------

-- 17. DROP TABLE apaga a tabela inteira, com os dados, sem perguntar.
DROP TABLE moeda;

-- Resultado esperado: erro 1051
DROP TABLE moeda;

-- 18. Com IF EXISTS, apagar o que não existe não é erro.
DROP TABLE IF EXISTS moeda;

-- Resultado esperado:
-- +----------------+
-- | Tables_in_loja |
-- +----------------+
-- | categoria      |
-- | produto        |
-- +----------------+
SHOW TABLES;
