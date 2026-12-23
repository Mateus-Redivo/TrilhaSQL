-- Módulo 10: funções e expressões.
-- Rode o banco.sql antes. Depois, uma consulta de cada vez.

USE loja;

-- ---------------------------------------------------------------------------
-- Texto
-- ---------------------------------------------------------------------------

-- 1. CONCAT junta, UPPER põe em maiúsculas.
-- Resultado esperado:
-- +---------------+--------------+
-- | local         | nome         |
-- +---------------+--------------+
-- | Maringá/PR    | ANA SOUZA    |
-- | Londrina/PR   | BRUNO LIMA   |
-- | São Paulo/SP  | CARLA MENDES |
-- +---------------+--------------+
SELECT CONCAT(cidade, '/', uf) AS local, UPPER(nome) AS nome FROM cliente ORDER BY id LIMIT 3;

-- 2. Se qualquer parte do CONCAT for NULL, o resultado inteiro é NULL.
-- Resultado esperado:
-- +-------------------------------+
-- | contato                       |
-- +-------------------------------+
-- | Ana Souza: (44) 99811-2233    |
-- | NULL                          |
-- | Carla Mendes: (11) 98765-4321 |
-- +-------------------------------+
SELECT CONCAT(nome, ': ', telefone) AS contato FROM cliente ORDER BY id LIMIT 3;

-- 3. CHAR_LENGTH conta letras; LENGTH conta bytes.
-- Resultado esperado:
-- +----------------+--------+-------+
-- | nome           | letras | bytes |
-- +----------------+--------+-------+
-- | Felipe Araújo  |     13 |    14 |
-- +----------------+--------+-------+
SELECT nome, CHAR_LENGTH(nome) AS letras, LENGTH(nome) AS bytes FROM cliente WHERE id = 6;

-- 4. SUBSTRING recorta, LOCATE acha a posição, REPLACE troca.
-- Resultado esperado:
-- +------------------------+--------------+-----------------------+
-- | email                  | usuario      | novo                  |
-- +------------------------+--------------+-----------------------+
-- | ana.souza@email.com    | ana.souza    | ana.souza@loja.com    |
-- | bruno.lima@email.com   | bruno.lima   | bruno.lima@loja.com   |
-- | carla.mendes@email.com | carla.mendes | carla.mendes@loja.com |
-- +------------------------+--------------+-----------------------+
SELECT email,
       SUBSTRING(email, 1, LOCATE('@', email) - 1) AS usuario,
       REPLACE(email, '@email.com', '@loja.com') AS novo
FROM cliente ORDER BY id LIMIT 3;

-- ---------------------------------------------------------------------------
-- Números
-- ---------------------------------------------------------------------------

-- 5. ROUND arredonda, TRUNCATE corta.
-- Resultado esperado:
-- +-------------------+-----------+-------------+---------+
-- | nome              | parcela   | arredondada | cortada |
-- +-------------------+-----------+-------------+---------+
-- | Teclado mecânico  | 83.333333 |       83.33 |   83.33 |
-- | Mouse sem fio     | 29.966667 |       29.97 |   29.96 |
-- +-------------------+-----------+-------------+---------+
SELECT nome, preco / 3 AS parcela, ROUND(preco / 3, 2) AS arredondada, TRUNCATE(preco / 3, 2) AS cortada
FROM produto WHERE id IN (1, 2) ORDER BY id;

-- 6. DIV é a divisão inteira e % é o resto.
-- Resultado esperado:
-- +----------------------+---------+--------+--------+
-- | nome                 | estoque | caixas | soltos |
-- +----------------------+---------+--------+--------+
-- | Teclado mecânico     |      15 |      1 |      3 |
-- | Mouse sem fio        |      40 |      3 |      4 |
-- | Monitor 24 polegadas |       8 |      0 |      8 |
-- +----------------------+---------+--------+--------+
SELECT nome, estoque, estoque DIV 12 AS caixas, estoque % 12 AS soltos FROM produto ORDER BY id LIMIT 3;

