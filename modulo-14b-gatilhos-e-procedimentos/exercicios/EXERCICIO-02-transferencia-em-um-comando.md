# Exercício 02 — Transferência em um comando (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 50 min | `CREATE PROCEDURE`, `EXIT HANDLER`, `SIGNAL`, transação |

## Objetivo

Fazer com que ninguém consiga transferir pela metade.

## Requisitos

Rode o [flexempresta.sql](flexempresta.sql). Crie o procedimento `transferir(origem, destino, valor)`:

1. Recusa valor menor ou igual a zero, e origem igual ao destino.
2. Debita e credita numa só transação.
3. Recusa conta inexistente.
4. Qualquer erro, inclusive saldo insuficiente, desfaz tudo.

Depois faça quatro chamadas: 1000,00 da conta 3 para a 1; 500,00 da conta 5 para a 1; 100,00 da conta 3 para a conta 99; e -10,00 da conta 3 para a 1.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-14b/
    ex02-transferir.sql
```

## Resultado esperado

Só a primeira chamada tem efeito:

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

- [ ] As três chamadas inválidas terminam com erro
- [ ] A soma dos saldos não muda
- [ ] O procedimento tem um manipulador de erro com `ROLLBACK` e `RESIGNAL`

## Dica

Um `UPDATE` numa conta que não existe não é erro: ele altera zero linhas. `ROW_COUNT()` conta.
