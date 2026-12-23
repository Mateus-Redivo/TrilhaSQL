# Exercício 01 — Onde está o problema? (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | redundância, inconsistência, dado inválido, pergunta difícil |

## Objetivo

Treinar o olho para os problemas de guardar dados numa planilha. Você vai caçar os defeitos de um arquivo real e dar nome a cada um, usando a tabela "Os problemas, um por um" do README do módulo.

## O arquivo

A biblioteca da escola controla os empréstimos na planilha [emprestimos.csv](emprestimos.csv). Abra no Excel, no LibreOffice ou no Google Planilhas. Cada linha é um empréstimo, e a coluna `devolvido_em` fica vazia enquanto o livro não volta.

## Parte 1: a caça

Encontre **pelo menos oito** problemas e preencha a tabela. Conte as linhas a partir da primeira linha de dados (a linha 1 é a do empréstimo de 03/08/2026).

| # | Linha(s) | Coluna | O que está errado | Tipo de problema |
| --- | --- | --- | --- | --- |
| 1 | | | | |
| 2 | | | | |
| 3 | | | | |
| 4 | | | | |
| 5 | | | | |
| 6 | | | | |
| 7 | | | | |
| 8 | | | | |

Na coluna "Tipo de problema", use os nomes do README: redundância, inconsistência, dado inválido, pergunta difícil.

## Parte 2: perguntas à planilha

Responda olhando só para a planilha.

**a)** Em que turma o Lucas Pereira estuda?

**b)** Quantos livros diferentes do Machado de Assis a biblioteca tem? E do Aluísio Azevedo?

**c)** Quais livros estão emprestados neste momento, ou seja, ainda não foram devolvidos?

**d)** Para cada resposta acima, diga se você tem **certeza** dela ou não, e por quê.

## Critérios de aceitação

- [ ] Pelo menos oito problemas diferentes na tabela, cada um com linha, coluna e tipo
- [ ] Pelo menos um problema de cada tipo: redundância, inconsistência e dado inválido
- [ ] As quatro perguntas da Parte 2 respondidas, e a (d) explica a dúvida de cada uma

## Dica

Leia a planilha por coluna, e não por linha. Olhe todos os valores de `turma` de uma vez, depois todos os de `autor`, depois todas as datas. Os valores que "quase" se repetem são os mais suspeitos.
