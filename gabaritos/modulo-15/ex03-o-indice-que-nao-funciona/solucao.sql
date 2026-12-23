-- Gabarito do exercício 03 do módulo 15.
-- Rode antes o biblioteca.sql da pasta de exercícios do módulo.

USE biblioteca_grande;

CREATE INDEX idx_emprestimo_data ON emprestimo (data_retirada);
CREATE INDEX idx_leitor_nome ON leitor (nome);

-- A. YEAR() na coluna esconde o índice. Antes: type ALL.
EXPLAIN SELECT * FROM emprestimo WHERE YEAR(data_retirada) = 2026 AND MONTH(data_retirada) = 3;
-- Depois: type range.
EXPLAIN SELECT * FROM emprestimo WHERE data_retirada >= '2026-03-01' AND data_retirada < '2026-04-01';

-- B. % no começo: type ALL. Com o começo fixo: type range.
EXPLAIN SELECT * FROM leitor WHERE nome LIKE '%150';
EXPLAIN SELECT * FROM leitor WHERE nome LIKE 'Leitor 150%';

-- C. Conta feita na coluna: type ALL. Levada para o outro lado: type range.
EXPLAIN SELECT * FROM emprestimo WHERE data_retirada + INTERVAL 7 DAY > '2026-06-15';
EXPLAIN SELECT * FROM emprestimo WHERE data_retirada > '2026-06-08';

-- D. As duas versões de A contam a mesma coisa.
-- Resultado esperado:
-- +-------+
-- | marco |
-- +-------+
-- |   682 |
-- +-------+
SELECT COUNT(*) AS marco FROM emprestimo WHERE data_retirada >= '2026-03-01' AND data_retirada < '2026-04-01';

-- O caso B não tem reescrita equivalente: "termina em 150" não tem começo
-- conhecido, e o índice está ordenado pelo começo do nome. A versão com
-- 'Leitor 150%' do exemplo usa o índice, mas responde OUTRA pergunta.
