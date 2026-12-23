# Introdução — A trilha em linguagem simples

Tabela, chave primária, chave estrangeira, SQL, JOIN, transação, índice, documento: a trilha usa muitas palavras técnicas, e cada módulo explica as suas na hora certa. Mas é mais fácil aprender uma palavra nova quando você já sabe, por alto, o que ela quer dizer. Esta introdução conta a trilha inteira como uma história do dia a dia, com uma analogia para cada ideia, antes de qualquer instalação. Leia com calma e volte aqui sempre que um termo dos módulos parecer estranho.

## Objetivos de aprendizagem

Ao final desta introdução você será capaz de:

- [ ] Explicar com suas palavras o que é um banco de dados, um SGBD e o SQL
- [ ] Reconhecer tabela, linha, coluna, chave primária e chave estrangeira num exemplo do dia a dia
- [ ] Transformar um pedido falado ("os alunos do 2A em ordem alfabética") nas partes de uma consulta
- [ ] Dizer, com uma analogia, a diferença entre um banco relacional e um não relacional

## Pré-requisitos

Nenhum além da vontade de ler. Você não precisa saber programar nem instalar nada para esta parte.

## Conceito

### A história inteira numa biblioteca

Imagine a biblioteca da escola. Os livros ficam nas estantes, organizados. Você não entra lá e revira tudo: vai ao balcão e pede à bibliotecária. Ela sabe onde cada livro está, confere se você pode levar e anota o empréstimo numa ficha. Se o livro não existe, ela avisa. Se você pede algo que não faz sentido, ela recusa.

Guarde essa cena: quase tudo o que a trilha ensina cabe nela. O diagrama liga cada parte da biblioteca à peça que ela representa.

```mermaid
flowchart LR
    Voce["Você, no balcão<br>(quem pergunta: você no Workbench, um site, um app)"] -- "pedido<br>(o SQL)" --> Bib["Bibliotecária<br>(o SGBD: o MySQL)"]
    Bib -- "procura e confere as regras" --> Acervo[("Estantes e fichas<br>(o BANCO DE DADOS)")]
    Acervo --> Bib
    Bib -- "resposta: os livros, ou um aviso" --> Voce
```

Repare que você nunca mexe nas estantes. Todo pedido passa pela bibliotecária, e é por isso que o acervo continua organizado mesmo com a escola inteira pegando livros.

| Na biblioteca | Na trilha | Onde você aprende |
| --- | --- | --- |
| O acervo, organizado nas estantes | O **banco de dados** | Módulo 01 |
| A bibliotecária | O **SGBD** (sistema gerenciador de banco de dados), como o MySQL | Módulos 00 e 01 |
| O pedido que você faz no balcão | Uma **consulta** em **SQL** | Módulos 09 a 13 |
| O fichário de alunos | Uma **tabela** | Módulo 02 |
| O número de matrícula na ficha | A **chave primária** | Módulo 02 |
| A ficha de empréstimo, que anota a matrícula do aluno | A **chave estrangeira** | Módulo 04 |
| As regras da biblioteca ("no máximo 3 livros") | As **restrições** | Módulo 07 |
| O índice no fim de um livro | O **índice** do banco | Módulo 15 |
| O crachá que abre só algumas portas | Os **usuários e permissões** | Módulo 16 |

### Tabela, linha e coluna: a lista de chamada

Pense na lista de chamada da sua turma. Cada **linha** é um aluno. Cada **coluna** é uma informação sobre ele: número, nome, data de nascimento. Todas as linhas têm as mesmas colunas, e cada coluna guarda sempre o mesmo tipo de coisa: na coluna da data, só datas.

Isso é uma **tabela**, a forma como um banco relacional guarda dados:

| matricula | nome | turma | nascimento |
| --- | --- | --- | --- |
| 1021 | Ana Souza | 2A | 2009-03-14 |
| 1022 | Bruno Lima | 2A | 2008-11-02 |
| 1035 | Carla Mendes | 2B | 2009-07-21 |

| Na lista de chamada | No banco | Nome técnico que você vai ver |
| --- | --- | --- |
| A lista inteira | Uma tabela | tabela, ou relação |
| Um aluno | Uma linha | registro, ou tupla |
| Uma informação (o nome) | Uma coluna | campo, ou atributo |

Um banco de dados costuma ter várias tabelas: uma de alunos, uma de livros, uma de empréstimos. É parecido com uma pasta de trabalho com várias abas de planilha, só que com regras que a planilha não tem.

### Chave primária: o número de matrícula

Na sua escola podem existir dois alunos chamados "Pedro Henrique". Como a secretaria sabe de qual deles é a nota? Pelo **número de matrícula**: ele nunca se repete e nunca muda. No banco, a coluna que identifica cada linha sem confusão se chama **chave primária**. Na tabela acima, é a `matricula`.

