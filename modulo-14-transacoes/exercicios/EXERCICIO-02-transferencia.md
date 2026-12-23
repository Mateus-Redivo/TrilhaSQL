# Exercício 02 — Transferência (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 45 min | transação, `CHECK`, `ROLLBACK`, duas conexões |

## Objetivo

Mover dinheiro sem que ele suma nem se duplique.

## Requisitos

Rode o [flexempresta.sql](flexempresta.sql).

1. Transfira 1000,00 da conta de `id` 3 para a de `id` 1, numa transação.
2. Tente transferir 500,00 da conta de `id` 5 (saldo 320,50) para a de `id` 1. Escreva os comandos na ordem **crédito primeiro, débito depois**, observe o erro e termine do jeito certo.
3. Em duas conexões: na primeira, debite 100,00 da conta 3 sem confirmar; na segunda, consulte o saldo e depois tente debitar 100,00 da mesma conta. Anote o que acontece, confirme na primeira e anote de novo.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-14/
    ex02-transferencia.sql
```

## Resultado esperado

Depois dos itens 1 e 2:

```sql
SELECT id, saldo FROM conta WHERE id IN (1, 3, 5) ORDER BY id;
```

```text
+----+----------+
| id | saldo    |
+----+----------+
|  1 |  3350.00 |
|  3 | 14420.75 |
|  5 |   320.50 |
+----+----------+
```

## Critérios de aceitação

- [ ] A soma dos saldos das três contas é a mesma antes e depois
- [ ] O item 2 termina com `ROLLBACK`
- [ ] As observações do item 3 anotadas como comentários

## Dica

No item 2, pense no que aconteceria se você mandasse `COMMIT` depois do erro.
