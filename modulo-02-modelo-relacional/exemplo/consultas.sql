-- Módulo 02: olhando uma tabela por dentro.
-- Rode o banco.sql antes. Depois, um bloco de cada vez.

USE loja;

-- ---------------------------------------------------------------------------
-- Parte 1: a estrutura (as colunas) e o conteúdo (as linhas)
-- ---------------------------------------------------------------------------

-- 1. A estrutura da tabela produto: uma linha por COLUNA, com o tipo de cada uma.
-- Resultado esperado:
-- +---------+---------------+------+-----+---------+----------------+
-- | Field   | Type          | Null | Key | Default | Extra          |
-- +---------+---------------+------+-----+---------+----------------+
-- | id      | int           | NO   | PRI | NULL    | auto_increment |
-- | nome    | varchar(100)  | NO   |     | NULL    |                |
-- | preco   | decimal(10,2) | NO   |     | NULL    |                |
-- | estoque | int           | NO   |     | NULL    |                |
-- +---------+---------------+------+-----+---------+----------------+
DESCRIBE produto;

-- 2. O conteúdo da tabela produto: uma linha por PRODUTO.
-- Resultado esperado:
-- +----+----------------------+--------+---------+
-- | id | nome                 | preco  | estoque |
-- +----+----------------------+--------+---------+
-- |  1 | Teclado mecânico     | 250.00 |      15 |
-- |  2 | Mouse sem fio        |  89.90 |      40 |
-- |  3 | Monitor 24 polegadas | 899.00 |       8 |
-- |  4 | SSD 1 TB             | 459.90 |      20 |
-- |  5 | Pendrive 64 GB       |  49.90 |       0 |
-- +----+----------------------+--------+---------+
SELECT * FROM produto;

-- 3. A estrutura da tabela cliente. Repare na coluna Null: só o telefone aceita vazio.
-- Resultado esperado:
-- +----------+--------------+------+-----+---------+----------------+
-- | Field    | Type         | Null | Key | Default | Extra          |
-- +----------+--------------+------+-----+---------+----------------+
-- | id       | int          | NO   | PRI | NULL    | auto_increment |
-- | nome     | varchar(100) | NO   |     | NULL    |                |
-- | email    | varchar(100) | NO   |     | NULL    |                |
-- | telefone | varchar(20)  | YES  |     | NULL    |                |
-- | cidade   | varchar(50)  | NO   |     | NULL    |                |
-- | uf       | char(2)      | NO   |     | NULL    |                |
-- +----------+--------------+------+-----+---------+----------------+
DESCRIBE cliente;

-- ---------------------------------------------------------------------------
-- Parte 2: a chave primária não se repete
-- ---------------------------------------------------------------------------

-- 4. Um produto com o id 2, que já existe.
-- Resultado esperado: erro 1062
INSERT INTO produto (id, nome, preco, estoque) VALUES (2, 'Mouse com fio', 39.90, 10);

-- 5. Um estado com a sigla PR, que já existe (chave natural).
-- Resultado esperado: erro 1062
INSERT INTO estado (uf, nome) VALUES ('PR', 'Paraíba');

-- 6. Sem informar o id, o banco escolhe o próximo número sozinho.
-- Resultado esperado: 1 linha afetada
INSERT INTO produto (nome, preco, estoque) VALUES ('Mouse com fio', 39.90, 10);

-- 7. O produto novo ganhou o id 6.
-- Resultado esperado:
-- +----+---------------+-------+---------+
-- | id | nome          | preco | estoque |
-- +----+---------------+-------+---------+
-- |  6 | Mouse com fio | 39.90 |      10 |
-- +----+---------------+-------+---------+
SELECT * FROM produto WHERE nome = 'Mouse com fio';

-- 8. A chave primária também não aceita vazio.
-- Resultado esperado: erro 1048
INSERT INTO estado (uf, nome) VALUES (NULL, 'Bahia');

-- ---------------------------------------------------------------------------
-- Parte 3: NULL não é zero nem texto vazio
-- ---------------------------------------------------------------------------

-- 9. Os clientes e seus telefones. Bruno e Diego não informaram (NULL);
--    a Elisa informou um texto vazio ('').
-- Resultado esperado:
-- +---------------+-----------------+
-- | nome          | telefone        |
-- +---------------+-----------------+
-- | Ana Souza     | (44) 99811-2233 |
-- | Bruno Lima    | NULL            |
-- | Carla Mendes  | (11) 98765-4321 |
-- | Diego Rocha   | NULL            |
-- | Elisa Martins |                 |
-- +---------------+-----------------+
SELECT nome, telefone FROM cliente;

-- 10. Procurar NULL com o sinal de igual não encontra ninguém.
-- Resultado esperado: vazio
SELECT nome FROM cliente WHERE telefone = NULL;

-- 11. Para procurar NULL, o SQL tem um operador próprio: IS NULL (módulo 09).
-- Resultado esperado:
-- +-------------+
-- | nome        |
-- +-------------+
-- | Bruno Lima  |
-- | Diego Rocha |
-- +-------------+
SELECT nome FROM cliente WHERE telefone IS NULL;

-- 12. O texto vazio é um valor como outro qualquer, e o = encontra.
-- Resultado esperado:
-- +---------------+
-- | nome          |
-- +---------------+
-- | Elisa Martins |
-- +---------------+
SELECT nome FROM cliente WHERE telefone = '';
