# Exercício 01 — Lendo EXPLAIN (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | `type`, `key`, `rows`, índice composto |

## Objetivo

Ler um plano de consulta e saber se há problema.

## Os planos

Uma tabela `venda` tem 2 milhões de linhas e os índices `PRIMARY (id)` e `idx_venda_loja_data (loja_id, data)`.

| # | Consulta (`WHERE`) | `type` | `key` | `rows` |
| --- | --- | --- | --- | --- |
| A | `id = 8812` | `const` | `PRIMARY` | 1 |
| B | `loja_id = 3` | `ref` | `idx_venda_loja_data` | 190000 |
| C | `loja_id = 3 AND data = '2026-09-01'` | `ref` | `idx_venda_loja_data` | 540 |
| D | `data = '2026-09-01'` | `ALL` | `NULL` | 1990000 |
| E | `loja_id = 3 AND YEAR(data) = 2026` | `ref` | `idx_venda_loja_data` | 190000 |

## Requisitos

1. Ordene as cinco consultas da mais barata para a mais cara, justificando com `rows`.
2. Explique por que a D não usa o índice.
3. Explique por que a E usa o índice mas examina tantas linhas quanto a B, e reescreva a condição.
4. Proponha um índice para a D e diga o que ele custa.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-15/
    ex01-planos.md
```

## Critérios de aceitação

- [ ] A ordem das cinco, com justificativa
- [ ] D e E explicadas pela ordem das colunas do índice e pela função
- [ ] O custo do novo índice citado

## Dica

Um índice composto é lido da esquerda para a direita, e só enquanto a coluna aparece "pura".
