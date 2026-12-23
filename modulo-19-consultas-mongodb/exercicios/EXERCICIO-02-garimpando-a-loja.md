# Exercício 02 — Garimpando a loja (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 40 min | `sort`, `skip`, `limit`, subdocumentos, `$all` |

## Objetivo

Montar as vitrines que um site de loja pediria.

## Requisitos

Carregue o [banco.js do exemplo](../exemplo/banco.js).

1. Os três produtos mais baratos que têm estoque: nome e preço.
2. A segunda página da listagem em ordem alfabética, com três por página: só o nome.
3. Produtos com largura de até 30: nome e medidas.
4. Produtos marcados ao mesmo tempo como `escritorio` e `presente`: só o nome.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-19/
    ex02-vitrines.js
```

## Resultado esperado

O item 1:

```text
{ nome: 'Caneca', preco: 35 }
{ nome: 'Romance', preco: 45 }
{ nome: 'Camiseta', preco: 59.9 }
```

## Critérios de aceitação

- [ ] Produto sem estoque fora do item 1
- [ ] O item 2 usa `skip` e `limit`
- [ ] O item 3 usa o caminho com ponto

## Dica

A página 2, com três por página, começa depois de pular três.
