# Exercício 02 — Consultando a escola (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 45 min | colunas, `WHERE`, datas, `IS NULL`, `ORDER BY` |

## Objetivo

Transformar perguntas em consultas.

## Requisitos

Rode o [escola.sql](escola.sql) e escreva uma consulta para cada pergunta.

- **a)** Nome e matrícula de todos os alunos, em ordem alfabética.
- **b)** Código, nome e carga horária das disciplinas, da maior carga para a menor e, no empate, pelo nome.
- **c)** Nome e data de nascimento de quem nasceu em 2009, do mais velho para o mais novo.
- **d)** As notas abaixo de 6, com aluno, disciplina (os `id`), bimestre e valor, da menor para a maior e, no empate, pelo aluno.
- **e)** Nome dos alunos sem e-mail cadastrado, em ordem alfabética.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-09/
    ex02-consultas.sql
```

## Resultado esperado

Resultado da pergunta c:

```text
+---------------+-----------------+
| nome          | data_nascimento |
+---------------+-----------------+
| Davi Reis     | 2009-01-17      |
| Alice Prado   | 2009-03-12      |
| Élida Santos  | 2009-06-21      |
| Bernardo Luz  | 2009-08-30      |
| Isabela Rocha | 2009-10-28      |
+---------------+-----------------+
```

## Critérios de aceitação

- [ ] As cinco consultas rodam e listam só as colunas pedidas
- [ ] Todas têm `ORDER BY`
- [ ] Nenhuma usa `= NULL`

## Dica

Escreva primeiro o `SELECT * FROM` da tabela certa, olhe os dados e vá apertando o filtro.
