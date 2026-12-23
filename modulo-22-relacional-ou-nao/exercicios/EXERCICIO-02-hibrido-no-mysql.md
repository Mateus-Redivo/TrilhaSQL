# Exercício 02 — Híbrido no MySQL (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 50 min | `JSON`, `JSON_SET`, coluna calculada, índice, `CHECK` |

## Objetivo

Guardar o que varia sem abrir mão do que precisa de regra.

## Requisitos

Rode o [banco.sql do exemplo](../exemplo/banco.sql).

1. Cadastre a categoria `Livros` e um livro com `autor` e `paginas` no `JSON`.
2. Acrescente o campo `ano` (2024) a esse livro sem reescrever o documento.
3. Crie a coluna calculada `tamanho`, com índice, e liste as roupas de tamanho `M`.
4. Impeça, com um `CHECK`, que `memoria_gb` seja menor que 1 quando existir.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-22/
    ex02-hibrido.sql
```

## Resultado esperado

Depois do item 4, este comando falha com o erro 3819:

```sql
UPDATE produto SET atributos = JSON_SET(atributos, '$.memoria_gb', 0) WHERE nome = 'Tablet';
```

## Critérios de aceitação

- [ ] A categoria é referenciada por chave estrangeira
- [ ] `JSON_SET` usado no item 2
- [ ] O `CHECK` aceita produtos sem `memoria_gb`

## Dica

Um `CHECK` que dá `NULL` passa. Quando o campo não existe, a comparação dá `NULL`.
