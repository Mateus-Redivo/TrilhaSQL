# Respostas — Exercício 03 do módulo 00

## Parte 1

| Saída | Devolveu dados | Alterou dados | Deu erro | Nenhuma das três |
| --- | --- | --- | --- | --- |
| A | X | | | |
| B | | | | X |
| C | | X | | |
| D | | | | X |
| E | X | | | |
| F | | | X | |
| G | | X | | |

A **B** não devolveu dados, mas não deu erro nem alterou nada: é uma resposta válida e vazia. A **D** também: o comando rodou, só não encontrou o que alterar.

## Parte 2

**a)** A **A** tem 2 colunas (`nome` e `estoque`) e 2 linhas. A **E** tem 1 coluna (`COUNT(*)`) e 1 linha.

**b)** A **B** é uma pergunta bem feita cuja resposta é "nenhum": não existe produto acima de 5 mil reais. A **F** é uma pergunta que o banco nem conseguiu responder, porque a tabela `produtos` não existe. Só a **F** é um problema a corrigir: o nome certo da tabela é `produto`.

**c)** Deu certo, no sentido de que o comando era válido e rodou. Mas não mudou nada: `0 rows affected` quer dizer que nenhuma linha tinha `id = 99`. O banco não considera isso um erro, porque "alterar todos os produtos com id 99" é um pedido válido que, por acaso, não encontrou ninguém.

**d)** A resposta é **1**: há um produto sem estoque (o Pendrive). A tabela tem 1 linha por outro motivo: o `COUNT(*)` sempre devolve uma linha só, com a contagem dentro. Se houvesse 5 produtos sem estoque, a tabela continuaria com 1 linha, e o valor seria 5.

**e)** Aparece **7**. O banco começou com 6 produtos. A **G** inseriu 1 (`1 row affected`). A **C** alterou o preço de um produto que já existia, sem mudar a quantidade. A **D** não alterou nada. A **F** deu erro e não fez nada. Os `SELECT`s (A, B, E) só leem.

## Para pensar

Ninguém, a não ser que alguém olhe o número de linhas afetadas. Um sistema que dá baixa no estoque e ignora o `0 rows affected` registra a venda e deixa o estoque errado, sem nenhum aviso. Conferir quantas linhas um comando alterou é uma responsabilidade de quem escreve o comando, e isso volta no módulo 08.