Nome não serve como chave, porque se repete. Telefone também não, porque muda. A chave precisa ser única e estável, como o número de um documento.

### Chave estrangeira e relacionamento: a ficha de empréstimo

Quando você pega um livro, a bibliotecária não copia o seu nome, a sua turma e a sua data de nascimento na ficha. Ela anota só o seu **número de matrícula** e o número do livro. Com o número, ela encontra todo o resto no fichário de alunos.

| ficha | matricula | livro | data |
| --- | --- | --- | --- |
| 1 | 1021 | 7 | 2026-08-03 |
| 2 | 1035 | 7 | 2026-08-10 |
| 3 | 1021 | 12 | 2026-08-11 |

A coluna `matricula` desta tabela aponta para a chave primária da tabela de alunos. Uma coluna que aponta para a chave de outra tabela se chama **chave estrangeira**. É ela que liga as tabelas, e essa ligação se chama **relacionamento**. Por isso o nome "banco **relacional**".

A chave estrangeira também protege: a bibliotecária não aceita uma ficha com a matrícula 9999 se nenhum aluno tem esse número.

### Modelagem: a planta antes da casa

Ninguém constrói uma casa levantando paredes ao acaso e vendo no que dá. Primeiro vem a planta: quantos quartos, onde fica a cozinha, o que fica ao lado do quê. Com banco de dados é igual. Antes de criar qualquer tabela, você desenha quais "coisas" o sistema guarda (alunos, livros, empréstimos), o que cada uma tem e como elas se ligam. Esse desenho se chama **modelagem**, e é assunto dos módulos 03 e 04.

### Normalização: não anotar o endereço em cada compra

Pense no caderno de fiado de uma mercearia. Se o dono anotar o endereço do cliente em cada compra, no dia em que o cliente se mudar ele vai ter cinquenta endereços para corrigir, e vai esquecer algum. O certo é ter uma página por cliente, com o endereço uma vez só, e em cada compra anotar só quem comprou. Organizar as tabelas para que cada informação fique num lugar só se chama **normalização** (módulo 05).

**Regra de ouro: cada informação mora num lugar só. Todo o resto aponta para ela.**

### SQL: o pedido no balcão

O **SQL** é a língua que o SGBD entende. Ele foi pensado para parecer um pedido falado, em inglês. Veja como um pedido no balcão vira as partes de uma consulta:

| Parte do pedido falado | Parte do SQL | O que faz |
| --- | --- | --- |
| "Quero o nome e a turma..." | `SELECT nome, turma` | Escolhe as colunas |
| "...dos alunos..." | `FROM aluno` | Escolhe a tabela |
| "...só os do 2A..." | `WHERE turma = '2A'` | Filtra as linhas |
| "...em ordem alfabética." | `ORDER BY nome` | Ordena o resultado |
| "Quantos alunos tem cada turma?" | `COUNT(*)` ... `GROUP BY turma` | Conta por grupo |
| "Quais alunos pegaram quais livros?" | `JOIN` | Junta duas tabelas pela chave |

Juntando as quatro primeiras linhas: `SELECT nome, turma FROM aluno WHERE turma = '2A' ORDER BY nome;`. Você não precisa decorar nada agora; cada parte tem o seu módulo, a partir do 09.

O SQL também serve para criar tabelas, colocar dados, alterar e apagar. Pense nos verbos de uma agenda de contatos:

| Na agenda do celular | No SQL | Módulo |
| --- | --- | --- |
| Criar a agenda e escolher os campos | `CREATE TABLE` | 06 |
| Adicionar um contato | `INSERT` | 08 |
| Corrigir o telefone de um contato | `UPDATE` | 08 |
| Apagar um contato | `DELETE` | 08 |
| Procurar contatos | `SELECT` | 09 |

### Transação: o Pix que sai e chega, ou nada

Quando você faz um Pix, duas coisas precisam acontecer: o dinheiro sai da sua conta e entra na conta de quem recebe. Se a primeira acontecesse e a segunda não, o dinheiro sumiria. O banco garante que as duas acontecem juntas ou nenhuma acontece. Um grupo de operações que é "tudo ou nada" se chama **transação** (módulo 14).

### Índice: o índice remissivo do livro

Para achar a palavra "fotossíntese" num livro de biologia de 400 páginas, você não lê página por página: vai ao índice remissivo no fim, que diz "fotossíntese, página 212". Um **índice** no banco faz o mesmo: deixa as buscas por uma coluna muito mais rápidas. Mas cada livro novo precisa atualizar o índice, então índice demais também atrapalha (módulo 15).

### Usuários e permissões: o crachá

Na escola, o crachá do professor abre a sala dos professores, e o do aluno não. No banco, cada **usuário** tem **permissões**: um pode só consultar, outro pode alterar, e só o administrador pode apagar tabelas (módulo 16).

