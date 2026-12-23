-- Gabarito do exercício 02 do módulo 17.
-- Rode antes o banco.sql do exemplo do módulo.

SET NAMES utf8mb4;
USE catalogo;

-- Colunas: um ALTER e um INSERT.
ALTER TABLE produto_colunas ADD COLUMN sem_fio BOOLEAN;
INSERT INTO produto_colunas (id, nome, preco, cor, sem_fio) VALUES (5, 'Fone de ouvido', 149.90, 'preto', TRUE);
-- Resultado esperado:
-- +----------------+
-- | nome           |
-- +----------------+
-- | Camiseta       |
-- | Fone de ouvido |
-- +----------------+
SELECT nome FROM produto_colunas WHERE cor IN ('azul', 'preto') ORDER BY nome;

-- EAV: três linhas, em duas tabelas.
INSERT INTO produto VALUES (5, 'Fone de ouvido', 149.90);
INSERT INTO atributo VALUES (5, 'cor', 'preto'), (5, 'sem_fio', 'sim');
-- Resultado esperado:
-- +----------------+
-- | nome           |
-- +----------------+
-- | Camiseta       |
-- | Fone de ouvido |
-- +----------------+
SELECT p.nome FROM produto AS p
JOIN atributo AS a ON a.produto_id = p.id
WHERE a.nome = 'cor' AND a.valor IN ('azul', 'preto') ORDER BY p.nome;

-- JSON: um INSERT.
INSERT INTO produto_json VALUES (5, 'Fone de ouvido', 149.90, '{"cor": "preto", "sem_fio": true}');
-- Resultado esperado:
-- +----------------+
-- | nome           |
-- +----------------+
-- | Camiseta       |
-- | Fone de ouvido |
-- +----------------+
SELECT nome FROM produto_json WHERE atributos->>'$.cor' IN ('azul', 'preto') ORDER BY nome;
