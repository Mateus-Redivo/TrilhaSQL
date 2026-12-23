# Respostas — Exercício 01 da introdução

## Parte 1

| # | Na cena | Peça do banco de dados |
| --- | --- | --- |
| 1 | A pergunta "Tem algum livro da Clarice Lispector disponível?" | Uma consulta (em SQL) |
| 2 | A bibliotecária | O SGBD |
| 3 | O fichário de livros | Uma tabela (a de livros) |
| 4 | Uma ficha desse fichário | Uma linha (um registro) |
| 5 | O número de matrícula da Júlia, no fichário de alunos | A chave primária da tabela de alunos |
| 6 | O número de matrícula da Júlia, escrito na ficha de empréstimo | Uma chave estrangeira |
| 7 | "No máximo um livro por vez para quem tem devolução atrasada" | Uma regra (restrição) |
| 8 | Todo o conjunto de fichários da biblioteca | O banco de dados |

## Parte 2

**a)** Porque o número basta para encontrar todo o resto no fichário de alunos. Se a ficha copiasse nome, turma e endereço, cada mudança da Júlia (de turma, de casa) teria de ser corrigida em todas as fichas dela, e alguma ficaria esquecida com o dado antigo.

**b)** A bibliotecária é quem confere as regras e anota os empréstimos. Sem passar por ela, livros sairiam sem ficha, a regra do atraso seria ignorada e ninguém saberia com quem cada livro está. Num banco, é por isso que todos os pedidos passam pelo SGBD.

**c)** A pergunta da Júlia. O filtro é "o autor é Clarice Lispector". A conferência "não está emprestado" é um segundo filtro, que depende de olhar outra tabela, a de empréstimos.
