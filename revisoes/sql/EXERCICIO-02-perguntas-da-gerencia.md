# Revisão 2 — Perguntas da gerência (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 50 min | `JOIN`, `GROUP BY`, subconsulta, view |

## Objetivo

Responder perguntas que juntam várias tabelas.

## Requisitos

Rode o [pousada.sql](pousada.sql).

1. Nome do hóspede, quarto e categoria de cada reserva confirmada.
2. Crie a view `estadia` com reserva, hóspede, noites e total (noites vezes diária), sem as canceladas.
3. Total por hóspede, do maior para o menor, incluindo quem nunca se hospedou, com zero.
4. Quartos que nunca tiveram reserva não cancelada.

## Estrutura de pastas

```text
minhas-solucoes/
  revisoes/sql/
    ex02-gerencia.sql
```

## Resultado esperado

O item 3:

```text
+--------------+---------+
| nome         | total   |
+--------------+---------+
| Marina Alves | 3040.00 |
| Paula Nunes  |  880.00 |
| Otávio Reis  |  150.00 |
| Rui Barros   |    0.00 |
+--------------+---------+
```

## Critérios de aceitação

- [ ] O item 3 usa `LEFT JOIN` e `COALESCE`
- [ ] As canceladas não somam
- [ ] O item 4 usa subconsulta ou junção com `IS NULL`

## Dica

`DATEDIFF(saida, entrada)` dá o número de noites.

---

Gabarito: [ex02-perguntas-da-gerencia](../../gabaritos/revisoes/sql/ex02-perguntas-da-gerencia), depois de tentar, não antes.

Pré-requisito: [Módulo 16 — Usuários e segurança](../../modulo-16-usuarios-e-seguranca/).
