# Exercício 01 — Prevendo funções (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | funções de texto, número, data e `NULL` |

## Objetivo

Saber o que cada função devolve antes de usá-la num relatório.

## Requisitos

Escreva o resultado de cada expressão e só depois rode, com um `SELECT` na frente. Nenhuma precisa de banco.

```sql
CONCAT('2', 'A', ' - ', 2026)
UPPER('março')
CHAR_LENGTH('João')
LENGTH('João')
SUBSTRING('2026001', 5)
ROUND(7.456, 1)
TRUNCATE(7.456, 1)
17 DIV 5
17 % 5
DATEDIFF('2026-03-01', '2026-02-01')
DATE_ADD('2026-01-31', INTERVAL 1 MONTH)
TIMESTAMPDIFF(YEAR, '2009-08-30', '2026-08-29')
COALESCE(NULL, NULL, 'c', 'd')
10 + NULL
```

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-10/
    ex01-previsoes.md
```

## Critérios de aceitação

- [ ] As quatorze previsões escritas antes de rodar
- [ ] Para cada erro, uma frase com a regra

## Dica

Desconfie de datas no fim do mês e de textos com acento.
