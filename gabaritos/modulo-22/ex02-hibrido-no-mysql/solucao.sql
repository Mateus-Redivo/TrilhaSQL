-- Gabarito do exercício 02 do módulo 22.
-- Rode antes o banco.sql do exemplo do módulo.

SET NAMES utf8mb4;
USE hibrido;

INSERT INTO categoria (nome) VALUES ('Livros');
INSERT INTO produto (categoria_id, nome, preco, atributos)
VALUES (LAST_INSERT_ID(), 'Romance', 45.00, '{"autor": "M. Ribeiro", "paginas": 320}');

UPDATE produto SET atributos = JSON_SET(atributos, '$.ano', 2024) WHERE nome = 'Romance';

ALTER TABLE produto
    ADD COLUMN tamanho VARCHAR(5) AS (atributos->>'$.tamanho'),
    ADD INDEX idx_produto_tamanho (tamanho);

-- Resultado esperado:
-- +----------+
-- | nome     |
-- +----------+
-- | Camiseta |
-- +----------+
SELECT nome FROM produto WHERE tamanho = 'M';

ALTER TABLE produto ADD CONSTRAINT ck_produto_memoria
    CHECK (CAST(atributos->>'$.memoria_gb' AS SIGNED) >= 1);

-- Resultado esperado: erro 3819
UPDATE produto SET atributos = JSON_SET(atributos, '$.memoria_gb', 0) WHERE nome = 'Tablet';
