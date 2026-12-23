-- Gabarito do exercício 02 do módulo 16.
-- Rode antes o banco.sql do exemplo do módulo, como root.

USE loja;

DROP USER IF EXISTS 'joao_estoque'@'localhost', 'painel'@'localhost';
DROP ROLE IF EXISTS 'estoquista';

CREATE ROLE 'estoquista';
GRANT SELECT ON loja.produto TO 'estoquista';
GRANT SELECT ON loja.categoria TO 'estoquista';
GRANT UPDATE (estoque) ON loja.produto TO 'estoquista';

CREATE USER 'joao_estoque'@'localhost' IDENTIFIED BY 'Estudo#Estoque1';
GRANT 'estoquista' TO 'joao_estoque'@'localhost';
SET DEFAULT ROLE 'estoquista' TO 'joao_estoque'@'localhost';

CREATE VIEW vendas_por_dia AS
SELECT DATE(p.data_pedido) AS dia, SUM(i.quantidade * i.preco_unitario) AS total
FROM pedido AS p
JOIN item_pedido AS i ON i.pedido_id = p.id
WHERE p.status <> 'CANCELADO'
GROUP BY dia;

CREATE USER 'painel'@'localhost' IDENTIFIED BY 'Estudo#Painel1';
GRANT SELECT ON loja.vendas_por_dia TO 'painel'@'localhost';

-- O painel não precisa de permissão nas tabelas: a view consulta com os
-- direitos de quem a criou.
