-- Gabarito do exercício 03 do módulo 17.
-- Rode antes o banco.sql do exemplo do módulo.

SET NAMES utf8mb4;
USE catalogo;

INSERT INTO produto_json VALUES
    (6, 'Calça', 99.00, '{"tamanho": "42", "cor": "preto"}'),
    (7, 'Tablet', 1500.00, '{"memoria": "8GB"}'),
    (8, 'Jaqueta', 210.00, '{"Cor": "azul"}');

-- Problemas: "tamanho" é letra num produto e número em texto no outro;
-- o tablet usa "memoria" com texto, e o notebook "memoria_gb" com número;
-- a jaqueta escreveu "Cor", que não é "cor".

-- Resultado esperado:
-- +----------+
-- | nome     |
-- +----------+
-- | Jaqueta  |
-- | Notebook |
-- | Romance  |
-- | Tablet   |
-- +----------+
SELECT nome FROM produto_json
WHERE NOT JSON_CONTAINS_PATH(atributos, 'one', '$.cor')
ORDER BY nome;

UPDATE produto_json SET atributos = '{"cor": "azul"}' WHERE id = 8;

ALTER TABLE produto_json ADD CONSTRAINT ck_roupa_tem_cor
    CHECK (nome NOT IN ('Camiseta', 'Calça', 'Jaqueta') OR JSON_CONTAINS_PATH(atributos, 'one', '$.cor'));

-- Resultado esperado: erro 3819
INSERT INTO produto_json VALUES (9, 'Camiseta', 50.00, '{"tamanho": "G"}');
