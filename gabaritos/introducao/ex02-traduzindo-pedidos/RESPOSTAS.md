# Respostas — Exercício 02 da introdução

## Parte 1

| # | Colunas | Tabela(s) | Filtro | Ordem | Conta ou junta? |
| --- | --- | --- | --- | --- | --- |
| 1 | nome | aluno | | | |
| 2 | nome | aluno | turma é 2A | | |
| 3 | nome, cidade | aluno | cidade é Maringá | nome, alfabética | |
| 4 | turma e a contagem | aluno | | | Conta, por turma |
| 5 | disciplina, valor | nota | disciplina é Matemática | valor, da maior para a menor | |
| 6 | nome, valor | aluno e nota | | | Junta, pela matrícula |

## Parte 2

| Pedido | SQL |
| --- | --- |
| 1 | C |
| 2 | A |
| 3 | E |
| 4 | B |
| 5 | D |
| 6 | F |

Sobra o **G**: ele pede o nome dos alunos que moram em Sarandi (o resultado seria só o Bruno Lima).

## Perguntas

**a)** A coluna `matricula`. Na tabela `aluno` ela é a chave primária: cada aluno aparece uma vez. Na tabela `nota` ela é a chave estrangeira: aparece uma vez por nota e aponta para o aluno.

**b)** Não. O caminho parte de cada aluno e procura notas com a mesma matrícula. Para o Diego (1040) não há nenhuma, então não sobra nenhuma linha dele para mostrar. Se o pedido fosse "todos os alunos, com ou sem nota", seria preciso outro tipo de junção. Esse é um assunto do módulo 12.
