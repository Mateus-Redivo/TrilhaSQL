-- Gabarito do exercício 03 do módulo 05.
-- Rode antes o boletim_bruto.sql e, para a Parte 2, o boletim_normalizado.sql.

USE boletim;

-- Parte 1. Anomalia de atualização: a mesma professora passa a ter dois nomes.
-- Resultado esperado: 2 linhas afetadas
UPDATE boletim_bruto SET professor = 'Márcia Alves Duarte' WHERE disciplina = 'MAT' AND bimestre = 1;

-- Resultado esperado:
-- +------------+----------------------+
-- | disciplina | professor            |
-- +------------+----------------------+
-- | MAT        | Márcia Alves         |
-- | MAT        | Márcia Alves Duarte  |
-- +------------+----------------------+
SELECT DISTINCT disciplina, professor FROM boletim_bruto WHERE disciplina = 'MAT' ORDER BY professor;

-- Anomalia de inserção: a chave pede aluno e bimestre, que não existem ainda.
-- Resultado esperado: erro 1364
INSERT INTO boletim_bruto (disciplina, nome_disciplina, professor) VALUES ('FIS', 'Física', 'Márcia Alves');

-- Anomalia de exclusão: apagar a nota apaga a disciplina, a aluna e a turma 2B.
-- Resultado esperado: 1 linha afetada
DELETE FROM boletim_bruto WHERE disciplina = 'HIS';

-- Resultado esperado: vazio
SELECT * FROM boletim_bruto WHERE turma = '2B';

-- Parte 2. O nome muda num lugar só.
-- Resultado esperado: 1 linha afetada
UPDATE disciplina SET professor = 'Márcia Alves Duarte' WHERE codigo = 'MAT';

-- A disciplina existe sem nota nenhuma.
-- Resultado esperado: 1 linha afetada
INSERT INTO disciplina VALUES ('FIS', 'Física', 'Márcia Alves');

-- Apagar a nota não apaga mais nada.
-- Resultado esperado: 1 linha afetada
DELETE FROM nota WHERE disciplina = 'HIS';

-- Resultado esperado:
-- +--------+-------------+----------------------+
-- | codigo | nome        | professor            |
-- +--------+-------------+----------------------+
-- | FIS    | Física      | Márcia Alves         |
-- | HIS    | História    | Renata Cruz          |
-- | MAT    | Matemática  | Márcia Alves Duarte  |
-- | POR    | Português   | João Pires           |
-- +--------+-------------+----------------------+
SELECT * FROM disciplina ORDER BY codigo;

-- O que ainda se repete: o professor, escrito em cada disciplina dele. Falta a
-- tabela professor, com um identificador, e a chave estrangeira na disciplina.
