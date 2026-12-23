-- Gabarito do exercício 02 do módulo 15.
-- Rode antes o biblioteca.sql da pasta de exercícios do módulo.

USE biblioteca_grande;

-- a) CPF não se repete: índice único.
CREATE UNIQUE INDEX uq_leitor_cpf ON leitor (cpf);
-- type const, key uq_leitor_cpf
EXPLAIN SELECT * FROM leitor WHERE cpf = '00000001234';

-- b)
CREATE INDEX idx_emprestimo_livro ON emprestimo (livro_codigo);
-- type ref, key idx_emprestimo_livro
EXPLAIN SELECT * FROM emprestimo WHERE livro_codigo = 'LV000123';

-- c) Igualdade primeiro, intervalo depois.
CREATE INDEX idx_emprestimo_leitor_data ON emprestimo (leitor_id, data_retirada);
-- type range, key idx_emprestimo_leitor_data
EXPLAIN SELECT * FROM emprestimo WHERE leitor_id = 77 AND data_retirada >= '2025-01-01';

-- Resultado esperado: erro 1062
INSERT INTO leitor VALUES (2001, '00000001234', 'Repetido', 'Maringá');
