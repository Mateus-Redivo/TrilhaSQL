# Respostas — Exercício 02 do módulo 01

As quatro consultas da Parte 1 e os quatro comandos da Parte 2, com os resultados reais, estão em [conferencia.sql](conferencia.sql). Rode antes o `biblioteca.sql` da pasta de exercícios do módulo.

## Parte 2

| # | Aceito ou recusado? | Código do erro | Motivo |
| --- | --- | --- | --- |
| 5 | Recusado | `1292` | `Incorrect date value: '2026-08-35'`: a coluna `data_emprestimo` é do tipo data, e 35 de agosto não existe |
| 6 | Recusado | `1048` | `Column 'nome' cannot be null`: a tabela `aluno` exige um nome (`NOT NULL`) |
| 7 | Recusado | `1452` | `a foreign key constraint fails`: o empréstimo aponta para o livro 99, que não existe na tabela `livro` |
| 8 | **Aceito** | nenhum | O banco não tem nenhuma regra que compare as duas datas |

## Perguntas

**a)** Não batem por completo. O banco lista Dom Casmurro com o Rafael e A Hora da Estrela com o Rafael como emprestados. Na planilha, essas duas linhas (5 e 8) tinham datas de devolução impossíveis, e por isso ficavam em dúvida. Ao passar para o banco, alguém precisou decidir o que elas queriam dizer. Aqui, a decisão foi considerar que os livros não voltaram. O banco obrigou a resolver a dúvida, em vez de guardá-la.

**b)** Não. O Lucas está na tabela `aluno` uma vez só, com uma turma. Os empréstimos dele só apontam para essa linha (`aluno_id = 1`). Não existe um segundo lugar onde a turma dele pudesse estar escrita diferente.

**c)** Porque ninguém ensinou essa regra ao banco. Ele recusa o 35 de agosto porque a coluna é do tipo data, e ele sabe quais datas existem. Mas "a devolução vem depois do empréstimo" é uma regra sobre duas colunas juntas, e ela não está escrita no `biblioteca.sql`. O banco confere só as regras que foram declaradas nele.

## Para pensar

Quem cria o banco. A regra fica na própria tabela `emprestimo`, como a `quantidade_positiva` da tabela `venda` do exemplo do módulo, e o módulo 07 mostra como escrevê-la. Uma regra escrita no banco vale para qualquer programa ou pessoa que grave dados nele. Uma regra que só existe na cabeça de quem digita some no primeiro dia de férias dessa pessoa.
