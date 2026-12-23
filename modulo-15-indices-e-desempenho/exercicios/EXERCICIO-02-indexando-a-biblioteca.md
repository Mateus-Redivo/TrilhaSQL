# Exercício 02 — Indexando a biblioteca (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 45 min | `CREATE INDEX`, índice único e composto, `EXPLAIN` |

## Objetivo

Criar o índice certo para cada consulta e provar que ele foi usado.

## Requisitos

Rode o [biblioteca.sql](biblioteca.sql). Para cada consulta: rode o `EXPLAIN`, crie o índice e rode o `EXPLAIN` de novo.

- **a)** `SELECT * FROM leitor WHERE cpf = '00000001234';` (o CPF não pode se repetir)
- **b)** `SELECT * FROM emprestimo WHERE livro_codigo = 'LV000123';`
- **c)** `SELECT * FROM emprestimo WHERE leitor_id = 77 AND data_retirada >= '2025-01-01';`

Depois tente cadastrar um leitor com o CPF `00000001234`.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-15/
    ex02-indices.sql
```

## Resultado esperado

Depois dos índices, os três planos mostram:

```text
a) type const, key = o seu índice de CPF
b) type ref,   key = o seu índice de livro
c) type range, key = o seu índice composto
```

E o cadastro repetido falha com o erro 1062.

## Critérios de aceitação

- [ ] O `type` e o `rows` anotados antes e depois
- [ ] O índice de c tem duas colunas, na ordem que você justificar
- [ ] Os índices seguem o padrão de nome `idx_` ou `uq_`

## Dica

Na c, `leitor_id` já tem o índice da chave estrangeira. O que o seu acrescenta?
