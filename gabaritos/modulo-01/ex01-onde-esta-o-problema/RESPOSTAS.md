# Respostas — Exercício 01 do módulo 01

## Parte 1

A planilha tem mais de oito problemas. Estes são os que foram plantados; qualquer oito deles, bem descritos, atendem ao enunciado.

| # | Linha(s) | Coluna | O que está errado | Tipo de problema |
| --- | --- | --- | --- | --- |
| 1 | 1, 3, 6 | `aluno`, `turma` | O nome e a turma do Lucas são digitados de novo a cada empréstimo | Redundância |
| 2 | 1, 3, 5, 10 | `autor` | "Machado de Assis" repetido em cada empréstimo dos livros dele | Redundância |
| 3 | 1, 3 × 6 | `turma` | O Lucas está no `2A` nas linhas 1 e 3 e no `3A` na linha 6 | Inconsistência |
| 4 | 4 | `turma` | `2 B`, com espaço, enquanto a linha 2 tem `2B` para a mesma aluna | Inconsistência |
| 5 | 2 × 7 | `autor` | `Aluísio Azevedo` e `Aluisio Azevedo` (sem acento) para o mesmo livro | Inconsistência |
| 6 | 10 | `livro` | `Dom Casmuro`, com um "r" só: é o `Dom Casmurro` das linhas 1 e 5 | Inconsistência |
| 7 | 5 | `devolvido_em` | `35/08/2026` não é uma data que existe | Dado inválido |
| 8 | 9 | `aluno` | Empréstimo sem o nome do aluno | Dado inválido |
| 9 | 8 | `devolvido_em` | A devolução (09/08) é anterior ao empréstimo (13/08) | Dado inválido |
| 10 | toda a planilha | `devolvido_em` | Saber o que está emprestado agora exige olhar linha por linha, e as datas inválidas deixam a resposta em dúvida | Pergunta difícil |

## Parte 2

**a)** Não dá para saber: 2A nas linhas 1 e 3, 3A na linha 6. Pode ser que ele tenha mudado de turma, pode ser erro de digitação.

**b)** Machado de Assis: dois livros (`Dom Casmurro` e `Memórias Póstumas de Brás Cubas`), contando `Dom Casmuro` como o mesmo `Dom Casmurro`. Aluísio Azevedo: um (`O Cortiço`), contando as duas grafias do nome como o mesmo autor. Uma busca automática por "Dom Casmurro" ou por "Aluísio" encontraria menos.

**c)** Com certeza, sem devolução: O Cortiço (Mariana, linha 2), Memórias Póstumas (Lucas, linha 3), Vidas Secas (Lucas, linha 6), Vidas Secas (aluno desconhecido, linha 9) e Dom Casmuro (Júlia, linha 10). Em dúvida: Dom Casmurro com o Rafael (linha 5, devolução em "35/08") e A Hora da Estrela com o Rafael (linha 8, devolução antes do empréstimo).

**d)** Nenhuma das três respostas é certa. A turma depende de qual linha está correta; a contagem de livros depende de você perceber que duas grafias são a mesma coisa; e a lista de emprestados depende de como interpretar duas datas impossíveis. A planilha tem os dados, mas não garante que eles façam sentido.
