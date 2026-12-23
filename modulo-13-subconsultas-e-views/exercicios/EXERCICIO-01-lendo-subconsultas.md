# Exercício 01 — Lendo subconsultas (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | escalar, `IN`, `EXISTS`, `NULL` |

## Objetivo

Ler de dentro para fora e prever o resultado.

## Requisitos

Rode o [streaming.sql](streaming.sql). Para cada consulta, escreva o resultado da subconsulta e depois o da consulta inteira.

```sql
-- A
SELECT titulo FROM musica WHERE duracao_segundos = (SELECT MAX(duracao_segundos) FROM musica);
-- B
SELECT nome FROM artista WHERE id IN (SELECT artista_id FROM album WHERE ano_lancamento >= 2024);
-- C
SELECT nome FROM artista AS a WHERE NOT EXISTS (SELECT 1 FROM album AS al WHERE al.artista_id = a.id);
-- D
SELECT titulo FROM album WHERE artista_id = (SELECT id FROM artista WHERE pais = 'BR');
```

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-13/
    ex01-previsoes.md
```

## Critérios de aceitação

- [ ] As quatro previsões, com o resultado de cada subconsulta
- [ ] Você explicou o erro de uma delas e a corrigiu

## Dica

Uma delas não roda. Quantas linhas a subconsulta dela devolve?
