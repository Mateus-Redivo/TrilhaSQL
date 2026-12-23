# Exercício 02 — Traduzindo pedidos (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 30 min | partes de uma consulta: colunas, tabela, filtro, ordem, contagem, junção |

## Objetivo

Treinar o jeito de pensar do SQL: todo pedido pode ser dividido nas mesmas partes. Você ainda não vai escrever SQL; vai só separar o pedido em peças.

## As tabelas

Considere o banco de uma escola com estas duas tabelas:

`aluno`

| matricula | nome | turma | cidade |
| --- | --- | --- | --- |
| 1021 | Ana Souza | 2A | Maringá |
| 1022 | Bruno Lima | 2A | Sarandi |
| 1035 | Carla Mendes | 2B | Maringá |
| 1040 | Diego Rocha | 3A | Paiçandu |

`nota`

| matricula | disciplina | valor |
| --- | --- | --- |
| 1021 | Matemática | 8.5 |
| 1021 | História | 9.0 |
| 1022 | Matemática | 6.0 |
| 1035 | Matemática | 7.5 |

## Parte 1: separando as peças

Para cada pedido, preencha as peças. Deixe em branco a peça que o pedido não tem.

| # | Pedido | Colunas | Tabela(s) | Filtro | Ordem | Conta ou junta? |
| --- | --- | --- | --- | --- | --- | --- |
| 1 | "Quero o nome de todos os alunos." | | | | | |
| 2 | "Quero o nome dos alunos do 2A." | | | | | |
| 3 | "Quero o nome e a cidade dos alunos de Maringá, em ordem alfabética." | | | | | |
| 4 | "Quantos alunos tem cada turma?" | | | | | |
| 5 | "Quero as notas de Matemática, da maior para a menor." | | | | | |
| 6 | "Quero o nome de cada aluno e as notas dele." | | | | | |

## Parte 2: ligando pedido e SQL

Ligue cada pedido da Parte 1 ao SQL que o atende. Um dos SQLs não atende a nenhum pedido: diga qual e o que ele pede.

| Letra | SQL |
| --- | --- |
| A | `SELECT nome FROM aluno WHERE turma = '2A';` |
| B | `SELECT turma, COUNT(*) FROM aluno GROUP BY turma;` |
| C | `SELECT nome FROM aluno;` |
| D | `SELECT disciplina, valor FROM nota WHERE disciplina = 'Matemática' ORDER BY valor DESC;` |
| E | `SELECT nome, cidade FROM aluno WHERE cidade = 'Maringá' ORDER BY nome;` |
| F | `SELECT aluno.nome, nota.valor FROM aluno JOIN nota ON nota.matricula = aluno.matricula;` |
| G | `SELECT nome FROM aluno WHERE cidade = 'Sarandi';` |

## Perguntas

**a)** No pedido 6, qual coluna liga as duas tabelas? Qual das duas tabelas tem a chave primária, e qual tem a chave estrangeira?

**b)** O Diego não tem nenhuma nota. Ele aparece no resultado do pedido 6? Pense no caminho: da tabela `aluno` para a tabela `nota`, pela matrícula.

## Critérios de aceitação

- [ ] As seis linhas da Parte 1 preenchidas
- [ ] Os seis pedidos ligados a um SQL, e o SQL que sobrou explicado
- [ ] As duas perguntas respondidas

## Dica

Leia o pedido procurando palavras-chave. "Quero o ..." dá as colunas. "dos alunos" ou "as notas" dá a tabela. "só", "de" ou "que" costumam trazer o filtro. "em ordem" traz a ordem. "quantos" traz uma contagem.
