# Revisão 1 — O frigobar (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 35 min | `CREATE TABLE`, restrições, `INSERT` |

## Objetivo

Acrescentar tabelas a um banco que já existe, com as regras no lugar.

## Requisitos

Rode o [pousada.sql](pousada.sql).

1. Crie `item` (nome único, preço positivo) e `consumo` (reserva, item, quantidade positiva, preço cobrado), em que o par reserva e item não se repete.
2. Cadastre `Água` (5,00) e `Chocolate` (9,00).
3. Lance na reserva 1: duas águas e um chocolate, com os preços atuais.
4. Tente lançar água de novo na reserva 1.

## Estrutura de pastas

```text
minhas-solucoes/
  revisoes/sql/
    ex01-frigobar.sql
```

## Resultado esperado

O item 4 falha com o erro 1062.

## Critérios de aceitação

- [ ] A chave primária de `consumo` é composta
- [ ] As duas chaves estrangeiras existem
- [ ] As restrições têm nome

## Dica

O preço cobrado pode ser copiado com `INSERT ... SELECT`.

---

Gabarito: [ex01-o-frigobar](../../gabaritos/revisoes/sql/ex01-o-frigobar), depois de tentar, não antes.

Pré-requisito: [Módulo 16 — Usuários e segurança](../../modulo-16-usuarios-e-seguranca/).