### Não relacional: o fichário, a pasta de receitas e o guarda-volumes

Até aqui, tudo foi tabela. Mas nem todo dado cabe bem numa tabela. Pense num caderno de receitas: uma receita tem ingredientes e modo de preparo, outra tem também "dica da vovó", outra tem uma lista de variações. Cada ficha tem campos diferentes. Forçar todas numa mesma tabela deixaria um monte de colunas vazias.

Os bancos **não relacionais** (também chamados de **NoSQL**) guardam dados de outras formas. A trilha estuda a principal delas, a de **documentos**, na Parte 2:

| Tipo | Analogia | Exemplo de SGBD | Onde aparece |
| --- | --- | --- | --- |
| Relacional (tabelas) | Um fichário em que todas as fichas têm os mesmos campos | MySQL | Parte 1 |
| Documentos | Uma pasta de receitas: cada ficha tem os campos que precisar | MongoDB | Parte 2 (módulos 17 a 22) |
| Chave e valor | O guarda-volumes: você entrega a ficha número 42 e recebe a sua mochila | Redis | Módulo 17 |

Nenhum tipo é melhor em tudo. O fichário garante que toda ficha está completa e confere; a pasta de receitas aceita qualquer formato, mas confia em você para manter a ordem. Escolher entre eles é o assunto do módulo 22.

## Exemplo guiado

Esta introdução não tem nada para instalar, mas dá para montar um banco de dados agora, com papel e caneta (ou numa planilha).

1. Pense em cinco amigos e na música favorita de cada um. Escreva uma **tabela** `amigo` com as colunas `numero`, `nome` e `cidade`. Dê um número diferente a cada amigo: essa é a **chave primária**.
2. Escreva uma segunda tabela, `musica`, com as colunas `numero`, `titulo` e `artista`.
3. Agora a ligação: uma terceira tabela, `favorita`, com as colunas `numero_do_amigo` e `numero_da_musica`. Cada linha diz "o amigo 3 gosta da música 2". As duas colunas são **chaves estrangeiras**.
4. Responda olhando só para as suas tabelas: quais amigos gostam de um artista escolhido por você? Repare no caminho que o seu olho fez: do artista para o número da música, da música para a tabela `favorita`, da `favorita` para o nome do amigo. É exatamente o caminho de um `JOIN`.

Experimente: abra a agenda de contatos do seu celular. Ela é uma tabela? Quais são as colunas? O que acontece se você tiver dois contatos chamados "Mãe"? O celular usa o nome como chave primária, ou alguma outra coisa? Pense na resposta antes de ler "Erros comuns".

## Exercícios

1. [EXERCICIO-01-a-biblioteca.md](exercicios/EXERCICIO-01-a-biblioteca.md) (fixação): ligar cada parte da biblioteca à peça do banco de dados.
2. [EXERCICIO-02-traduzindo-pedidos.md](exercicios/EXERCICIO-02-traduzindo-pedidos.md) (aplicação): transformar pedidos falados nas partes de uma consulta.
3. [EXERCICIO-03-sua-propria-analogia.md](exercicios/EXERCICIO-03-sua-propria-analogia.md) (desafio): explicar tabelas, chaves e bancos não relacionais para alguém de fora, com uma analogia sua.

## Auto-avaliação

- [ ] Sei explicar a diferença entre banco de dados, SGBD e SQL com a analogia da biblioteca
- [ ] Sei apontar linhas, colunas e a chave primária numa tabela do dia a dia
- [ ] Sei explicar por que a ficha de empréstimo guarda a matrícula e não o nome do aluno
- [ ] Sei dividir um pedido falado em colunas, tabela, filtro e ordem
- [ ] Sei dar um exemplo de dado que cabe mal numa tabela
- [ ] Montei as três tabelas do exemplo guiado e respondi à pergunta do passo 4

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| "O nome serve como chave primária" | Nomes se repetem ("Pedro Henrique", "Mãe"). A chave precisa ser única e não mudar, como um número de matrícula |
| "Banco de dados é uma planilha grande" | A tabela parece uma planilha, mas o banco tem regras: tipos de dado, chaves, recusa de dados inválidos, várias pessoas usando ao mesmo tempo sem cópias |
| "SQL é uma linguagem de programação como as outras" | O SQL é uma língua de pedidos: você diz **o que** quer, e o SGBD decide **como** buscar |
| "NoSQL quer dizer que não tem SQL nenhum, então é mais fácil" | NoSQL quer dizer "não só tabelas". O MongoDB tem a sua própria linguagem de consulta, e as regras de organização passam a ser responsabilidade sua |
| "Copiar o nome do aluno na ficha de empréstimo é mais prático" | É prático até o aluno mudar de nome ou de turma. Aí as cópias discordam, como no caderno de fiado |

---

Próximo: [Módulo 00 — Preparação do ambiente](../modulo-00-preparacao/)
