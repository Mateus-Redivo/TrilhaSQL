# Exercício 02 — Blindando a escola (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 50 min | `ALTER TABLE ... ADD CONSTRAINT`, `MODIFY`, `CHECK`, chave estrangeira |

## Objetivo

A escola do módulo 06 aceita qualquer coisa. Acrescente as regras sem apagar os dados que já existem.

## Requisitos

Rode o [escola.sql](escola.sql) e escreva um script com os `ALTER TABLE` para estas regras:

- Todas as colunas são obrigatórias, menos o e-mail do aluno.
- Não se repetem: o par nome e ano letivo da turma, a matrícula, o código funcional e o código da disciplina.
- O turno é `MANHA`, `TARDE` ou `NOITE`.
- O bimestre vai de 1 a 4, e a nota, de 0 a 10.
- A carga horária é maior que zero.
- Aluno aponta para uma turma, disciplina para um professor, telefone para um aluno, nota para um aluno e uma disciplina.
- Apagar um aluno apaga os telefones e as notas dele. Nenhuma outra exclusão se propaga.

Depois, escreva um comando que **deve falhar** para cada uma destas cinco regras: turma repetida, turno inválido, nota 11, aluno em turma inexistente e exclusão de uma turma com alunos.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-07/
    ex02-escola-restricoes.sql
```

## Resultado esperado

Os cinco comandos falham, com os códigos 1062, 3819, 3819, 1452 e 1451. E, depois de apagar a aluna de matrícula `2026001`:

```sql
SELECT COUNT(*) AS notas FROM nota;
```

```text
+-------+
| notas |
+-------+
|     1 |
+-------+
```

## Critérios de aceitação

- [ ] Nenhuma tabela apagada ou recriada
- [ ] Todas as restrições `UNIQUE`, `CHECK` e `FOREIGN KEY` têm nome
- [ ] Os cinco comandos falham com os códigos esperados
- [ ] A exclusão da aluna leva o telefone e a nota dela

## Dica

O `MODIFY` pede a definição completa da coluna: tipo e `NOT NULL`. E, se um `ALTER` for recusado, leia o erro: às vezes é o dado que está errado, e não o comando.
