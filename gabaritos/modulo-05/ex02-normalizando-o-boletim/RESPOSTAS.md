# Respostas — Exercício 02 do módulo 05

## 1FN

As colunas `n1` a `n4` são colunas repetidas. Elas viram duas colunas, `bimestre` e `valor`, com uma linha por nota. As células vazias deixam de existir: nota que não foi lançada não é linha.

```text
boletim (matricula, disciplina, bimestre, aluno, turma, turno,
         nome_disciplina, professor_email, professor, valor)
```

A chave primária é (`matricula`, `disciplina`, `bimestre`).

## Dependências

```text
matricula                          → aluno, turma
turma                              → turno
disciplina                         → nome_disciplina, professor_email
professor_email                    → professor
(matricula, disciplina, bimestre)  → valor
```

## 2FN

Sai o que depende de só uma parte da chave.

```text
nota       (matricula → aluno, disciplina → disciplina, bimestre, valor)
aluno      (matricula, aluno, turma, turno)
disciplina (disciplina, nome_disciplina, professor_email, professor)
```

## 3FN

Saem as dependências transitivas: o turno é da turma, e o nome do professor é do professor.

```text
turma      (turma, turno)
professor  (professor_email, professor)
aluno      (matricula, aluno, turma → turma)
disciplina (disciplina, nome_disciplina, professor_email → professor)
nota       (matricula → aluno, disciplina → disciplina, bimestre, valor)
```

## Diagrama

As cinco tabelas e as quatro ligações:

```mermaid
erDiagram
    TURMA ||--|{ ALUNO : "tem / está em"
    PROFESSOR ||--o{ DISCIPLINA : "dá / é dada por"
    ALUNO ||--o{ NOTA : "recebe / é do aluno"
    DISCIPLINA ||--o{ NOTA : "recebe / é da disciplina"
```

São as tabelas do módulo 04, menos `telefone_aluno` (a planilha não tinha telefone). As diferenças são de chave: o módulo 04 usou `id` artificial, e a turma ganhou o ano letivo, porque o sistema guarda mais de um ano.

## Para pensar

A média não entra em nenhuma tabela: ela depende das notas e é calculada na consulta (módulo 11). Guardada, ficaria errada no dia em que uma nota fosse corrigida e ninguém atualizasse a cópia.
