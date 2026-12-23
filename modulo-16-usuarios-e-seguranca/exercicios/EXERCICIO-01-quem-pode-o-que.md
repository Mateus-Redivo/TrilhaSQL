# Exercício 01 — Quem pode o quê (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | menor privilégio, SQL injection |

## Objetivo

Decidir permissões antes de escrever `GRANT` e reconhecer código vulnerável.

## Requisitos

### Parte 1: permissões

Para cada usuário da escola, diga quais comandos (`SELECT`, `INSERT`, `UPDATE`, `DELETE`) ele precisa, em quais tabelas:

1. O professor que lança notas.
2. A secretaria que matricula alunos.
3. O painel que mostra a média das turmas num telão.

### Parte 2: a injeção

Um sistema monta: `"DELETE FROM nota WHERE aluno_id = " + digitado`.

a) Escreva o que alguém digitaria para apagar as notas de todos.
b) Essa injeção usa aspas?
c) Como fica a versão com comando preparado?

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-16/
    ex01-respostas.md
```

## Critérios de aceitação

- [ ] Nenhum usuário com permissão que ele não usa
- [ ] A injeção escrita e explicada
- [ ] A correção usa `?`

## Dica

Para cada permissão, pergunte: "o que acontece de ruim se essa senha vazar?".
