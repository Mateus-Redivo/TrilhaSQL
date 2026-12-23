# Revisão 2 — O balcão (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 45 min | `find`, operadores, listas, `update` |

## Objetivo

Atender o balcão com consultas e alterações.

## Requisitos

Carregue o [pousada.js](pousada.js).

1. Reservas não canceladas com três noites ou mais: só o hóspede e o quarto.
2. Reservas que consumiram chocolate: só o `_id`.
3. Na reserva 5, acrescente duas águas a 5,00.
4. Encerre a reserva 5.
5. Mostre a reserva 5 sem o `_id`, só com o status e o consumo.

## Estrutura de pastas

```text
minhas-solucoes/
  revisoes/nosql/
    ex02-balcao.js
```

## Resultado esperado

O item 5:

```text
{ status: 'encerrada', consumo: [ { item: 'Chocolate', quantidade: 3, preco: 9 }, { item: 'Água', quantidade: 2, preco: 5 } ] }
```

## Critérios de aceitação

- [ ] O item 1 usa `$ne` e `$gte`
- [ ] O item 3 usa `$push`
- [ ] Nenhum outro documento é alterado

## Dica

O caminho `consumo.item` procura dentro da lista.

---

Gabarito: [ex02-o-balcao](../../gabaritos/revisoes/nosql/ex02-o-balcao), depois de tentar, não antes.

Pré-requisito: [Módulo 22 — Relacional ou não?](../../modulo-22-relacional-ou-nao/).
