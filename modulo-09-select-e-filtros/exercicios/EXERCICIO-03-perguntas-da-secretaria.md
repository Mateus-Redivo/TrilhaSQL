# Exercício 03 — Perguntas da secretaria (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 50 min | precedência, `LIKE`, `NULL`, `LIMIT` e `OFFSET` |

## Objetivo

Responder perguntas em que a primeira consulta que vem à cabeça devolve a resposta errada.

## Requisitos

Rode o [escola.sql](escola.sql) e responda:

- **a)** Quais alunos das turmas de `id` 2 e 3 estão sem e-mail?
- **b)** No 1º bimestre, quais notas são críticas (abaixo de 5) ou de destaque (9,5 ou mais)? Ordene por valor, aluno e disciplina.
- **c)** Quais alunos têm três ou mais palavras no nome?
- **d)** Quais alunos **não** têm um e-mail do domínio `@escola.com`, incluindo os que não têm e-mail nenhum?
- **e)** Ordenando do mais velho para o mais novo, quem são o 4º, o 5º e o 6º alunos?

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-09/
    ex03-secretaria.sql
```

## Resultado esperado

Resultado da pergunta b:

```text
+----------+---------------+-------+
| aluno_id | disciplina_id | valor |
+----------+---------------+-------+
|        6 |             1 |   3.5 |
|        3 |             1 |   4.0 |
|        4 |             1 |   9.5 |
|        7 |             2 |   9.5 |
|        9 |             1 |  10.0 |
+----------+---------------+-------+
```

## Critérios de aceitação

- [ ] As cinco perguntas respondidas com uma consulta cada
- [ ] Na b, nenhuma nota de outro bimestre aparece
- [ ] Na d, os alunos sem e-mail aparecem

## Dica

Para a c, pense no que separa uma palavra da outra. Para a d, um `NOT LIKE` sozinho esquece alguém.
