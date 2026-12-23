# Exercício 03 — O índice que não funciona (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 50 min | consultas que ignoram índice, reescrita |

## Objetivo

Consertar consultas lentas sem mudar o que elas respondem.

## Requisitos

Rode o [biblioteca.sql](biblioteca.sql) e crie dois índices: em `emprestimo (data_retirada)` e em `leitor (nome)`. Para cada caso, confira o `EXPLAIN`, reescreva e confira de novo.

- **A** (empréstimos de março de 2026): `SELECT * FROM emprestimo WHERE YEAR(data_retirada) = 2026 AND MONTH(data_retirada) = 3;`
- **B** (leitores cujo número termina em 150): `SELECT * FROM leitor WHERE nome LIKE '%150';`
- **C** (prazo de 7 dias vencendo depois de 15/06/2026): `SELECT * FROM emprestimo WHERE data_retirada + INTERVAL 7 DAY > '2026-06-15';`

Um dos três não tem reescrita equivalente. Descubra qual e explique.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-15/
    ex03-reescritas.sql
```

## Resultado esperado

A sua versão de A e a original contam o mesmo:

```text
+-------+
| marco |
+-------+
|   682 |
+-------+
```

## Critérios de aceitação

- [ ] Duas consultas passam a usar `range`
- [ ] Cada reescrita devolve a mesma quantidade de linhas da original
- [ ] O caso sem solução está explicado

## Dica

A coluna precisa ficar sozinha de um lado da comparação.