-- ---------------------------------------------------------------------------
-- Datas
-- ---------------------------------------------------------------------------

-- 7. Pedaços de uma data e data formatada.
-- Resultado esperado:
-- +----+------+------+------------------+
-- | id | ano  | mes  | quando           |
-- +----+------+------+------------------+
-- |  1 | 2026 |    3 | 05/03/2026 10:15 |
-- |  2 | 2026 |    3 | 05/03/2026 14:40 |
-- |  3 | 2026 |    3 | 12/03/2026 09:05 |
-- +----+------+------+------------------+
SELECT id, YEAR(data_pedido) AS ano, MONTH(data_pedido) AS mes,
       DATE_FORMAT(data_pedido, '%d/%m/%Y %H:%i') AS quando
FROM pedido ORDER BY id LIMIT 3;

-- 8. Contas com datas. A data de referência fica fixa para o resultado não
--    mudar; no dia a dia, use CURDATE().
-- Resultado esperado:
-- +--------------+---------------+------+-------------+
-- | nome         | data_cadastro | dias | aniversario |
-- +--------------+---------------+------+-------------+
-- | Ana Souza    | 2026-01-10    |  233 | 2027-01-10  |
-- | Bruno Lima   | 2026-01-22    |  221 | 2027-01-22  |
-- | Carla Mendes | 2026-02-05    |  207 | 2027-02-05  |
-- +--------------+---------------+------+-------------+
SELECT nome, data_cadastro,
       DATEDIFF('2026-08-31', data_cadastro) AS dias,
       DATE_ADD(data_cadastro, INTERVAL 1 YEAR) AS aniversario
FROM cliente ORDER BY id LIMIT 3;

-- ---------------------------------------------------------------------------
-- Condições
-- ---------------------------------------------------------------------------

-- 9. COALESCE: o primeiro valor que não for NULL.
-- Resultado esperado:
-- +--------------+-----------------+
-- | nome         | telefone        |
-- +--------------+-----------------+
-- | Ana Souza    | (44) 99811-2233 |
-- | Bruno Lima   | sem telefone    |
-- | Carla Mendes | (11) 98765-4321 |
-- | Diego Rocha  | sem telefone    |
-- +--------------+-----------------+
SELECT nome, COALESCE(telefone, 'sem telefone') AS telefone FROM cliente ORDER BY id LIMIT 4;

-- 10. CASE: a primeira condição verdadeira vence.
-- Resultado esperado:
-- +------------------------+---------+----------+
-- | nome                   | estoque | situacao |
-- +------------------------+---------+----------+
-- | Pendrive 64 GB         |       0 | esgotado |
-- | Webcam Full HD         |       0 | esgotado |
-- | Monitor 27 polegadas   |       3 | baixo    |
-- | HD externo 2 TB        |       6 | baixo    |
-- | Monitor 24 polegadas   |       8 | baixo    |
-- | Headset gamer          |      12 | ok       |
-- | Teclado mecânico       |      15 | ok       |
-- | SSD 1 TB               |      20 | ok       |
-- | Caixa de som bluetooth |      25 | ok       |
-- | Mouse sem fio          |      40 | ok       |
-- | Mousepad grande        |      60 | ok       |
-- +------------------------+---------+----------+
SELECT nome, estoque,
       CASE
           WHEN estoque = 0 THEN 'esgotado'
           WHEN estoque < 10 THEN 'baixo'
           ELSE 'ok'
       END AS situacao
FROM produto ORDER BY estoque, nome;

-- 11. Funções também vão no WHERE e no ORDER BY.
-- Resultado esperado:
-- +----+---------------------+
-- | id | data_pedido         |
-- +----+---------------------+
-- |  8 | 2026-05-03 19:10:00 |
-- |  9 | 2026-05-20 13:25:00 |
-- +----+---------------------+
SELECT id, data_pedido FROM pedido WHERE MONTH(data_pedido) = 5 ORDER BY id;
