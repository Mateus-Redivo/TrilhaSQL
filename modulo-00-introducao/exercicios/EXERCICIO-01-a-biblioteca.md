# Exercício 01 — A biblioteca (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 20 min | banco de dados, SGBD, SQL, tabela, chaves, regras |

## Objetivo

Fixar as analogias da introdução ligando cada parte de uma cena do dia a dia à peça que ela representa num banco de dados.

## Parte 1: a cena

Leia a cena e responda às perguntas.

> A Júlia vai à biblioteca da escola e pede, no balcão: "Tem algum livro da Clarice Lispector disponível?". A bibliotecária consulta o fichário de livros, encontra "A Hora da Estrela" e confere na caixa de fichas de empréstimo se ele está emprestado. Não está. Ela preenche uma ficha nova com o número de matrícula da Júlia, o número do livro e a data de hoje. A Júlia pede também um segundo livro, mas a bibliotecária recusa: a regra da biblioteca é de no máximo um livro por vez para quem tem devolução atrasada, e a Júlia tem.

| # | Na cena | Peça do banco de dados |
| --- | --- | --- |
| 1 | A pergunta "Tem algum livro da Clarice Lispector disponível?" | |
| 2 | A bibliotecária | |
| 3 | O fichário de livros | |
| 4 | Uma ficha desse fichário | |
| 5 | O número de matrícula da Júlia, no fichário de alunos | |
| 6 | O número de matrícula da Júlia, escrito na ficha de empréstimo | |
| 7 | "No máximo um livro por vez para quem tem devolução atrasada" | |
| 8 | Todo o conjunto de fichários da biblioteca | |

## Parte 2: perguntas

**a)** Por que a ficha de empréstimo guarda o número de matrícula da Júlia, e não o nome, a turma e o endereço dela?

**b)** Se a Júlia pudesse entrar nas estantes e pegar os livros sem passar pelo balcão, o que poderia dar errado no controle da biblioteca?

**c)** Qual parte da cena corresponde a uma consulta que filtra linhas? Qual é o filtro?

## Critérios de aceitação

- [ ] As oito linhas da tabela preenchidas com os termos da introdução
- [ ] As três perguntas respondidas em até três frases cada

## Dica

Use a tabela "Na biblioteca / Na trilha" da introdução como ponto de partida, mas repare que algumas linhas desta cena não estão lá com as mesmas palavras. Pense no **papel** de cada coisa na cena.
