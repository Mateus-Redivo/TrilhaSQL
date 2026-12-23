# Respostas — Exercício 01 do módulo 07

| # | Restrição |
| --- | --- |
| 1 | `titulo VARCHAR(200) NOT NULL` |
| 2 | `CONSTRAINT uq_leitor_cpf UNIQUE (cpf)` |
| 3 | `CONSTRAINT ck_livro_paginas CHECK (paginas > 0)` |
| 4 | `disponivel BOOLEAN NOT NULL DEFAULT TRUE` |
| 5 | `leitor_id INT NOT NULL` e `CONSTRAINT fk_emprestimo_leitor FOREIGN KEY (leitor_id) REFERENCES leitor (id)` |
| 6 | `CONSTRAINT ck_emprestimo_datas CHECK (data_devolucao >= data_retirada)` |
| 7 | `PRIMARY KEY (leitor_id, livro_id)` na tabela de reservas, ou um `UNIQUE` sobre as duas colunas |
| 8 | `CONSTRAINT ck_leitor_situacao CHECK (situacao IN ('ATIVO', 'SUSPENSO'))` |
| 9 | `leitor_id INT NOT NULL` com `UNIQUE` e chave estrangeira na tabela `cartao` |
| 10 | Nenhuma |

Na regra 6, a devolução ainda não feita fica `NULL`, e o `CHECK` deixa passar, que é o desejado.

A regra 10 precisa contar os empréstimos abertos do leitor, ou seja, olhar outras linhas, e o `CHECK` não faz isso. Ela fica com a aplicação, dentro de uma transação (módulo 14). Outra opção é um gatilho (*trigger*), assunto do [módulo 14b](../../../modulo-14b-gatilhos-e-procedimentos/).
