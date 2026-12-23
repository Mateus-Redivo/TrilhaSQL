# Revisão 3 — Fechamento do trimestre (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 60 min | agregação, validação |

## Objetivo

Produzir o relatório e proteger a coleção.

## Requisitos

Carregue o [pousada.js](pousada.js).

1. Faturamento por hóspede (noites vezes diária, mais o consumo), sem as canceladas, do maior para o menor.
2. Unidades vendidas de cada item, do mais vendido para o menos.
3. Crie uma validação para `reservas`: `noites` inteiro de 1 em diante e `status` entre `confirmada`, `encerrada` e `cancelada`. Prove que ela recusa um documento.

## Estrutura de pastas

```text
minhas-solucoes/
  revisoes/nosql/
    ex03-fechamento.js
```

## Resultado esperado

O item 1:

```text
{ _id: 'Marina Alves', total: 3089 }
{ _id: 'Paula Nunes', total: 907 }
{ _id: 'Otávio Reis', total: 150 }
```

## Critérios de aceitação

- [ ] Reserva sem consumo entra no faturamento
- [ ] As canceladas ficam fora
- [ ] O item 3 falha com o erro 121

## Dica

Um `$unwind` descartaria as reservas sem consumo. Some a lista com `$map` dentro de `$sum`. A validação se aplica com `collMod`.

---

Gabarito: [ex03-fechamento-do-trimestre](../../gabaritos/revisoes/nosql/ex03-fechamento-do-trimestre), depois de tentar, não antes.

Pré-requisito: [Módulo 22 — Relacional ou não?](../../modulo-22-relacional-ou-nao/).
