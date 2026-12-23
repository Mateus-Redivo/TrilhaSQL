# Exercício 03 — Pedidos com listas (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 55 min | `$elemMatch`, caminho com ponto, `$push`, operador posicional |

## Objetivo

Consultar e alterar o que está dentro de listas sem atingir o item errado.

## Requisitos

Carregue o [banco.js do exemplo](../exemplo/banco.js). Nas consultas, mostre só o número do pedido.

1. Pedidos de clientes de Maringá que não foram cancelados.
2. Pedidos que têm algum item com quantidade de 2 ou mais.
3. Pedidos que têm um **mesmo item** com preço acima de 100 e quantidade 1.
4. Pedidos feitos em agosto de 2026.
5. No pedido 2, acrescente o item `Romance`, quantidade 1, preço 45.
6. No pedido 2, mude a quantidade da Caneca para 6. Procure o **operador posicional** `$`.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-19/
    ex03-listas.js
```

## Resultado esperado

```javascript
db.pedidos.find({ numero: 2 }, { _id: 0, itens: 1 });
```

```text
{ itens: [ { produto: 'Caneca', quantidade: 6, preco: 35 }, { produto: 'Romance', quantidade: 1, preco: 45 } ] }
```

## Critérios de aceitação

- [ ] O item 3 usa `$elemMatch`
- [ ] O item 4 usa duas datas com `ISODate`
- [ ] O item 6 altera só a Caneca

## Dica

Para o posicional funcionar, o filtro precisa citar o item: `{ numero: 2, 'itens.produto': 'Caneca' }`, e a alteração é em `'itens.$.quantidade'`.
