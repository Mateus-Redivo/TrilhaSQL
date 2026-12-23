-- Módulo 17: o preço de cada jeito. Rode o banco.sql antes.

USE catalogo;

-- 1. Colunas para tudo: a maioria fica vazia.
-- Resultado esperado:
-- +----------+---------+------------+---------+
-- | nome     | tamanho | memoria_gb | paginas |
-- +----------+---------+------------+---------+
-- | Camiseta | M       |       NULL |    NULL |
-- | Notebook | NULL    |         16 |    NULL |
-- | Romance  | NULL    |       NULL |     320 |
-- +----------+---------+------------+---------+
SELECT nome, tamanho, memoria_gb, paginas FROM produto_colunas;

-- 2. Um atributo novo exige mudar a estrutura da tabela.
ALTER TABLE produto_colunas ADD COLUMN voltagem VARCHAR(10);

-- 3. EAV: atributo novo é só uma linha.
INSERT INTO atributo VALUES (2, 'voltagem', 'bivolt');

-- 4. Mas remontar um produto é trabalhoso...
-- Resultado esperado:
-- +----------+------------+-------------+
-- | nome     | memoria_gb | processador |
-- +----------+------------+-------------+
-- | Notebook | 16         | Ryzen 5     |
-- +----------+------------+-------------+
SELECT p.nome, m.valor AS memoria_gb, c.valor AS processador
FROM produto AS p
JOIN atributo AS m ON m.produto_id = p.id AND m.nome = 'memoria_gb'
JOIN atributo AS c ON c.produto_id = p.id AND c.nome = 'processador';

-- 5. ...e o banco não confere nada: texto onde deveria haver número.
-- Resultado esperado: 1 linha afetada
INSERT INTO atributo VALUES (1, 'memoria_gb', 'muita');

-- 6. JSON: cada linha com os seus campos.
-- Resultado esperado:
-- +----------+-------------+---------+
-- | nome     | processador | paginas |
-- +----------+-------------+---------+
-- | Camiseta | NULL        | NULL    |
-- | Notebook | Ryzen 5     | NULL    |
-- | Romance  | NULL        | 320     |
-- +----------+-------------+---------+
SELECT nome, atributos->>'$.processador' AS processador, atributos->>'$.paginas' AS paginas
FROM produto_json;

-- 7. Filtrar por um campo de dentro do JSON.
-- Resultado esperado:
-- +----------+
-- | nome     |
-- +----------+
-- | Camiseta |
-- +----------+
SELECT nome FROM produto_json WHERE atributos->>'$.cor' = 'azul';

-- 8. Também aqui nada impede um erro de digitação no nome do campo.
-- Resultado esperado: 1 linha afetada
INSERT INTO produto_json VALUES (4, 'Boné', 35.00, '{"crr": "preto"}');

-- Resultado esperado: vazio
SELECT nome FROM produto_json WHERE atributos->>'$.cor' = 'preto';
