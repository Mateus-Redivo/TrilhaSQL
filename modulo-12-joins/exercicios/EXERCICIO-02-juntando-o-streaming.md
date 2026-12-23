# Exercício 02 — Juntando o streaming (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 50 min | `JOIN` de várias tabelas, junção com agregação |

## Objetivo

Trocar os números por nomes nos relatórios do módulo 11.

## Requisitos

Rode o [streaming.sql](streaming.sql) e responda:

- **a)** As músicas da playlist "Para estudar", na ordem da posição, com o nome do artista.
- **b)** As três músicas mais ouvidas, com título, artista e número de reproduções (empate: título).
- **c)** Minutos ouvidos por usuário (nome), com uma casa, do maior para o menor.
- **d)** Para cada artista, quantas reproduções as músicas dele tiveram (só os que têm alguma).

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-12/
    ex02-consultas.sql
```

## Resultado esperado

Resultado da pergunta b:

```text
+--------------+--------------+-------------+
| titulo       | artista      | reproducoes |
+--------------+--------------+-------------+
| Poeira       | Banda Aurora |           5 |
| Primeira Luz | Banda Aurora |           4 |
| Café Coado   | Trio Serrano |           3 |
+--------------+--------------+-------------+
```

## Critérios de aceitação

- [ ] Nenhuma coluna de `id` nos resultados
- [ ] Cada `JOIN` com a sua condição no `ON`
- [ ] Agrupamentos pela chave, e não só pelo nome

## Dica

Da reprodução ao artista há um caminho de três passos. Desenhe-o antes de escrever.
