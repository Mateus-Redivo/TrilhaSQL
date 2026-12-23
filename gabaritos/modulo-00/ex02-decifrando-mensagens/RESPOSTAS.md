# Respostas — Exercício 02 do módulo 00

As mensagens abaixo são as do painel Output do Workbench. No terminal elas começam com `ERROR` em vez de `Error Code:`, mas o número e a frase são os mesmos.

## Parte 1

| # | O que fazer | Mensagem (trecho) | O que ela quer dizer |
| --- | --- | --- | --- |
| 1 | Senha errada | `Access denied for user 'root'@'localhost' (using password: YES)` | O servidor está no ar e recebeu o pedido, mas recusou a entrada: o usuário existe e a senha não confere. O `using password: YES` só diz que uma senha foi enviada |
| 2 | Serviço parado | `Can't connect to MySQL server on 'localhost:3306' (10061)` | O Workbench bateu na porta 3306 e ninguém atendeu. O servidor nem ficou sabendo da tentativa |

## Parte 2

| # | Comando | Código | O que a mensagem quer dizer |
| --- | --- | --- | --- |
| 3 | `USE lojas;` | `1049` | `Unknown database 'lojas'`: não existe banco com esse nome |
| 4 | `SELECT * FROM produtos;` | `1146` | `Table 'loja.produtos' doesn't exist`: o banco existe, a tabela com esse nome não |
| 5 | `SELEC * FROM produto;` | `1064` | Erro de sintaxe: o comando não é SQL válido. `near 'SELEC * FROM produto'` mostra que o banco se perdeu logo na primeira palavra |
| 6 | `SELECT nome, FROM produto;` | `1064` | Erro de sintaxe. `near 'FROM produto'`: depois da vírgula o banco esperava outra coluna e encontrou o `FROM` |
| 7 | `CREATE DATABASE loja;` | `1007` | `Can't create database 'loja'; database exists`: já existe um banco com esse nome |
| 8 | `SELECT nome, precos FROM produto;` | `1054` | `Unknown column 'precos' in 'field list'`: a tabela existe, mas não tem coluna com esse nome. A "field list" é a lista de colunas depois do `SELECT` |

## Perguntas

**a)** Não. No item 1 o servidor recusou a conexão antes de qualquer comando, e no item 2 nem havia servidor para receber. Por isso as mensagens falam de usuário, senha, endereço e porta, e não de tabelas ou sintaxe: o problema está no caminho até o banco, não no SQL.

**b)** O trecho depois de `near` é o ponto em que o banco deixou de entender o comando. O erro está no começo desse trecho ou logo antes dele. No item 5 é a primeira palavra, `SELEC`. No item 6 é a vírgula antes do `FROM`: ela anuncia uma coluna que nunca veio.

**c)** As duas mostram o nome errado entre aspas simples, exatamente como foi digitado. A do item 4 mostra o nome completo da tabela, com o banco na frente (`loja.produtos`). A do item 8 mostra só a coluna e diz onde procurou (`in 'field list'`). Dá para achar o erro de digitação só lendo a mensagem.

**d)** Continua com seis. Nenhum dos comandos que deram erro chegou a mudar nada: um comando com erro é recusado inteiro. E o único comando que deu certo, o `SELECT`, só lê os dados.
