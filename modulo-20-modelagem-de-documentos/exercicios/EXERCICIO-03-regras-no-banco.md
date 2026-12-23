# Exercício 03 — Regras no banco (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 55 min | `$jsonSchema`, `enum`, índice único, `createCollection` |

## Objetivo

Fazer o MongoDB recusar o que um `CHECK`, um `NOT NULL` e um `UNIQUE` recusariam.

## Requisitos

No banco `escola`, crie a coleção `alunos` com `createCollection`, já com validação:

- `matricula`, `nome` e `turno` são obrigatórios
- `matricula` e `nome` são textos
- `turno` é `manha`, `tarde` ou `noite`
- `notas`, quando existir, é uma lista de números de 0 a 10
- a matrícula não pode se repetir

Depois, insira um aluno válido e quatro inválidos, cada um quebrando uma regra diferente.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-20/
    ex03-validacao.js
```

## Resultado esperado

Os três primeiros inválidos falham com o erro `121` e o de matrícula repetida com `11000`. A coleção termina com um documento.

## Critérios de aceitação

- [ ] `required`, `enum`, `minimum` e `maximum` usados
- [ ] A unicidade vem de um índice
- [ ] Cada inserção inválida tem um comentário dizendo a regra quebrada

## Dica

Para os itens de uma lista: `notas: { bsonType: 'array', items: { bsonType: ['int', 'double'], minimum: 0, maximum: 10 } }`.
