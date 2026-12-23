# Exercício 01 — Lendo grupos (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | `COUNT`, `SUM`, `GROUP BY`, `HAVING` |

## Objetivo

Calcular um agrupamento no papel, para saber o que o banco faz.

## Requisitos

Rode o [streaming.sql](streaming.sql) e depois `SELECT * FROM musica;`. Só com essa lista, preveja o resultado de:

```sql
-- A
SELECT album_id, COUNT(*) AS musicas FROM musica GROUP BY album_id ORDER BY album_id;

-- B
SELECT album_id, SUM(duracao_segundos) AS segundos FROM musica GROUP BY album_id HAVING SUM(duracao_segundos) > 500 ORDER BY album_id;

-- C
SELECT album_id, MAX(duracao_segundos) AS maior FROM musica WHERE duracao_segundos < 250 GROUP BY album_id ORDER BY album_id;

-- D
SELECT COUNT(*) AS longas FROM musica WHERE duracao_segundos > 400;
```

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-11/
    ex01-previsoes.md
```

## Critérios de aceitação

- [ ] As quatro tabelas desenhadas à mão antes de rodar
- [ ] Você explicou por que a C e a B filtram em momentos diferentes

## Dica

Separe as músicas em montinhos por álbum primeiro. Só depois faça a conta de cada montinho.
