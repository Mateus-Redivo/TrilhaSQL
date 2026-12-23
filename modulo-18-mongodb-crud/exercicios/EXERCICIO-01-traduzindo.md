# Exercício 01 — Traduzindo do SQL (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 35 min | `find`, `insertOne`, `updateMany`, `deleteOne`, projeção |

## Objetivo

Usar o que você já sabe de SQL para aprender a escrever no `mongosh`.

## Requisitos

Carregue o [banco.js do exemplo](../exemplo/banco.js) e escreva o equivalente de:

```sql
-- 1
SELECT * FROM produtos WHERE categoria = 'livros';
-- 2
SELECT nome, estoque FROM produtos WHERE estoque = 0;
-- 3
INSERT INTO produtos (nome, categoria, preco, estoque) VALUES ('Agenda', 'papelaria', 25, 50);
-- 4
UPDATE produtos SET estoque = estoque + 10 WHERE categoria = 'informatica';
-- 5
DELETE FROM produtos WHERE nome = 'Romance';
-- 6
SELECT COUNT(*) FROM produtos WHERE categoria = 'informatica';
```

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-18/
    ex01-traducao.js
```

## Critérios de aceitação

- [ ] As seis instruções rodam
- [ ] A 2 mostra só nome e estoque, sem o `_id`
- [ ] A 4 usa `$inc`

## Dica

O `WHERE` vira o primeiro objeto, e a lista de colunas vira o segundo.
