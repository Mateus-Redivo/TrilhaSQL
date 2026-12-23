-- Gabarito do exercício 03 do módulo 16.
-- Rode antes o banco.sql do exemplo do módulo. É para usar só no seu banco.

USE loja;

-- O ataque: fecha o LIKE, une outra consulta e comenta a sobra.
SET @busca = 'zzz'' UNION SELECT nome, email FROM cliente -- ';
SET @sql = CONCAT('SELECT nome, preco FROM produto WHERE nome LIKE ''%', @busca, '%''');
PREPARE busca FROM @sql;
-- Resultado esperado:
-- +----------------+--------------------------+
-- | nome           | preco                    |
-- +----------------+--------------------------+
-- | Ana Souza      | ana.souza@email.com      |
-- | Bruno Lima     | bruno.lima@email.com     |
-- | Carla Mendes   | carla.mendes@email.com   |
-- | Diego Rocha    | diego.rocha@email.com    |
-- | Elisa Martins  | elisa.martins@email.com  |
-- | Felipe Araújo  | felipe.araujo@email.com  |
-- | Gabriela Nunes | gabriela.nunes@email.com |
-- | Henrique Dias  | henrique.dias@email.com  |
-- +----------------+--------------------------+
EXECUTE busca;
DEALLOCATE PREPARE busca;

-- A correção.
PREPARE busca FROM 'SELECT nome, preco FROM produto WHERE nome LIKE CONCAT(''%'', ?, ''%'')';
-- Resultado esperado: vazio
EXECUTE busca USING @busca;

SET @busca = 'Monitor';
-- Resultado esperado:
-- +----------------------+---------+
-- | nome                 | preco   |
-- +----------------------+---------+
-- | Monitor 24 polegadas |  899.00 |
-- | Monitor 27 polegadas | 1499.00 |
-- +----------------------+---------+
EXECUTE busca USING @busca;
DEALLOCATE PREPARE busca;

-- Backup e restauração, no PowerShell:
--   mysqldump -u root -p --default-character-set=utf8mb4 --routines --databases loja --result-file=loja.sql
--   mysql -u root -p --default-character-set=utf8mb4
--   mysql> DROP DATABASE loja;
--   mysql> source loja.sql
