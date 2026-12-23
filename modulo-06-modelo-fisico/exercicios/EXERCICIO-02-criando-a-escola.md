# Exercício 02 — Criando a escola (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 45 min | `CREATE DATABASE`, `CREATE TABLE`, tipos, chave primária composta |

## Objetivo

Transformar o modelo lógico da escola, do módulo 04, em tabelas de verdade.

## Requisitos

Escreva um script `escola.sql` que apague e recrie o banco `escola` com estas tabelas:

```text
turma          (id, nome, ano_letivo, turno)
aluno          (id, matricula, nome, email, data_nascimento, turma_id)
telefone_aluno (aluno_id, telefone)
professor      (id, codigo_funcional, nome, email)
disciplina     (id, codigo, nome, carga_horaria, professor_id)
nota           (aluno_id, disciplina_id, bimestre, valor)
```

- `id` é `INT` com `AUTO_INCREMENT` nas quatro tabelas que o têm.
- `telefone_aluno` e `nota` têm chave primária composta, escrita no fim da definição: `PRIMARY KEY (coluna1, coluna2)`.
- A nota vai de 0 a 10 com uma casa decimal.
- A primeira linha do script é `SET NAMES utf8mb4;`.
- Só a chave primária como restrição: as outras vêm no módulo 07.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-06/
    ex02-escola.sql
```

## Resultado esperado

```sql
SHOW TABLES;
```

```text
+------------------+
| Tables_in_escola |
+------------------+
| aluno            |
| disciplina       |
| nota             |
| professor        |
| telefone_aluno   |
| turma            |
+------------------+
```

E o `DESCRIBE nota;`, com os tipos que você escolheu, deve marcar três colunas com `PRI`.

## Critérios de aceitação

- [ ] O script roda do começo ao fim duas vezes seguidas sem erro
- [ ] As seis tabelas existem, com os nomes e as colunas do enunciado
- [ ] `matricula`, `codigo_funcional` e `codigo` são texto
- [ ] `nota` tem chave primária de três colunas

## Dica

Crie uma tabela, rode, confira com `DESCRIBE` e só então escreva a próxima. Um erro de vírgula numa tabela é fácil de achar; em seis de uma vez, não.
