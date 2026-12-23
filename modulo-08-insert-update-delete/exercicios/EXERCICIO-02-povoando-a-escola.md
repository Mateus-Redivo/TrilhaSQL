# Exercício 02 — Povoando a escola (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 45 min | `INSERT` de várias linhas, ordem das chaves estrangeiras, `LAST_INSERT_ID()` |

## Objetivo

Preencher um banco cheio de regras, descobrindo a ordem em que as tabelas precisam ser carregadas.

## Requisitos

Rode o [escola_vazia.sql](escola_vazia.sql) e escreva um script que cadastre:

- as turmas 2A (manhã) e 2B (tarde), de 2026;
- a professora Márcia Alves (P001, marcia@escola.com) e o professor João Pires (P002, joao@escola.com);
- Matemática (MAT, 160 horas, da Márcia) e Português (POR, 160 horas, do João);
- os alunos Alice Prado (2026001, 2A, nascida em 12/03/2009), Bernardo Luz (2026002, 2A, 30/08/2009) e Clara Neves (2026003, 2B, 05/11/2008), todos com e-mail `primeironome@escola.com`, menos a Clara, que não tem;
- o telefone (44) 99911-0001 da Alice;
- as notas do 1º bimestre: Alice 8,0 em MAT e 9,0 em POR; Bernardo 5,5 em MAT; Clara 7,0 em POR.

Depois, um aluno novo chega: Davi Reis (2026004, 2A, 17/01/2009), com o telefone (44) 99922-0002. Cadastre o telefone usando `LAST_INSERT_ID()`.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-08/
    ex02-dados.sql
```

## Resultado esperado

```sql
SELECT (SELECT COUNT(*) FROM aluno) AS alunos,
       (SELECT COUNT(*) FROM nota) AS notas,
       (SELECT COUNT(*) FROM telefone_aluno) AS telefones;
```

```text
+--------+-------+-----------+
| alunos | notas | telefones |
+--------+-------+-----------+
|      4 |     4 |         2 |
+--------+-------+-----------+
```

## Critérios de aceitação

- [ ] O script roda inteiro, sem erro, sobre a escola vazia
- [ ] Cada tabela é carregada com um único `INSERT`, menos o que envolve o aluno novo
- [ ] As datas estão no formato `'AAAA-MM-DD'`
- [ ] O telefone do Davi usa `LAST_INSERT_ID()`

## Dica

Comece pelas tabelas que não apontam para ninguém.
