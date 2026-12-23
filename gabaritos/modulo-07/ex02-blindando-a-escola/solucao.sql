-- Gabarito do exercício 02 do módulo 07.
-- Rode antes o escola.sql da pasta de exercícios do módulo.

USE escola;

ALTER TABLE turma
    MODIFY COLUMN nome VARCHAR(10) NOT NULL,
    MODIFY COLUMN ano_letivo INT NOT NULL,
    MODIFY COLUMN turno VARCHAR(10) NOT NULL,
    ADD CONSTRAINT uq_turma_nome_ano UNIQUE (nome, ano_letivo),
    ADD CONSTRAINT ck_turma_turno CHECK (turno IN ('MANHA', 'TARDE', 'NOITE'));

ALTER TABLE aluno
    MODIFY COLUMN matricula CHAR(7) NOT NULL,
    MODIFY COLUMN nome VARCHAR(100) NOT NULL,
    MODIFY COLUMN data_nascimento DATE NOT NULL,
    MODIFY COLUMN turma_id INT NOT NULL,
    ADD CONSTRAINT uq_aluno_matricula UNIQUE (matricula),
    ADD CONSTRAINT fk_aluno_turma FOREIGN KEY (turma_id) REFERENCES turma (id);

-- telefone_aluno: as duas colunas estão na chave primária, então já são NOT NULL.
ALTER TABLE telefone_aluno
    ADD CONSTRAINT fk_telefone_aluno
        FOREIGN KEY (aluno_id) REFERENCES aluno (id) ON DELETE CASCADE;

ALTER TABLE professor
    MODIFY COLUMN codigo_funcional CHAR(4) NOT NULL,
    MODIFY COLUMN nome VARCHAR(100) NOT NULL,
    MODIFY COLUMN email VARCHAR(100) NOT NULL,
    ADD CONSTRAINT uq_professor_codigo UNIQUE (codigo_funcional);

ALTER TABLE disciplina
    MODIFY COLUMN codigo CHAR(3) NOT NULL,
    MODIFY COLUMN nome VARCHAR(50) NOT NULL,
    MODIFY COLUMN carga_horaria INT NOT NULL,
    MODIFY COLUMN professor_id INT NOT NULL,
    ADD CONSTRAINT uq_disciplina_codigo UNIQUE (codigo),
    ADD CONSTRAINT ck_disciplina_carga CHECK (carga_horaria > 0),
    ADD CONSTRAINT fk_disciplina_professor
        FOREIGN KEY (professor_id) REFERENCES professor (id);

ALTER TABLE nota
    MODIFY COLUMN valor DECIMAL(3, 1) NOT NULL,
    ADD CONSTRAINT ck_nota_bimestre CHECK (bimestre BETWEEN 1 AND 4),
    ADD CONSTRAINT ck_nota_valor CHECK (valor BETWEEN 0 AND 10),
    ADD CONSTRAINT fk_nota_aluno
        FOREIGN KEY (aluno_id) REFERENCES aluno (id) ON DELETE CASCADE,
    ADD CONSTRAINT fk_nota_disciplina
        FOREIGN KEY (disciplina_id) REFERENCES disciplina (id);

-- Os cinco comandos que devem falhar.
-- Resultado esperado: erro 1062
INSERT INTO turma (nome, ano_letivo, turno) VALUES ('2A', 2026, 'NOITE');

-- Resultado esperado: erro 3819
INSERT INTO turma (nome, ano_letivo, turno) VALUES ('3A', 2026, 'MADRUGADA');

-- Resultado esperado: erro 3819
INSERT INTO nota VALUES (3, 1, 1, 11.0);

-- Resultado esperado: erro 1452
INSERT INTO aluno (matricula, nome, data_nascimento, turma_id) VALUES ('2026009', 'Davi Reis', '2009-01-01', 99);

-- Resultado esperado: erro 1451
DELETE FROM turma WHERE id = 1;

-- A exclusão da aluna leva o telefone e a nota.
-- Resultado esperado: 1 linha afetada
DELETE FROM aluno WHERE matricula = '2026001';

-- Resultado esperado:
-- +-------+
-- | notas |
-- +-------+
-- |     1 |
-- +-------+
SELECT COUNT(*) AS notas FROM nota;
