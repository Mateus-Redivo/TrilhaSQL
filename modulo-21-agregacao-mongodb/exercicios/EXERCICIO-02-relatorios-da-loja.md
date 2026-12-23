# Exercício 02 — Relatórios da loja (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 55 min | `$group`, `$avg`, `$unwind`, `$project` |

## Objetivo

Responder perguntas de gestão com pipelines.

## Requisitos

Carregue o [banco.js do exemplo](../exemplo/banco.js).

1. Preço médio (duas casas) por categoria, em ordem de categoria.
2. Valor total parado em estoque (preço × estoque) de todo o catálogo, com duas casas.
3. Quantos pedidos há em cada status, do maior número para o menor (em empate, ordem alfabética).
4. Quantas unidades de cada produto foram vendidas, sem os cancelados, do mais vendido para o menos (em empate, pelo nome).

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-21/
    ex02-relatorios.js
```

## Resultado esperado

O item 4:

```text
{ _id: 'Caneca', unidades: 4 }
{ _id: 'Romance', unidades: 2 }
{ _id: 'Luminária', unidades: 1 }
{ _id: 'Mouse sem fio', unidades: 1 }
{ _id: 'Notebook', unidades: 1 }
```

## Critérios de aceitação

- [ ] Nenhuma conta feita fora do banco
- [ ] Os desempates estão no `$sort`
- [ ] O `$match` vem antes do `$unwind`

## Dica

Um `$sort` com dois campos ordena pelo primeiro e desempata pelo segundo.
