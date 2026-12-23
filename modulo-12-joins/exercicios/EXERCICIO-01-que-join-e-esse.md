# Exercício 01 — Que JOIN é esse? (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | `INNER JOIN`, `LEFT JOIN`, `CROSS JOIN` |

## Objetivo

Antecipar o tamanho de um resultado, que é o melhor alarme de junção errada.

## Requisitos

Rode o [streaming.sql](streaming.sql) e olhe as tabelas `artista`, `album`, `playlist` e `playlist_musica`. Preveja quantas linhas cada consulta devolve e depois confira.

```sql
-- A
SELECT * FROM album JOIN artista ON artista.id = album.artista_id;
-- B
SELECT * FROM artista LEFT JOIN album ON album.artista_id = artista.id;
-- C
SELECT * FROM artista CROSS JOIN album;
-- D
SELECT * FROM playlist JOIN playlist_musica ON playlist_musica.playlist_id = playlist.id;
-- E
SELECT * FROM playlist LEFT JOIN playlist_musica ON playlist_musica.playlist_id = playlist.id;
```

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-12/
    ex01-previsoes.md
```

## Critérios de aceitação

- [ ] As cinco contagens previstas antes de rodar
- [ ] Você explicou a diferença entre A e B, e entre D e E, citando a linha que faz a diferença

## Dica

No `INNER JOIN` 1:N, o resultado tem o tamanho do lado N. O `LEFT JOIN` acrescenta uma linha para cada registro da esquerda sem par.
