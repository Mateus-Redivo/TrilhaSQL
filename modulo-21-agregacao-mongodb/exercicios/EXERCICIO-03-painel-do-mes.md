# Exercício 03 — Painel do mês (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 60 min | pipeline completo, `$lookup`, `$limit`, `$addToSet` |

## Objetivo

Construir um relatório de várias etapas, conferindo cada uma.

## Requisitos

Carregue o [banco.js do exemplo](../exemplo/banco.js).

1. Os três produtos que mais faturaram (quantidade × preço do pedido), sem os cancelados: nome, faturamento e a categoria do catálogo.
2. Por cidade do cliente: quantos pedidos não cancelados e a lista, sem repetição, dos nomes de quem comprou. Procure o acumulador `$addToSet`. Ordene por cidade.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-21/
    ex03-painel.js
```

## Resultado esperado

O item 1:

```text
{ faturamento: 3999, nome: 'Notebook', categoria: 'informatica' }
{ faturamento: 140, nome: 'Caneca', categoria: 'casa' }
{ faturamento: 129, nome: 'Luminária', categoria: 'casa' }
```

## Critérios de aceitação

- [ ] A categoria vem por `$lookup`, e não digitada
- [ ] `$limit` depois do `$sort`
- [ ] O item 2 não repete nomes

## Dica

Depois do `$lookup`, `produto` é uma lista. Um `$unwind` a transforma num objeto.
