# Exercício 03 — Boletim formatado (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 50 min | `CASE`, `ROUND`, expressões no `WHERE` e no `ORDER BY` |

## Objetivo

Transformar números em informação que um responsável entende.

## Requisitos

Rode o [escola.sql](escola.sql). Para as notas do **1º bimestre de Matemática** (disciplina de `id` 1), mostre:

- `aluno_id` e `valor`;
- `conceito`: `A` de 9 para cima, `B` de 7 para cima, `C` de 5 para cima e `D` abaixo disso;
- `situacao`: `aprovado` de 6 para cima, senão `recuperacao`;
- `falta_para_6`: quanto falta para 6, ou 0 para quem já chegou.

Ordene pelo conceito e, dentro dele, da maior nota para a menor.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-10/
    ex03-boletim.sql
```

## Resultado esperado

```text
+----------+-------+----------+-------------+--------------+
| aluno_id | valor | conceito | situacao    | falta_para_6 |
+----------+-------+----------+-------------+--------------+
|        9 |  10.0 | A        | aprovado    |          0.0 |
|        4 |   9.5 | A        | aprovado    |          0.0 |
|        1 |   8.0 | B        | aprovado    |          0.0 |
|        7 |   7.0 | B        | aprovado    |          0.0 |
|        8 |   6.5 | C        | aprovado    |          0.0 |
|        5 |   6.0 | C        | aprovado    |          0.0 |
|        2 |   5.5 | C        | recuperacao |          0.5 |
|        3 |   4.0 | D        | recuperacao |          2.0 |
|        6 |   3.5 | D        | recuperacao |          2.5 |
+----------+-------+----------+-------------+--------------+
```

## Critérios de aceitação

- [ ] As condições do `CASE` na ordem certa
- [ ] Nenhum valor negativo em `falta_para_6`
- [ ] A ordem é a pedida (empate de nota: menor `aluno_id` primeiro)

## Dica

"Quanto falta, mas nunca menos que zero" pode ser um `CASE`. Procure também a função `GREATEST`.
