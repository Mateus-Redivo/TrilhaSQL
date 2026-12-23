# Exercício 01 — Operadores (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 35 min | `$gt`, `$in`, `$or`, `$exists`, expressão regular |

## Objetivo

Escrever o filtro certo para cada pergunta.

## Requisitos

Carregue o [banco.js do exemplo](../exemplo/banco.js). Mostre apenas o nome em cada resposta.

1. Produtos com estoque abaixo de 5.
2. Produtos que não são de informática.
3. Produtos de casa **ou** com preço acima de 500.
4. Produtos que têm o campo `tags`.
5. Produtos cujo nome termina em `a`.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-19/
    ex01-filtros.js
```

## Critérios de aceitação

- [ ] As cinco usam `{ _id: 0, nome: 1 }`
- [ ] Nenhuma filtra o resultado "no olho"

## Dica

Na expressão regular, `$` marca o fim do texto, assim como `^` marca o começo.
