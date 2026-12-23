-- Módulo 22: JSON dentro do relacional. Rode o banco.sql antes.

USE hibrido;

-- 1. JOIN, chave estrangeira e JSON na mesma consulta.
-- Resultado esperado:
-- +----------+--------------+---------+
-- | nome     | categoria    | memoria |
-- +----------+--------------+---------+
-- | Camiseta | Vestuário    | NULL    |
-- | Calça    | Vestuário    | NULL    |
-- | Notebook | Informática  | 16      |
-- | Tablet   | Informática  | 8       |
-- +----------+--------------+---------+
SELECT p.nome, c.nome AS categoria, p.atributos->>'$.memoria_gb' AS memoria
FROM produto AS p
JOIN categoria AS c ON c.id = p.categoria_id
ORDER BY p.id;

-- 2. Procurar dentro de uma lista.
-- Resultado esperado:
-- +----------+
-- | nome     |
-- +----------+
-- | Camiseta |
-- +----------+
SELECT nome FROM produto WHERE JSON_CONTAINS(atributos->'$.cores', '"azul"');

-- 3. Alterar um campo sem reescrever o documento.
UPDATE produto SET atributos = JSON_SET(atributos, '$.memoria_gb', 32) WHERE nome = 'Notebook';

-- Resultado esperado:
-- +---------+
-- | memoria |
-- +---------+
-- | 32      |
-- +---------+
SELECT atributos->>'$.memoria_gb' AS memoria FROM produto WHERE nome = 'Notebook';

-- 4. Um campo muito consultado vira coluna calculada, com índice.
ALTER TABLE produto
    ADD COLUMN memoria_gb INT AS (atributos->>'$.memoria_gb'),
    ADD INDEX idx_produto_memoria (memoria_gb);

-- Resultado esperado:
-- +----------+------------+
-- | nome     | memoria_gb |
-- +----------+------------+
-- | Notebook |         32 |
-- +----------+------------+
SELECT nome, memoria_gb FROM produto WHERE memoria_gb >= 16;

-- 5. As regras continuam valendo no que é coluna.
-- Resultado esperado: erro 1452
INSERT INTO produto (categoria_id, nome, preco, atributos) VALUES (9, 'Fantasma', 1.00, '{}');

-- Resultado esperado: erro 1366
UPDATE produto SET atributos = JSON_SET(atributos, '$.memoria_gb', 'muita') WHERE nome = 'Tablet';
