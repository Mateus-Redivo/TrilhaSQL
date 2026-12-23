# Revisão 1 — Conceitual da pousada (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 45 min | Chen, cardinalidade, entidade associativa |

## Objetivo

Ir do texto ao modelo conceitual.

## O texto

> Uma pousada tem quartos, identificados pelo número, cada um com um andar e uma categoria. A categoria tem nome e valor da diária. Hóspedes têm CPF, nome e um ou mais telefones. Um hóspede faz reservas; cada reserva é de um quarto, com data de entrada e data de saída. Durante a reserva o hóspede pode consumir itens do frigobar; anotam-se o item, a quantidade e o preço cobrado. Cada item tem nome e preço atual.

## Requisitos

Desenhe o diagrama em Chen (Mermaid ou draw.io), com identificadores, atributos e cardinalidades nos dois sentidos.

## Estrutura de pastas

```text
minhas-solucoes/
  revisoes/modelagem/
    ex01-conceitual.md
```

## Critérios de aceitação

- [ ] Todo relacionamento tem dois nomes e cardinalidade nas duas pontas
- [ ] O consumo do frigobar tem quantidade e preço cobrado
- [ ] Os telefones aparecem como atributo multivalorado

## Dica

A quantidade consumida é do item, da reserva ou do par?

---

Gabarito: [ex01-conceitual-da-pousada](../../gabaritos/revisoes/modelagem/ex01-conceitual-da-pousada), depois de tentar, não antes.

Pré-requisito: [Módulo 05 — Normalização](../../modulo-05-normalizacao/).
