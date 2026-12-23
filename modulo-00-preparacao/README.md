# Módulo 00 — Preparação do ambiente

Um banco de dados não é um arquivo que você abre com dois cliques. É um programa que fica rodando em segundo plano, guardando os dados e esperando perguntas. Antes de fazer qualquer pergunta, você precisa desse programa instalado, de uma janela para conversar com ele e do costume de ler as respostas, inclusive as de erro.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Instalar o MySQL 8.4 e o MySQL Workbench e conectar ao seu servidor
- [ ] Rodar um script `.sql` inteiro e uma consulta de cada vez
- [ ] Ler o resultado de uma consulta: colunas, linhas e a mensagem de rodapé
- [ ] Reconhecer as mensagens de erro mais comuns de conexão e de consulta

## Pré-requisitos

Nenhum conhecimento de programação. Só é preciso saber instalar programas no seu computador. Se palavras como banco de dados, tabela, SQL ou consulta ainda soam estranhas, leia antes a [Introdução — A trilha em linguagem simples](../modulo-00-introducao/): ela explica cada uma com analogias do dia a dia.

## Preparando a máquina

Siga o passo a passo das seções 2 e 3 do [GUIA-DO-ALUNO.md](../GUIA-DO-ALUNO.md). Volte aqui quando o Workbench abrir uma conexão com o seu servidor.

## Conceito

### Servidor e cliente: quem guarda e quem pergunta

Quando você instalou o MySQL, instalou duas coisas diferentes:

- O **servidor** (MySQL Server): o programa que guarda os dados. Ele roda como um serviço do Windows, sem janela, e fica esperando perguntas na porta `3306`.
- O **cliente** (MySQL Workbench): a janela onde você escreve as perguntas e lê as respostas. Ele não guarda nada: só conversa com o servidor.

Pense na biblioteca da escola. O acervo e a bibliotecária ficam lá dentro (o servidor). Você chega no balcão (o cliente), faz um pedido e recebe o livro. Fechar o Workbench é sair do balcão: a biblioteca continua aberta e os livros continuam lá.

O diagrama mostra uma conversa entre os dois.

```mermaid
sequenceDiagram
    participant W as Cliente (Workbench)
    participant S as Servidor MySQL (porta 3306)
    W->>S: conectar como root, com senha
    S-->>W: conexão aberta
    W->>S: SELECT * FROM produto;
    S-->>W: 6 linhas
    W->>S: SELECT * FROM produtos;
    S-->>W: erro 1146: a tabela não existe
```

Repare que um erro não derruba nada. O servidor responde "isso eu não tenho" e continua esperando a próxima pergunta.

### SQL: a língua das perguntas

O servidor só entende uma língua: o **SQL** (*Structured Query Language*, linguagem de consulta estruturada). Cada frase dessa língua é um **comando**, e todo comando termina com ponto e vírgula:

```sql
SELECT nome, preco FROM produto WHERE preco < 100;
```

Lida em voz alta, é quase português: "selecione o nome e o preço, da tabela produto, onde o preço é menor que 100". Uma pergunta que devolve dados se chama **consulta**. Um arquivo `.sql` é só um arquivo de texto com vários comandos, um depois do outro, que chamamos de **script**.

### O primeiro script, por partes

O [banco.sql](exemplo/banco.sql) deste módulo tem poucos comandos, e cada um deles tem um módulo próprio mais adiante. Por enquanto, basta saber o que cada parte faz:

| Comando | O que faz | Módulo |
| --- | --- | --- |
| `SET NAMES utf8mb4;` | Avisa que o texto do arquivo usa acentos em UTF-8 | Este |
| `DROP DATABASE IF EXISTS loja;` | Apaga o banco `loja`, se ele já existir | 06 |
| `CREATE DATABASE loja;` | Cria um banco vazio chamado `loja` | 06 |
| `USE loja;` | Diz que os próximos comandos são para o banco `loja` | 06 |
| `CREATE TABLE produto (...);` | Cria a tabela de produtos, com as colunas | 06 |
| `INSERT INTO produto ... VALUES ...;` | Coloca linhas (os produtos) dentro da tabela | 08 |

O `DROP` no começo é de propósito: com ele, rodar o script de novo sempre devolve o banco ao estado inicial. Estragou os dados testando? Rode o `banco.sql` outra vez.

### Lendo um resultado

Uma consulta devolve uma **tabela**, mesmo quando a resposta é um número só. No terminal, o resultado aparece assim:

```text
+----------------+-------+
| nome           | preco |
+----------------+-------+
| Mouse sem fio  | 89.90 |
| Pendrive 64 GB | 49.90 |
+----------------+-------+
2 rows in set (0.00 sec)
```

A primeira linha tem os nomes das **colunas**. Cada linha seguinte é um **registro**. O rodapé diz quantas linhas vieram. No Workbench, a mesma tabela aparece numa grade, e o rodapé vai para o painel Output, com outras palavras. A tabela compara as mensagens mais comuns nos dois:

