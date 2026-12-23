-- Módulo 15: índices.
-- Rode o banco.sql antes. Depois, um bloco de cada vez, em ordem.
-- No EXPLAIN, olhe as colunas type, key e rows. O número de rows é uma
-- estimativa e pode variar um pouco de máquina para máquina.

USE loja;

-- 1. Sem índice na coluna: type ALL (lê a tabela inteira), key NULL.
EXPLAIN SELECT * FROM acesso WHERE cliente_id = 42;

-- 2. Cria o índice.
CREATE INDEX idx_acesso_cliente ON acesso (cliente_id);

-- 3. A mesma consulta: type ref, key idx_acesso_cliente, poucas linhas.
EXPLAIN SELECT * FROM acesso WHERE cliente_id = 42;

-- 4. A chave primária é o índice mais rápido: type const.
EXPLAIN SELECT * FROM acesso WHERE id = 30000;

-- 5. Índice composto: primeiro cliente, depois a data.
CREATE INDEX idx_acesso_cliente_data ON acesso (cliente_id, data_hora);

--    Usa as duas colunas: type range.
EXPLAIN SELECT * FROM acesso
WHERE cliente_id = 42 AND data_hora >= '2026-06-01' AND data_hora < '2026-07-01';

--    Só a segunda coluna: o índice composto não serve. type ALL.
EXPLAIN SELECT * FROM acesso WHERE data_hora >= '2026-06-01' AND data_hora < '2026-06-02';

-- 6. Função na coluna esconde o índice.
CREATE INDEX idx_acesso_data ON acesso (data_hora);

--    type ALL, apesar do índice.
EXPLAIN SELECT * FROM acesso WHERE DATE(data_hora) = '2026-06-01';

--    A mesma pergunta com a coluna pura: type range.
EXPLAIN SELECT * FROM acesso WHERE data_hora >= '2026-06-01' AND data_hora < '2026-06-02';

-- 7. LIKE: com o começo fixo, usa o índice; começando por %, não.
CREATE INDEX idx_acesso_pagina ON acesso (pagina);
EXPLAIN SELECT * FROM acesso WHERE pagina LIKE '/produto/19%';
EXPLAIN SELECT * FROM acesso WHERE pagina LIKE '%19';

-- 8. Os índices da tabela.
SHOW INDEX FROM acesso;

-- 9. Índice que não paga o que custa sai.
DROP INDEX idx_acesso_cliente ON acesso;

-- 10. Índices que nasceram sozinhos: PK, UNIQUE e chave estrangeira.
SHOW INDEX FROM produto;
