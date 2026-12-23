# Exercício 01 — Lendo consultas (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | `WHERE`, precedência, `NULL`, `LIKE`, `ORDER BY` |

## Objetivo

Ler uma consulta e saber o que ela devolve antes de rodar.

## Requisitos

Abra o [escola.sql](escola.sql) e leia os dados. Para cada consulta, escreva **quais linhas** vêm e em que ordem. Depois rode e compare.

```sql
-- A
SELECT nome FROM disciplina WHERE carga_horaria > 80;

-- B
SELECT nome FROM aluno WHERE nome LIKE '%a' ORDER BY nome;

-- C
SELECT nome FROM aluno WHERE turma_id = 1 OR turma_id = 2 AND email IS NULL ORDER BY nome;

-- D
SELECT nome, data_nascimento FROM aluno ORDER BY data_nascimento DESC LIMIT 3;

-- E
SELECT nome FROM aluno WHERE email <> 'alice@escola.com' AND turma_id = 2;

-- F
SELECT DISTINCT bimestre FROM nota ORDER BY bimestre;
```

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-09/
    ex01-previsoes.md
```

## Critérios de aceitação

- [ ] As seis previsões escritas antes de rodar
- [ ] Para cada erro de previsão, a regra que faltou

## Dica

Na C, coloque os parênteses que o banco está usando. Na E, lembre do que acontece com quem não tem e-mail.
