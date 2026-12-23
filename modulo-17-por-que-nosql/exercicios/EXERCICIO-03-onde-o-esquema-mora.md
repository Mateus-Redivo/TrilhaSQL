# Exercício 03 — Onde o esquema mora (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 50 min | esquema na leitura, funções `JSON`, `CHECK` |

## Objetivo

Descobrir o que acontece quando ninguém confere os dados, e devolver a conferência ao banco.

## Requisitos

Rode o [banco.sql do exemplo](../exemplo/banco.sql) e depois:

```sql
INSERT INTO produto_json VALUES
    (6, 'Calça', 99.00, '{"tamanho": "42", "cor": "preto"}'),
    (7, 'Tablet', 1500.00, '{"memoria": "8GB"}'),
    (8, 'Jaqueta', 210.00, '{"Cor": "azul"}');
```

1. Aponte três problemas que um programa teria ao ler o catálogo inteiro.
2. Escreva uma consulta que liste os produtos **sem** o campo `cor`.
3. Acrescente um `CHECK` que obrigue todo documento novo ou alterado a ter `cor`, se o nome do produto for `Camiseta`, `Calça` ou `Jaqueta`. Corrija antes o que estiver errado.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-17/
    ex03-esquema.sql
```

## Resultado esperado

Depois do item 3, este comando falha com o erro 3819:

```sql
INSERT INTO produto_json VALUES (9, 'Camiseta', 50.00, '{"tamanho": "G"}');
```

## Critérios de aceitação

- [ ] Os três problemas com o produto que os causa
- [ ] A consulta do item 2 usa `JSON_CONTAINS_PATH`
- [ ] O `CHECK` foi aceito e barra o comando do resultado esperado

## Dica

Os nomes de campos do `JSON` diferenciam maiúsculas. E o `CHECK` pode combinar `nome NOT IN (...) OR JSON_CONTAINS_PATH(...)`.
