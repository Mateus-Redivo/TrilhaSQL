# Respostas — Exercício 01 do módulo 04

O diagrama pé de galinha está em [escola-logico.drawio](escola-logico.drawio). Este é o modelo que o módulo 06 cria no MySQL.

## Parte 1

```text
turma          (id, nome, ano_letivo, turno)                        -- (nome, ano_letivo) não se repete
aluno          (id, matricula, nome, email, data_nascimento, turma_id → turma)
telefone_aluno (aluno_id → aluno, telefone)
professor      (id, codigo_funcional, nome, email)
disciplina     (id, codigo, nome, carga_horaria, professor_id → professor)
nota           (aluno_id → aluno, disciplina_id → disciplina, bimestre, valor)
```

Chaves primárias: `id` nas quatro tabelas de entidade; (`aluno_id`, `telefone`) em `telefone_aluno`; (`aluno_id`, `disciplina_id`, `bimestre`) em `nota`. A `matricula`, o `codigo_funcional` e o `codigo` continuam no modelo e não podem se repetir.

## Parte 2

O mesmo modelo em pé de galinha:

```mermaid
erDiagram
    direction LR
    TURMA ||--|{ ALUNO : "tem / está em"
    ALUNO ||--o{ TELEFONE_ALUNO : "tem / pertence a"
    PROFESSOR ||--o{ DISCIPLINA : "dá / é dada por"
    ALUNO ||--o{ NOTA : "recebe / é do aluno"
    DISCIPLINA ||--o{ NOTA : "recebe / é da disciplina"
    TURMA {
        int id PK
        varchar nome
        int ano_letivo
        varchar turno
    }
    ALUNO {
        int id PK
        varchar matricula UK
        varchar nome
        varchar email
        date data_nascimento
        int turma_id FK
    }
    TELEFONE_ALUNO {
        int aluno_id PK,FK
        varchar telefone PK
    }
    PROFESSOR {
        int id PK
        varchar codigo_funcional UK
        varchar nome
        varchar email
    }
    DISCIPLINA {
        int id PK
        varchar codigo UK
        varchar nome
        int carga_horaria
        int professor_id FK
    }
    NOTA {
        int aluno_id PK,FK
        int disciplina_id PK,FK
        int bimestre PK
        decimal valor
    }
```

A ponta `|{` do lado do Aluno, no relacionamento com a Turma, vem do mínimo 1 do conceitual: uma turma tem de 1 a 40 alunos. O pé de galinha não mostra o máximo 40; ele fica como regra a ser garantida de outro jeito.

## Parte 3

**a)** Para a tabela `telefone_aluno`, com uma linha por telefone. A chave primária é o par (`aluno_id`, `telefone`): o mesmo aluno pode ter vários telefones, mas não o mesmo telefone duas vezes.

**b)** Só o `id` não garante nada: dois "2A de 2026" teriam `id` diferentes. O identificador composto do conceitual precisa continuar valendo como uma regra de "não se repete" sobre as duas colunas juntas, (`nome`, `ano_letivo`). Essa regra se escreve com `UNIQUE`, no módulo 07.

**c)** (`aluno_id`, `disciplina_id`, `bimestre`). Com só aluno e disciplina, o mesmo aluno não poderia ter a nota do 2º bimestre na mesma disciplina, porque o par já estaria usado pela nota do 1º. O bimestre é o que diferencia as quatro notas.

**d)** Em lugar nenhum: são atributos derivados. A idade sai da `data_nascimento`, e a média sai das notas. As duas são calculadas numa consulta (módulos 10 e 11).
