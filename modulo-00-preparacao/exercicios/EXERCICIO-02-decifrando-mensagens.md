# Exercício 02 — Decifrando mensagens (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 40 min | servidor e cliente, erros de conexão, erros de consulta, código de erro |

## Objetivo

Aprender a ler as mensagens do MySQL. Quando algo dá errado, o banco sempre diz o motivo, com um código e uma frase em inglês. Quem lê a mensagem com calma resolve sozinho a maior parte dos problemas.

## Parte 1: erros de conexão

Faça cada item, anote a mensagem e **desfaça** antes de passar ao próximo.

| # | O que fazer | Mensagem (trecho) | O que ela quer dizer, com suas palavras |
| --- | --- | --- | --- |
| 1 | No Workbench, abra a conexão e digite uma senha errada | | |
| 2 | Abra os **Serviços** do Windows (tecla Windows, digite "Serviços"), pare o serviço `MySQL84` e tente abrir a conexão. Depois **inicie o serviço de novo** | | |

## Parte 2: erros de consulta

Rode antes o `banco.sql` do exemplo. Depois rode cada comando abaixo, sozinho, e anote o código e o trecho principal da mensagem.

| # | Comando | Código | O que a mensagem quer dizer |
| --- | --- | --- | --- |
| 3 | `USE lojas;` | | |
| 4 | `SELECT * FROM produtos;` (depois de `USE loja;`) | | |
| 5 | `SELEC * FROM produto;` | | |
| 6 | `SELECT nome, FROM produto;` | | |
| 7 | `CREATE DATABASE loja;` | | |
| 8 | `SELECT nome, precos FROM produto;` | | |

## Perguntas

**a)** Nos itens 1 e 2, o seu comando chegou a ser lido pelo servidor? Por que as mensagens desses dois itens são tão diferentes das demais?

**b)** Nos itens 5 e 6, a mensagem é a mesma (`1064`), mas o trecho depois de `near` muda. O que esse trecho indica? Em qual palavra está o erro de cada um?

**c)** Os itens 4 e 8 erram um nome por uma letra. Compare as duas mensagens: como cada uma mostra o nome que o banco não encontrou?

**d)** Depois de todos esses erros, a tabela `produto` continua com os seis produtos? Rode `SELECT COUNT(*) FROM produto;` e explique o resultado.

## Critérios de aceitação

- [ ] As duas linhas da Parte 1 preenchidas, e o serviço `MySQL84` rodando de novo no fim
- [ ] As seis linhas da Parte 2 preenchidas com o código e a explicação
- [ ] As quatro perguntas respondidas em até três frases cada

## Dica

Toda mensagem de erro do MySQL tem a mesma forma: um número e uma frase. O número serve para buscar ajuda; a frase costuma dizer exatamente o que aconteceu, e às vezes até o nome do que está errado entre aspas simples. Traduza a frase palavra por palavra antes de adivinhar.
