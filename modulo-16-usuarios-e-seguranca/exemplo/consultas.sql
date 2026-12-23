-- Módulo 16: usuários, permissões e SQL injection.
-- Rode o banco.sql antes, como root. Depois, um bloco de cada vez, em ordem.
-- As senhas daqui são só para estudo, na sua máquina.

USE loja;

DROP USER IF EXISTS 'ana_vendas'@'localhost', 'bi'@'localhost';
DROP ROLE IF EXISTS 'leitor_loja';

-- 1. Um usuário novo não pode nada.
CREATE USER 'ana_vendas'@'localhost' IDENTIFIED BY 'Estudo#Vendas1';

-- Resultado esperado:
-- +------------------------------------------------+
-- | Grants for ana_vendas@localhost                |
-- +------------------------------------------------+
-- | GRANT USAGE ON *.* TO `ana_vendas`@`localhost` |
-- +------------------------------------------------+
SHOW GRANTS FOR 'ana_vendas'@'localhost';

-- 2. Só o que a função dela precisa: ver o catálogo e registrar pedidos.
GRANT SELECT ON loja.produto TO 'ana_vendas'@'localhost';
GRANT SELECT ON loja.cliente TO 'ana_vendas'@'localhost';
GRANT SELECT, INSERT, UPDATE ON loja.pedido TO 'ana_vendas'@'localhost';
GRANT SELECT, INSERT ON loja.item_pedido TO 'ana_vendas'@'localhost';

-- Resultado esperado:
-- +-----------------------------------------------------------------------------+
-- | Grants for ana_vendas@localhost                                             |
-- +-----------------------------------------------------------------------------+
-- | GRANT USAGE ON *.* TO `ana_vendas`@`localhost`                              |
-- | GRANT SELECT ON `loja`.`cliente` TO `ana_vendas`@`localhost`                |
-- | GRANT SELECT, INSERT ON `loja`.`item_pedido` TO `ana_vendas`@`localhost`    |
-- | GRANT SELECT, INSERT, UPDATE ON `loja`.`pedido` TO `ana_vendas`@`localhost` |
-- | GRANT SELECT ON `loja`.`produto` TO `ana_vendas`@`localhost`                |
-- +-----------------------------------------------------------------------------+
SHOW GRANTS FOR 'ana_vendas'@'localhost';

-- 3. Tirar uma permissão.
REVOKE UPDATE ON loja.pedido FROM 'ana_vendas'@'localhost';

-- 4. Papel (role): um conjunto de permissões com nome.
CREATE ROLE 'leitor_loja';
GRANT SELECT ON loja.* TO 'leitor_loja';
CREATE USER 'bi'@'localhost' IDENTIFIED BY 'Estudo#Relatorio1';
GRANT 'leitor_loja' TO 'bi'@'localhost';
SET DEFAULT ROLE 'leitor_loja' TO 'bi'@'localhost';

-- Resultado esperado:
-- +---------------------------------------------+
-- | Grants for bi@localhost                     |
-- +---------------------------------------------+
-- | GRANT USAGE ON *.* TO `bi`@`localhost`      |
-- | GRANT `leitor_loja`@`%` TO `bi`@`localhost` |
-- +---------------------------------------------+
SHOW GRANTS FOR 'bi'@'localhost';

-- ---------------------------------------------------------------------------
-- 5. SQL injection: quando o texto digitado vira parte do comando.
-- ---------------------------------------------------------------------------

-- O programa monta a consulta colando o que a pessoa digitou no campo.
-- Digitado: ana.souza@email.com
SET @digitado = 'ana.souza@email.com';
SET @sql = CONCAT('SELECT id, nome, email FROM cliente WHERE email = ''', @digitado, '''');
PREPARE consulta FROM @sql;
-- Resultado esperado:
-- +----+-----------+---------------------+
-- | id | nome      | email               |
-- +----+-----------+---------------------+
-- |  1 | Ana Souza | ana.souza@email.com |
-- +----+-----------+---------------------+
EXECUTE consulta;
DEALLOCATE PREPARE consulta;

-- Digitado: x' OR '1'='1
SET @digitado = 'x'' OR ''1''=''1';
SET @sql = CONCAT('SELECT id, nome, email FROM cliente WHERE email = ''', @digitado, '''');

-- Resultado esperado:
-- +------------------------------------------------------------------+
-- | comando_montado                                                  |
-- +------------------------------------------------------------------+
-- | SELECT id, nome, email FROM cliente WHERE email = 'x' OR '1'='1' |
-- +------------------------------------------------------------------+
SELECT @sql AS comando_montado;

PREPARE consulta FROM @sql;
-- Vieram todos os clientes.
-- Resultado esperado:
-- +----+----------------+--------------------------+
-- | id | nome           | email                    |
-- +----+----------------+--------------------------+
-- |  1 | Ana Souza      | ana.souza@email.com      |
-- |  2 | Bruno Lima     | bruno.lima@email.com     |
-- |  3 | Carla Mendes   | carla.mendes@email.com   |
-- |  4 | Diego Rocha    | diego.rocha@email.com    |
-- |  5 | Elisa Martins  | elisa.martins@email.com  |
-- |  6 | Felipe Araújo  | felipe.araujo@email.com  |
-- |  7 | Gabriela Nunes | gabriela.nunes@email.com |
-- |  8 | Henrique Dias  | henrique.dias@email.com  |
-- +----+----------------+--------------------------+
EXECUTE consulta;
DEALLOCATE PREPARE consulta;

-- 6. A correção: o comando é preparado com um ? e o valor vai separado.
PREPARE consulta FROM 'SELECT id, nome, email FROM cliente WHERE email = ?';
-- Resultado esperado: vazio
EXECUTE consulta USING @digitado;
DEALLOCATE PREPARE consulta;

-- 7. Limpeza.
DROP USER 'ana_vendas'@'localhost', 'bi'@'localhost';
DROP ROLE 'leitor_loja';
