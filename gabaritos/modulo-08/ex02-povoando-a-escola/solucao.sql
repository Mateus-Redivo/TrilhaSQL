-- Gabarito do exercício 02 do módulo 08.
-- Rode antes o escola_vazia.sql da pasta de exercícios do módulo.

SET NAMES utf8mb4;
USE escola;

INSERT INTO turma (nome, ano_letivo, turno) VALUES
    ('2A', 2026, 'MANHA'),
    ('2B', 2026, 'TARDE');

INSERT INTO professor (codigo_funcional, nome, email) VALUES
    ('P001', 'Márcia Alves', 'marcia@escola.com'),
    ('P002', 'João Pires', 'joao@escola.com');

INSERT INTO disciplina (codigo, nome, carga_horaria, professor_id) VALUES
    ('MAT', 'Matemática', 160, 1),
    ('POR', 'Português', 160, 2);

INSERT INTO aluno (matricula, nome, email, data_nascimento, turma_id) VALUES
    ('2026001', 'Alice Prado', 'alice@escola.com', '2009-03-12', 1),
    ('2026002', 'Bernardo Luz', 'bernardo@escola.com', '2009-08-30', 1),
    ('2026003', 'Clara Neves', NULL, '2008-11-05', 2);

INSERT INTO telefone_aluno (aluno_id, telefone) VALUES (1, '(44) 99911-0001');

INSERT INTO nota (aluno_id, disciplina_id, bimestre, valor) VALUES
    (1, 1, 1, 8.0),
    (1, 2, 1, 9.0),
    (2, 1, 1, 5.5),
    (3, 2, 1, 7.0);

INSERT INTO aluno (matricula, nome, email, data_nascimento, turma_id) VALUES
    ('2026004', 'Davi Reis', 'davi@escola.com', '2009-01-17', 1);

INSERT INTO telefone_aluno (aluno_id, telefone) VALUES (LAST_INSERT_ID(), '(44) 99922-0002');

-- Resultado esperado:
-- +--------+-------+-----------+
-- | alunos | notas | telefones |
-- +--------+-------+-----------+
-- |      4 |     4 |         2 |
-- +--------+-------+-----------+
SELECT (SELECT COUNT(*) FROM aluno) AS alunos,
       (SELECT COUNT(*) FROM nota) AS notas,
       (SELECT COUNT(*) FROM telefone_aluno) AS telefones;
