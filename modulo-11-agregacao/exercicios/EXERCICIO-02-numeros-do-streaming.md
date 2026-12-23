# Exercício 02 — Números do streaming (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 45 min | funções de agregação, `GROUP BY` |

## Objetivo

Responder perguntas de resumo sobre o serviço de música.

## Requisitos

Rode o [streaming.sql](streaming.sql) e escreva uma consulta para cada pergunta.

- **a)** Quantas músicas existem, e qual a duração total em minutos, com uma casa?
- **b)** Quantos usuários há em cada plano? Do plano com mais gente para o com menos e, no empate, pelo nome do plano.
- **c)** Quantas reproduções cada usuário fez, e quantas músicas **diferentes** ele ouviu? (Use o `usuario_id`.)
- **d)** Quantas reproduções houve em cada mês?
- **e)** Para cada playlist, quantas músicas tem e quando recebeu a mais recente?

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-11/
    ex02-consultas.sql
```

## Resultado esperado

Resultado da pergunta c:

```text
+------------+-------------+---------+
| usuario_id | reproducoes | musicas |
+------------+-------------+---------+
|          1 |           8 |       6 |
|          2 |           5 |       3 |
|          3 |           4 |       3 |
|          4 |           3 |       3 |
+------------+-------------+---------+
```

## Critérios de aceitação

- [ ] Uma consulta por pergunta, sem contas feitas à mão
- [ ] Nenhuma coluna solta fora do `GROUP BY`

## Dica

"Para cada X" quase sempre quer dizer `GROUP BY X`.
