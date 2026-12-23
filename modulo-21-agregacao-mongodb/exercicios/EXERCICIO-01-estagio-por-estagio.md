# Exercício 01 — Estágio por estágio (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 35 min | `$match`, `$unwind`, `$group` |

## Objetivo

Prever o que sai de cada estágio antes de rodar.

## Requisitos

Carregue o [banco.js do exemplo](../exemplo/banco.js). Para o pipeline abaixo, escreva quantos documentos saem de **cada** estágio e o resultado final. Depois rode e confira.

```javascript
db.pedidos.aggregate([
  { $match: { 'cliente.cidade': 'Maringá' } },
  { $unwind: '$itens' },
  { $match: { 'itens.preco': { $gte: 100 } } },
  { $group: { _id: '$status', itens: { $sum: 1 } } },
  { $sort: { _id: 1 } }
]);
```

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-21/
    ex01-previsao.md
```

## Critérios de aceitação

- [ ] Uma contagem por estágio, anotada antes de rodar
- [ ] O equivalente em SQL, em palavras ou em código

## Dica

Para conferir, rode o pipeline só com o primeiro estágio, depois com os dois primeiros, e assim por diante.
