# Exercício 03 — Empréstimo completo (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 55 min | transação em várias tabelas, `LAST_INSERT_ID`, `SAVEPOINT`, restrições |

## Objetivo

Executar uma operação de negócio inteira, recusando-a por completo ou em parte quando for o caso.

## Requisitos

Rode o [flexempresta.sql](flexempresta.sql).

1. O cliente de `id` 6 contrata um empréstimo pessoal de 5000,00 em 10 meses, com início em `2026-09-25`. Numa só transação: insira o empréstimo como `ATIVO`, credite o valor na conta em que ele é titular e registre a primeira parcela, de 560,00, paga `EM DIA` em `2026-09-25`.
2. Numa segunda transação, registre a parcela 2 do mesmo empréstimo, marque um `SAVEPOINT`, tente registrar a parcela 2 outra vez, volte ao ponto e confirme.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-14/
    ex03-emprestimo.sql
```

## Resultado esperado

```sql
SELECT e.valor, COUNT(p.id) AS parcelas FROM emprestimo e JOIN pagamento p ON p.emprestimo_id = e.id WHERE e.cliente_id = 6 GROUP BY e.id, e.valor;
```

```text
+---------+----------+
| valor   | parcelas |
+---------+----------+
| 5000.00 |        2 |
+---------+----------+
```

## Critérios de aceitação

- [ ] A parcela usa o `id` do empréstimo sem número digitado à mão
- [ ] A conta creditada é descoberta pela titularidade
- [ ] A segunda parcela 2 é recusada e não impede a primeira

## Dica

Guarde o número gerado numa variável: `SET @emprestimo = LAST_INSERT_ID();`.
