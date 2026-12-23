# Exercício 03 — Painel do streaming (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 60 min | `WITH`, `CREATE VIEW`, `LEFT JOIN`, `CASE` |

## Objetivo

Montar um relatório em etapas e guardá-lo para quem não sabe SQL.

## Requisitos

Rode o [streaming.sql](streaming.sql).

1. Crie a view `painel_artista` com uma linha por artista: `artista`, `seguidores`, `reproducoes` e `perfil`, que vale `em alta` para 6 reproduções ou mais, `ativo` para pelo menos uma e `parado` para nenhuma. Todos os artistas aparecem.
2. Consulte a view do mais ouvido para o menos ouvido (empate: nome).
3. Com `WITH`, mostre a música mais ouvida de cada usuário (empate: menor `musica_id`), com os nomes.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-13/
    ex03-painel.sql
```

## Resultado esperado

```sql
SELECT * FROM painel_artista ORDER BY reproducoes DESC, artista;
```

```text
+---------------------+------------+-------------+---------+
| artista             | seguidores | reproducoes | perfil  |
+---------------------+------------+-------------+---------+
| Banda Aurora        |          3 |          10 | em alta |
| Trio Serrano        |          2 |           5 | ativo   |
| Marina Sol          |          2 |           4 | ativo   |
| The Northern Lights |          0 |           1 | ativo   |
| Lucía Vega          |          0 |           0 | parado  |
+---------------------+------------+-------------+---------+
```

## Critérios de aceitação

- [ ] Seguidores e reproduções são contados em etapas separadas, sem multiplicar linhas
- [ ] A artista sem álbum aparece com zero
- [ ] O item 3 devolve uma linha por usuário que ouviu algo

## Dica

Juntar `segue` e `reproducao` no mesmo `FROM` multiplica as linhas. Conte cada um na sua CTE e junte os totais.
