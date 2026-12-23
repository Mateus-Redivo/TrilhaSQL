# Exercício 03 — Quem ficou de fora (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 55 min | `LEFT JOIN`, anti-junção, `ON` x `WHERE`, auto-junção |

## Objetivo

Responder perguntas sobre o que **não** aconteceu, que um `INNER JOIN` não enxerga.

## Requisitos

Rode o [streaming.sql](streaming.sql) e responda:

- **a)** Quais músicas nunca foram reproduzidas?
- **b)** Quais usuários não seguem nenhum artista?
- **c)** Todos os artistas com o número de seguidores, inclusive zero.
- **d)** Todos os usuários com a quantidade de reproduções **em agosto de 2026**, inclusive zero.
- **e)** Pares de usuários que seguem o mesmo artista: os dois nomes e o artista, sem pares repetidos.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-12/
    ex03-consultas.sql
```

## Resultado esperado

Resultado da pergunta d:

```text
+---------------+-----------+
| nome          | em_agosto |
+---------------+-----------+
| Nina Castro   |         4 |
| Rafa Moura    |         3 |
| Otto Ferreira |         2 |
| Paula Nunes   |         2 |
| Sara Lopes    |         0 |
+---------------+-----------+
```

## Critérios de aceitação

- [ ] Na c e na d, as linhas com zero aparecem
- [ ] Na e, ninguém aparece em par consigo mesmo, e cada par aparece uma vez

## Dica

Na d, o filtro de data decide quais **pares** existem, e não quais usuários aparecem. Onde ele vai?
