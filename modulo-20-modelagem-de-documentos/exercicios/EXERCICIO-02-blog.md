# Exercício 02 — Blog (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 55 min | modelagem, referências, listas embutidas, `$lookup` |

## Objetivo

Modelar um blog pensando na tela que mais é aberta: a de um artigo.

## Requisitos

No banco `blog`:

- Há autores (nome) e artigos (título, texto, tags, um autor).
- Cada artigo tem comentários (nome de quem comentou e texto), no máximo algumas dezenas.

1. Decida o formato e cadastre 2 autores e 3 artigos, um deles sem comentários.
2. Liste o título de cada artigo com o nome do autor.
3. Acrescente um comentário a um artigo.
4. Liste os títulos dos artigos com a tag `sql`.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-20/
    ex02-blog.js
```

## Critérios de aceitação

- [ ] Comentários e tags embutidos, autor referenciado
- [ ] A tela do artigo é lida com um documento e um `$lookup`
- [ ] A decisão está explicada em comentário

## Dica

Use `_id` numérico nos autores: fica mais fácil referenciar.
