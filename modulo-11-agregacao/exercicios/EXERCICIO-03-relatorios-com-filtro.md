# Exercício 03 — Relatórios com filtro (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 55 min | `WHERE`, `GROUP BY`, `HAVING`, `LIMIT` |

## Objetivo

Decidir o que se filtra antes e o que se filtra depois de agrupar.

## Requisitos

Rode o [streaming.sql](streaming.sql) e responda:

- **a)** As três músicas (`musica_id`) mais ouvidas, com o número de reproduções. No empate, menor `id` primeiro.
- **b)** Quais músicas foram ouvidas por **dois ou mais usuários diferentes**?
- **c)** Em agosto de 2026, quais usuários fizeram três ou mais reproduções?
- **d)** Quais artistas (`artista_id`) têm dois ou mais seguidores que começaram a seguir em 2026?
- **e)** Em quais dias houve mais de uma reprodução do mesmo usuário? Mostre o dia, o usuário e a quantidade.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-11/
    ex03-relatorios.sql
```

## Resultado esperado

Resultado da pergunta b:

```text
+-----------+----------+
| musica_id | ouvintes |
+-----------+----------+
|         1 |        3 |
|         3 |        3 |
|         5 |        2 |
|        11 |        2 |
+-----------+----------+
```

## Critérios de aceitação

- [ ] Condições sobre linhas no `WHERE` e sobre grupos no `HAVING`
- [ ] O filtro de agosto compara a coluna com datas, sem função

## Dica

Pergunte de cada condição: "dá para decidir olhando uma linha só?". Se dá, é `WHERE`.