| Situação | No terminal | No Workbench (painel Output) |
| --- | --- | --- |
| Consulta com resultado | `2 rows in set` | `2 row(s) returned` |
| Consulta sem nenhuma linha | `Empty set` | `0 row(s) returned` |
| Comando que alterou dados | `Query OK, 1 row affected` | `1 row(s) affected` |
| Erro | `ERROR 1146 (42S02): Table 'loja.produtos' doesn't exist` | `Error Code: 1146. Table 'loja.produtos' doesn't exist` |

Uma consulta sem nenhuma linha **não é erro**. "Não existe produto acima de 5 mil reais" é uma resposta válida.

### Acentos e o `SET NAMES`

A primeira linha do script merece uma explicação curta. Texto com acento pode ser gravado de mais de um jeito, e cada jeito é uma **codificação**. O MySQL usa a `utf8mb4`, que entende acentos de qualquer idioma. O problema é o terminal do Windows, que por padrão lê arquivos com outra codificação. Se ele ler o `banco.sql` do jeito errado, o banco grava `Teclado mec├ónico` em vez de `Teclado mecânico`. O `SET NAMES utf8mb4` resolve isso na hora da gravação, e por isso todo `banco.sql` da trilha começa com ele. No Workbench esse problema nem aparece.

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): cria o banco `loja` com uma tabela, `produto`, e seis produtos.
- [consultas.sql](exemplo/consultas.sql): quatro consultas, cada uma com o resultado esperado num comentário logo acima.

No Workbench, abra o `banco.sql` e rode o arquivo inteiro com `Ctrl + Shift + Enter`. Se preferir o terminal:

```bash
mysql --default-character-set=utf8mb4 -u root -p
```

```text
mysql> source C:/TrilhaSQL/modulo-00-preparacao/exemplo/banco.sql
```

Roteiro:

1. Depois de rodar o `banco.sql`, atualize o painel **Schemas** do Workbench e encontre o banco `loja`. Abra-o e ache a tabela `produto`.
2. Abra o `consultas.sql`. Coloque o cursor na primeira consulta e rode só ela, com `Ctrl + Enter`.
3. Compare a grade com o resultado esperado escrito no comentário acima da consulta: mesmas colunas, mesmas linhas, mesmos valores.
4. Faça o mesmo com as outras três consultas, uma de cada vez. A cada uma, leia a linha nova do painel Output.

Não se preocupe ainda com a sintaxe de cada consulta: a partir do módulo 09 elas são explicadas com calma. Aqui o objetivo é ver o ciclo pergunta e resposta funcionando.

Experimente: rode o `banco.sql` inteiro uma segunda vez e veja que tudo funciona de novo. Agora apague a linha `DROP DATABASE IF EXISTS loja;` e rode o arquivo outra vez. O que o painel Output mostra, e por que a primeira execução sem o `DROP` deu certo e esta não? Pense na resposta antes de ir para "Erros comuns" e depois devolva a linha para o lugar.

## Exercícios

1. [EXERCICIO-01-ola-banco.md](exercicios/EXERCICIO-01-ola-banco.md) (fixação): rodar o primeiro banco, acrescentar produtos e conferir as consultas.
2. [EXERCICIO-02-decifrando-mensagens.md](exercicios/EXERCICIO-02-decifrando-mensagens.md) (aplicação): provocar e ler os erros mais comuns de conexão e de consulta.
3. [EXERCICIO-03-lendo-resultados.md](exercicios/EXERCICIO-03-lendo-resultados.md) (desafio): interpretar resultados e mensagens sem rodar nada.

## Auto-avaliação

- [ ] O Workbench abre uma conexão com o meu servidor MySQL
- [ ] Rodei o `banco.sql` e encontrei o banco `loja` e a tabela `produto` no painel Schemas
- [ ] Sei rodar um arquivo inteiro e sei rodar só a consulta onde está o cursor
- [ ] Sei apontar, num resultado, as colunas, as linhas e a mensagem de rodapé
- [ ] Sei explicar a diferença entre o servidor MySQL e o Workbench
- [ ] Sei por que uma consulta que devolve zero linhas não é um erro

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1007. Can't create database 'loja'; database exists` | O banco já existe. Nos scripts da trilha, o `DROP DATABASE IF EXISTS` antes do `CREATE` evita isso |
| `Error Code: 1046. No database selected` | O comando não disse em qual banco trabalhar. Rode o `USE loja;` antes, ou dê dois cliques no banco no painel Schemas |
| `Error Code: 1146. Table 'loja.produtos' doesn't exist` | O nome da tabela está errado (aqui, com um "s" a mais) ou o `banco.sql` ainda não foi rodado |
| `Can't connect to MySQL server on 'localhost:3306' (10061)` | O servidor não está rodando. Abra os Serviços do Windows e inicie o serviço `MySQL84` |
| `Access denied for user 'root'@'localhost' (using password: YES)` | A senha está errada. É a senha escolhida no MySQL Configurator |
| Nomes com caracteres estranhos, como `mec├ónico` | O script foi rodado sem a linha `SET NAMES utf8mb4;`, ou o terminal foi aberto sem `--default-character-set=utf8mb4`. Rode o `banco.sql` de novo do jeito certo |

---

Anterior: [Introdução](../modulo-00-introducao/) | Próximo: [Módulo 01 — Por que um banco de dados](../modulo-01-por-que-banco-de-dados/)
