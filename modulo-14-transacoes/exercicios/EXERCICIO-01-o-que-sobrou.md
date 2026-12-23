# Exercício 01 — O que sobrou (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | `COMMIT`, `ROLLBACK`, autocommit, erro no meio |

## Objetivo

Saber, sem rodar, o que ficou gravado.

## Requisitos

Rode o [flexempresta.sql](flexempresta.sql). O saldo da conta de `id` 1 é 2350,00. Para cada sequência, diga o saldo dela ao final. As sequências são cumulativas.

```sql
-- A
UPDATE conta SET saldo = saldo + 100 WHERE id = 1;
ROLLBACK;

-- B
START TRANSACTION;
UPDATE conta SET saldo = saldo - 500 WHERE id = 1;
ROLLBACK;

-- C
START TRANSACTION;
UPDATE conta SET saldo = saldo - 50 WHERE id = 1;
UPDATE conta SET saldo = saldo - 9000 WHERE id = 1;
COMMIT;

-- D
START TRANSACTION;
UPDATE conta SET saldo = saldo + 10 WHERE id = 1;
SAVEPOINT meio;
UPDATE conta SET saldo = saldo + 1000 WHERE id = 1;
ROLLBACK TO SAVEPOINT meio;
COMMIT;
```

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-14/
    ex01-previsoes.md
```

## Critérios de aceitação

- [ ] Os quatro saldos previstos antes de rodar
- [ ] A explicação da A e da C

## Dica

Na C, procure as restrições da tabela `conta`.
