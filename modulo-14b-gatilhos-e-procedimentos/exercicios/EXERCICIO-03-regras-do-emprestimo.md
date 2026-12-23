# Exercício 03 — Regras do empréstimo (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 60 min | `BEFORE INSERT`, `AFTER INSERT`, `SIGNAL`, contagem |

## Objetivo

Fazer o banco cuidar de duas regras que nenhuma restrição consegue escrever.

## Requisitos

Rode o [flexempresta.sql](flexempresta.sql) e crie dois gatilhos na tabela `pagamento`:

1. Só se aceita pagamento de empréstimo `ATIVO` ou `INADIMPLENTE`.
2. Quando o número de parcelas pagas chega ao prazo, o empréstimo passa a `QUITADO`.

Para testar, cadastre um empréstimo `ATIVO` de 1000,00 em 2 meses para o cliente 6, pague as duas parcelas e tente uma terceira. Tente também pagar uma parcela do empréstimo 4, que está `PENDENTE`.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-14b/
    ex03-gatilhos.sql
```

## Resultado esperado

```sql
SELECT status FROM emprestimo WHERE cliente_id = 6;
```

```text
+---------+
| status  |
+---------+
| QUITADO |
+---------+
```

E as duas tentativas indevidas falham com o erro 1644.

## Critérios de aceitação

- [ ] A regra 1 é um gatilho `BEFORE` e a regra 2, um `AFTER`
- [ ] O empréstimo é quitado sem nenhum `UPDATE` seu
- [ ] Um `CHECK` foi considerado, e você explica por que não serve

## Dica

Um `CHECK` só enxerga a própria linha. A situação do empréstimo está em outra tabela.
