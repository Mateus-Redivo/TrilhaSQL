-- Demonstrações do guia tipos-e-restricoes.md.
-- Rode este arquivo um bloco de cada vez: cada erro é de propósito.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS tipos;
CREATE DATABASE tipos;
USE tipos;

CREATE TABLE ficha (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    idade      TINYINT UNSIGNED,
    quantidade INT,
    preco      DECIMAL(5, 2),
    uf         CHAR(2),
    apelido    VARCHAR(5),
    nascimento DATE
);

-- 1. Número maior do que cabe no tipo.
-- Resultado esperado: erro 1264
INSERT INTO ficha (idade) VALUES (300);

-- 2. DECIMAL(5, 2) vai até 999.99.
-- Resultado esperado: erro 1264
INSERT INTO ficha (preco) VALUES (1000.00);

-- 3. Texto maior do que o VARCHAR.
-- Resultado esperado: erro 1406
INSERT INTO ficha (apelido) VALUES ('Guilherme');

-- 4. Data que não existe.
-- Resultado esperado: erro 1292
INSERT INTO ficha (nascimento) VALUES ('2026-02-30');

-- 5. Texto onde se esperava número.
-- Resultado esperado: erro 1366
INSERT INTO ficha (quantidade) VALUES ('dez');

-- 6. O zero da frente some num número e fica num texto.
-- Resultado esperado:
-- +-------------+-------------+
-- | como_numero | como_texto  |
-- +-------------+-------------+
-- |  4512398700 | 04512398700 |
-- +-------------+-------------+
SELECT CAST('04512398700' AS UNSIGNED) AS como_numero, '04512398700' AS como_texto;

-- 7. FLOAT é aproximado; DECIMAL é exato.
CREATE TABLE moeda (com_float FLOAT, com_decimal DECIMAL(10, 2));
INSERT INTO moeda VALUES (0.1, 0.1), (0.1, 0.1), (0.1, 0.1);

-- Resultado esperado:
-- +---------------------+------------------+
-- | SUM(com_float)      | SUM(com_decimal) |
-- +---------------------+------------------+
-- | 0.30000000447034836 |             0.30 |
-- +---------------------+------------------+
SELECT SUM(com_float), SUM(com_decimal) FROM moeda;

-- 8. NULL, texto vazio e zero são três coisas diferentes.
CREATE TABLE vazio (texto VARCHAR(10), numero INT);
INSERT INTO vazio VALUES (NULL, NULL), ('', 0), ('a', 5);

-- Resultado esperado:
-- +--------+--------+---------+--------+
-- | linhas | textos | numeros | media  |
-- +--------+--------+---------+--------+
-- |      3 |      2 |       2 | 2.5000 |
-- +--------+--------+---------+--------+
SELECT COUNT(*) AS linhas, COUNT(texto) AS textos, COUNT(numero) AS numeros, AVG(numero) AS media FROM vazio;

-- Resultado esperado:
-- +--------+
-- | vazios |
-- +--------+
-- |      1 |
-- +--------+
SELECT COUNT(*) AS vazios FROM vazio WHERE texto = '';

-- Resultado esperado:
-- +-------+
-- | nulos |
-- +-------+
-- |     1 |
-- +-------+
SELECT COUNT(*) AS nulos FROM vazio WHERE texto IS NULL;

-- 9. A comparação ignora maiúscula e acento (collation utf8mb4_0900_ai_ci).
-- Resultado esperado:
-- +--------+
-- | iguais |
-- +--------+
-- |      1 |
-- +--------+
SELECT 'Maringá' = 'MARINGA' AS iguais;

-- 10. Coluna gerada: o banco calcula e mantém.
CREATE TABLE item (
    quantidade INT NOT NULL,
    preco      DECIMAL(8, 2) NOT NULL,
    subtotal   DECIMAL(10, 2) GENERATED ALWAYS AS (quantidade * preco) STORED
);
INSERT INTO item (quantidade, preco) VALUES (3, 49.90);

-- Resultado esperado:
-- +------------+-------+----------+
-- | quantidade | preco | subtotal |
-- +------------+-------+----------+
-- |          3 | 49.90 |   149.70 |
-- +------------+-------+----------+
SELECT * FROM item;

-- Uma coluna gerada não pode depender do dia de hoje.
-- Resultado esperado: erro 3763
CREATE TABLE pessoa (nascimento DATE, idade INT GENERATED ALWAYS AS (YEAR(CURDATE()) - YEAR(nascimento)));

-- Um CHECK também não.
-- Resultado esperado: erro 3814
CREATE TABLE reserva (dia DATE, CONSTRAINT ck_reserva_dia CHECK (dia >= CURDATE()));

-- 11. SET NULL não combina com NOT NULL.
CREATE TABLE mae (id INT PRIMARY KEY);
-- Resultado esperado: erro 1830
CREATE TABLE filha (mae_id INT NOT NULL, FOREIGN KEY (mae_id) REFERENCES mae (id) ON DELETE SET NULL);

-- 12. O nome dado à chave primária é ignorado: ela se chama PRIMARY.
CREATE TABLE nomeada (id INT, CONSTRAINT pk_nomeada PRIMARY KEY (id));
INSERT INTO nomeada VALUES (1);
-- Resultado esperado: erro 1062
INSERT INTO nomeada VALUES (1);

-- 13. TIMESTAMP acaba em janeiro de 2038.
CREATE TABLE tempo (com_timestamp TIMESTAMP NULL, com_datetime DATETIME);
-- Resultado esperado: erro 1292
INSERT INTO tempo (com_timestamp) VALUES ('2040-01-01 00:00:00');
INSERT INTO tempo (com_datetime) VALUES ('2040-01-01 00:00:00');

-- 14. Sem o modo estrito, o MySQL corta e ajusta em silêncio.
SET SESSION sql_mode = '';
INSERT INTO ficha (idade, preco, apelido, nascimento) VALUES (300, 1000.00, 'Guilherme', '2026-02-30');

-- Resultado esperado:
-- +-------+--------+---------+------------+
-- | idade | preco  | apelido | nascimento |
-- +-------+--------+---------+------------+
-- |   255 | 999.99 | Guilh   | 0000-00-00 |
-- +-------+--------+---------+------------+
SELECT idade, preco, apelido, nascimento FROM ficha ORDER BY id DESC LIMIT 1;

SET SESSION sql_mode = DEFAULT;
