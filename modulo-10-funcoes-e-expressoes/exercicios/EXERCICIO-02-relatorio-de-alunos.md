# Exercício 02 — Relatório de alunos (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 45 min | `CONCAT`, `UPPER`, `DATE_FORMAT`, `TIMESTAMPDIFF`, `COALESCE` |

## Objetivo

Montar, numa consulta só, a lista que a secretaria imprimiria.

## Requisitos

Rode o [escola.sql](escola.sql) e escreva uma consulta que mostre, para cada aluno, em ordem de nome:

- `aluno`: o nome em maiúsculas;
- `identificacao`: a matrícula, um traço e o primeiro nome (ex.: `2026001-Alice`);
- `nascimento`: a data no formato `dd/mm/aaaa`;
- `idade`: a idade completa em **31/08/2026**;
- `contato`: o e-mail ou o texto `sem e-mail`.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-10/
    ex02-relatorio.sql
```

## Resultado esperado

```text
+-------------------+------------------+------------+-------+---------------------+
| aluno             | identificacao    | nascimento | idade | contato             |
+-------------------+------------------+------------+-------+---------------------+
| ALICE PRADO       | 2026001-Alice    | 12/03/2009 |    17 | alice@escola.com    |
| BERNARDO LUZ      | 2026002-Bernardo | 30/08/2009 |    17 | bernardo@escola.com |
| CLARA NEVES       | 2026003-Clara    | 05/11/2008 |    17 | sem e-mail          |
| DAVI REIS         | 2026004-Davi     | 17/01/2009 |    17 | davi@escola.com     |
| ÉLIDA SANTOS      | 2026005-Élida    | 21/06/2009 |    17 | elida@escola.com    |
| FÁBIO MOREIRA     | 2026006-Fábio    | 02/12/2008 |    17 | sem e-mail          |
| GIOVANA LIMA      | 2026007-Giovana  | 14/02/2010 |    16 | giovana@escola.com  |
| HEITOR DIAS       | 2026008-Heitor   | 09/07/2010 |    16 | heitor@escola.com   |
| ISABELA ROCHA     | 2026009-Isabela  | 28/10/2009 |    16 | isabela@escola.com  |
| JOÃO PEDRO ALVES  | 2026010-João     | 03/05/2010 |    16 | sem e-mail          |
+-------------------+------------------+------------+-------+---------------------+
```

## Critérios de aceitação

- [ ] As cinco colunas com esses nomes
- [ ] Os dez alunos, sem nenhum `NULL` no resultado
- [ ] O primeiro nome é calculado, e não digitado

## Dica

O primeiro nome vai até o primeiro espaço: use `LOCATE` com `SUBSTRING`.
