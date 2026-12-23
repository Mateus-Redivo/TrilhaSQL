# Exercício 02 — Perguntas em duas etapas (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 50 min | subconsultas, `EXISTS`, subconsulta no `FROM` |

## Objetivo

Reconhecer quando uma pergunta precisa de uma resposta intermediária.

## Requisitos

Rode o [streaming.sql](streaming.sql) e responda **com subconsultas**:

- **a)** Músicas com duração acima da média, com o título e os segundos, da maior para a menor.
- **b)** Usuários que criaram pelo menos uma playlist.
- **c)** Usuários que nunca ouviram nada da artista "Marina Sol".
- **d)** Em média, quantas reproduções faz um usuário que fez ao menos uma?

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-13/
    ex02-consultas.sql
```

## Resultado esperado

Resultado da pergunta c:

```text
+------------+
| nome       |
+------------+
| Rafa Moura |
| Sara Lopes |
+------------+
```

## Critérios de aceitação

- [ ] Nenhum número digitado à mão (a média é calculada)
- [ ] Na c, quem nunca ouviu nada também aparece

## Dica

Na c, escreva primeiro "quem **já** ouviu" e depois negue com `NOT EXISTS`.
