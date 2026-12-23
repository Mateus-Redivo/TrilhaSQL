# Glossário de Banco de Dados

Termos usados nos módulos, explicados em linguagem simples e com um exemplo mínimo. Use este arquivo como consulta rápida sempre que um nome aparecer e você não lembrar o que significa.

## Índice

Os verbetes estão em ordem alfabética. A marca no fim de cada definição diz em que parte da trilha o termo é apresentado e, quando for o caso, em que módulo ele é aprofundado.

**A**: [ACID](#acid) · [Agregação](#agregação) · [Atributo](#atributo) · [Atributo composto](#atributo-composto) · [Atributo derivado](#atributo-derivado) · [Atributo multivalorado](#atributo-multivalorado) · [Auto-junção](#auto-junção) · [AUTO_INCREMENT](#auto_increment) · [Autocommit](#autocommit) · [Autorrelacionamento](#autorrelacionamento)

**B**: [Backup](#backup) · [Banco de dados](#banco-de-dados) · [Banco não relacional (NoSQL)](#banco-não-relacional-nosql) · [Banco relacional](#banco-relacional)

**C**: [Cardinalidade (de um relacionamento)](#cardinalidade-de-um-relacionamento) · [Cardinalidade (de uma tabela)](#cardinalidade-de-uma-tabela) · [Chave artificial](#chave-artificial) · [Chave candidata](#chave-candidata) · [Chave composta](#chave-composta) · [Chave e valor](#chave-e-valor) · [Chave estrangeira](#chave-estrangeira) · [Chave natural](#chave-natural) · [Chave primária](#chave-primária) · [Cliente](#cliente) · [Codificação (utf8mb4)](#codificação-utf8mb4) · [Código de erro](#código-de-erro) · [Coleção](#coleção) · [Coluna](#coluna) · [Comando](#comando) · [Comando preparado](#comando-preparado) · [Commit e rollback](#commit-e-rollback) · [Consulta](#consulta)

**D**: [Dado calculado](#dado-calculado) · [Dado inválido](#dado-inválido) · [Deadlock](#deadlock) · [Dependência funcional](#dependência-funcional) · [DER (diagrama entidade-relacionamento)](#der-diagrama-entidade-relacionamento) · [DESCRIBE](#describe) · [Documento](#documento) · [Domínio](#domínio)

**E**: [Embutir e referenciar](#embutir-e-referenciar) · [Entidade](#entidade) · [Entidade associativa](#entidade-associativa) · [Entidade fraca](#entidade-fraca) · [Escala vertical e horizontal](#escala-vertical-e-horizontal) · [Esquema](#esquema) · [EXPLAIN](#explain)

**F**: [Forma normal](#forma-normal)

**G**: [Gatilho (trigger)](#gatilho-trigger) · [Grau](#grau)

**I**: [Identificador](#identificador) · [Inconsistência](#inconsistência)

**J**: [JSON](#json) · [Junção (JOIN)](#junção-join)

**L**: [Linha (registro)](#linha-registro) · [Linhas afetadas](#linhas-afetadas)

**M**: [Menor privilégio](#menor-privilégio) · [Minimundo](#minimundo) · [Modelagem](#modelagem) · [Modelo conceitual](#modelo-conceitual) · [Modelo lógico](#modelo-lógico) · [mongosh](#mongosh) · [MySQL](#mysql) · [MySQL Workbench](#mysql-workbench)

**N**: [Normalização](#normalização) · [Notação de Chen](#notação-de-chen) · [Notação pé de galinha](#notação-pé-de-galinha) · [NULL](#null)

**O**: [ObjectId](#objectid) · [Ocorrência](#ocorrência)

**P**: [Papel (role)](#papel-role) · [Participação](#participação) · [Pipeline de agregação](#pipeline-de-agregação) · [Procedimento (stored procedure)](#procedimento-stored-procedure) · [Projeção](#projeção)

**R**: [Redundância](#redundância) · [Relacionamento](#relacionamento) · [Restrição](#restrição)

**S**: [Safe update mode](#safe-update-mode) · [Script](#script) · [Servidor](#servidor) · [SGBD](#sgbd) · [SQL](#sql) · [SQL injection](#sql-injection) · [Subconsulta](#subconsulta) · [Subdocumento](#subdocumento)

**T**: [Tabela](#tabela) · [Tabela associativa](#tabela-associativa) · [Tabela filha e tabela mãe](#tabela-filha-e-tabela-mãe) · [Teorema CAP](#teorema-cap) · [Transação](#transação)

**U**: [Usuário e permissão](#usuário-e-permissão)

**V**: [Validação de esquema](#validação-de-esquema) · [View](#view)

---

## ACID

As quatro garantias de uma transação: atomicidade (tudo ou nada), consistência, isolamento e durabilidade. *(Módulo 14)*

## Agregação

Resumir várias linhas em um valor: contar, somar, tirar a média. No SQL, com funções e `GROUP BY`; no MongoDB, com o pipeline. *(Módulos 11 e 21)*

## Atributo

Uma característica de uma entidade (o nome do cliente, o preço do produto) ou de um relacionamento (a quantidade de um produto num pedido). No diagrama de Chen, é uma elipse. *(Módulo 03)*

## Atributo composto

Um atributo formado por partes que têm sentido sozinhas, como o endereço (cidade e estado). No modelo lógico, cada parte vira uma coluna. *(Módulo 03)*

## Atributo derivado

Um atributo que pode ser calculado a partir de outros, como a idade (da data de nascimento) ou o total do pedido. No diagrama, é uma elipse tracejada; em geral não é guardado. *(Módulo 03)*

## Atributo multivalorado

Um atributo que pode ter vários valores ao mesmo tempo, como os telefones de um aluno. No diagrama, é uma elipse dupla; no modelo lógico, vira uma tabela própria. *(Módulo 03)*

## Auto-junção

A junção de uma tabela com ela mesma, com dois apelidos, como funcionário e gerente. *(Módulo 12)*

## AUTO_INCREMENT

Faz o banco escolher sozinho o próximo número da chave primária quando o `INSERT` não informa o `id`: 1, 2, 3... Um número usado nunca é reaproveitado. *(Módulo 02)*

## Autocommit

O modo em que cada comando é confirmado sozinho. É o padrão do MySQL fora de uma transação. *(Módulo 14)*

## Autorrelacionamento

Um relacionamento de uma entidade com ela mesma, como "categoria é subcategoria de categoria" ou "funcionário supervisiona funcionário". *(Módulo 03)*

## Backup

Cópia dos dados para recuperar depois de uma perda. No MySQL, `mysqldump` gera um script que recria o banco. *(Módulo 16)*

## Banco de dados

Um conjunto de dados organizado para ser guardado, protegido e consultado. Não é o programa: é o conteúdo que o programa (o SGBD) guarda. Um mesmo SGBD cuida de vários bancos, como o `loja` e o `biblioteca`. *(Introdução; módulo 01)*

## Banco não relacional (NoSQL)

Um banco que guarda os dados de outras formas que não tabelas ligadas por chaves: documentos, pares de chave e valor, grafos. "NoSQL" quer dizer "não só SQL". O MongoDB, da Parte 2, é um banco de documentos. *(Introdução; módulo 17)*

## Banco relacional

Um banco que guarda os dados em tabelas que se ligam por chaves. O nome vem de "relação", o termo técnico para tabela. MySQL, PostgreSQL e SQL Server são relacionais. *(Introdução; módulo 01)*

## Cardinalidade (de um relacionamento)

O mínimo e o máximo de ocorrências de uma entidade que se ligam a uma ocorrência da outra, escritos como `(mín,máx)`: um cliente faz `(0,n)` pedidos. Os máximos dos dois lados dão o tipo: 1:1, 1:N ou N:N. *(Módulo 03)*

## Cardinalidade (de uma tabela)

A quantidade de linhas de uma tabela. Muda a cada cadastro. Não confundir com a cardinalidade de um relacionamento, do módulo 03. *(Módulo 02)*

## Chave artificial

Uma chave primária inventada só para identificar, sem significado no mundo real, como o `id` com `AUTO_INCREMENT`. É a escolha mais comum, porque nunca precisa mudar. *(Módulo 02)*

## Chave candidata

Uma coluna (ou combinação) que poderia ser a chave primária, porque nunca se repete. O e-mail do cliente é uma chave candidata; o `id` foi a escolhida. *(Módulo 02)*

## Chave composta

Uma chave primária formada por duas ou mais colunas que só são únicas juntas, como aluno + disciplina + bimestre numa tabela de notas.

```sql
PRIMARY KEY (animal_id, vacina, data_aplicacao)
```

*(Módulo 02)*

## Chave e valor

Um tipo de banco não relacional que funciona como um guarda-volumes: você guarda um valor com uma chave e, depois, entrega a chave e recebe o valor de volta. O Redis é o exemplo mais conhecido. *(Introdução; módulo 17)*

## Chave estrangeira

Uma coluna que guarda o valor da chave primária de outra tabela, ligando as duas. O banco recusa o valor que não existe na tabela mãe (erro 1452) e protege a mãe que ainda tem filhos (erro 1451).

```sql
FOREIGN KEY (categoria_id) REFERENCES categoria (id)
```

*(Introdução; módulo 04)*

## Chave natural

Uma chave primária que já existe no mundo real e já é única, como a sigla de um estado (`PR`). Só serve se for única de verdade e nunca mudar. *(Módulo 02)*

## Chave primária

A coluna que identifica cada linha de uma tabela sem confusão. Ela nunca se repete e não deve mudar, como um número de matrícula. Nome não serve, porque se repete. *(Introdução; módulo 02)*

## Cliente

O programa que conversa com o servidor do banco: você escreve o pedido nele e ele mostra a resposta. O MySQL Workbench e o `mysql` do terminal são clientes. Fechar o cliente não desliga o banco. *(Módulo 00)*

## Codificação (utf8mb4)

A regra que transforma letras em bytes. A `utf8mb4` entende acentos de qualquer idioma e é a padrão do MySQL. Todo script da trilha começa com `SET NAMES utf8mb4;` para o texto com acento ser gravado do jeito certo, mesmo pelo terminal do Windows. *(Módulo 00)*

## Código de erro

O número que começa toda mensagem de erro do MySQL, seguido de uma frase em inglês. Serve para buscar ajuda. `1146` é tabela que não existe, `1064` é erro de sintaxe, `1452` é chave estrangeira apontando para o nada. *(Módulo 00)*

## Coleção

No MongoDB, o conjunto de documentos, o parente da tabela. Nasce quando o primeiro documento é gravado. *(Módulo 18)*

## Coluna

Uma informação que todas as linhas de uma tabela têm, como o nome ou o preço. Cada coluna guarda sempre o mesmo tipo de dado. Também chamada de campo ou atributo. *(Introdução; módulo 02)*

## Comando

Uma frase completa em SQL, que termina com ponto e vírgula. `SELECT * FROM produto;` é um comando. *(Módulo 00)*

## Comando preparado

Um comando enviado com `?` no lugar dos valores, que vão separados. Impede a SQL injection. *(Módulo 16)*

## Commit e rollback

`COMMIT` confirma as mudanças de uma transação; `ROLLBACK` as descarta. *(Módulo 14)*

## Consulta

Um comando que pede dados ao banco e devolve uma tabela como resposta, mesmo quando a resposta é um número só ou nenhuma linha. Começa com `SELECT`. *(Introdução; módulo 09)*

## Dado calculado

Um valor que pode ser obtido a partir de outros, como o total de uma venda (preço vezes quantidade). Guardar um dado calculado abre a porta para ele discordar do cálculo; por isso, em geral, ele é calculado na hora da consulta. *(Módulo 01)*

## Dado inválido

Um valor que não faz sentido para a coluna: 31 de fevereiro, preço escrito por extenso, quantidade negativa. Uma planilha aceita; um banco com as regras certas recusa. *(Módulo 01)*

## Deadlock

Duas transações esperando uma pela outra. O banco derruba uma delas. *(Módulo 14)*

## Dependência funcional

Quando o valor de uma coluna determina o de outra: o `id` do produto determina o nome. *(Módulo 05)*

## DER (diagrama entidade-relacionamento)

O desenho do modelo de dados. No conceitual, a trilha usa a notação de Chen (retângulos, losangos e elipses); no lógico, o pé de galinha. *(Módulo 03)*

## DESCRIBE

Comando que mostra a estrutura de uma tabela: uma linha por coluna, com o tipo, se aceita `NULL` e se é chave (`PRI`).

```sql
DESCRIBE produto;
```

*(Módulo 02)*

## Documento

A forma como bancos como o MongoDB guardam cada registro: uma ficha com campos e valores, parecida com um objeto, em que cada ficha pode ter campos diferentes das outras. *(Introdução; módulo 18)*

## Domínio

O conjunto de valores que uma coluna aceita, definido pelo tipo dela: `DECIMAL(10,2)` aceita números com duas casas, `CHAR(2)` aceita exatamente dois caracteres. *(Módulo 02)*

## Embutir e referenciar

As duas formas de relacionar documentos: guardar um dentro do outro, ou guardar o `_id` e buscar depois. *(Módulo 20)*

## Entidade

Um tipo de coisa que o sistema precisa guardar, com várias ocorrências: Cliente, Produto, Pedido. No diagrama de Chen, é um retângulo. *(Módulo 03)*

## Entidade associativa

Um relacionamento que ganha vida de entidade, com atributos e ligações próprias, como o item de um pedido. *(Módulo 03)*

## Entidade fraca

Uma entidade que só existe e só se identifica junto de outra, como a parcela de um empréstimo. *(Módulo 03)*

## Escala vertical e horizontal

Vertical é um servidor mais forte; horizontal é dividir os dados entre vários. *(Módulo 17)*

## Esquema

A estrutura de um banco ou de uma tabela: quais colunas existem e de que tipo. É o formulário em branco; o conteúdo são as fichas preenchidas. *(Módulo 02)*

## EXPLAIN

Comando que mostra como o banco vai executar uma consulta: que índice usa e quantas linhas espera ler. *(Módulo 15)*

## Forma normal

Um degrau de organização das tabelas (1FN, 2FN, 3FN), cada um eliminando um tipo de repetição. *(Módulo 05)*

## Gatilho (trigger)

Código que o banco executa sozinho quando uma tabela é inserida, alterada ou apagada. *(Módulo 14b)*

## Grau

A quantidade de colunas de uma tabela. Só muda quando a estrutura muda. *(Módulo 02)*

## Identificador

O atributo (ou conjunto de atributos) que distingue uma ocorrência de todas as outras no modelo conceitual, como o e-mail do cliente. Marcado com ● ou sublinhado. *(Módulo 03)*

## Inconsistência

Quando duas cópias da mesma informação discordam: a cidade da mesma cliente escrita `Maringá` numa linha e `Maringa` em outra. É a consequência mais comum da redundância. *(Módulo 01)*

## JSON

Um formato de texto para dados com campos e listas. O MySQL tem um tipo `JSON`; o MongoDB guarda documentos parecidos. *(Módulos 17 e 22)*

## Junção (JOIN)

Combinar linhas de duas tabelas por uma condição, normalmente chave estrangeira igual à primária. *(Módulo 12)*

## Linha (registro)

Um item de uma tabela, com um valor para cada coluna: um produto, um aluno, uma venda. Também chamada de registro ou tupla. *(Introdução; módulo 02)*

## Linhas afetadas

O número que o banco devolve depois de um comando que altera dados (`Query OK, 1 row affected`). Zero linhas afetadas não é erro: quer dizer que o comando não encontrou nada para alterar. *(Módulo 00)*

## Menor privilégio

Dar a cada usuário só as permissões que o trabalho dele exige. *(Módulo 16)*

## Minimundo

O texto que descreve a parte do mundo que o sistema vai controlar. É o ponto de partida da modelagem. *(Módulo 03)*

## Modelagem

O desenho dos dados antes de criar as tabelas: quais "coisas" o sistema guarda, o que cada uma tem e como elas se ligam. É a planta da casa antes da obra. *(Introdução; módulo 03)*

## Modelo conceitual

O desenho de alto nível dos dados: entidades, atributos e relacionamentos, sem pensar em tabelas nem em SGBD. Qualquer pessoa consegue ler. *(Módulo 03)*

## Modelo lógico

A tradução do modelo conceitual em tabelas, colunas e chaves, ainda sem os detalhes de um SGBD específico. Desenhado em pé de galinha. *(Módulo 04)*

## mongosh

O terminal do MongoDB, onde se escrevem os comandos. *(Módulo 18)*

## MySQL

O SGBD relacional usado na Parte 1 da trilha, na versão 8.4 LTS. Roda como um serviço do Windows, em segundo plano, na porta `3306`. *(Módulo 00)*

## MySQL Workbench

O cliente gráfico do MySQL: uma janela para escrever SQL, rodar scripts e ver os resultados numa grade. `Ctrl + Shift + Enter` roda o arquivo inteiro; `Ctrl + Enter` roda só o comando onde está o cursor. *(Módulo 00)*

## Normalização

Organizar as tabelas para que cada informação fique num lugar só, eliminando a redundância e as inconsistências que vêm com ela. *(Introdução; módulo 05)*

## Notação de Chen

A notação clássica do diagrama entidade-relacionamento: entidade em retângulo, relacionamento em losango, atributo em elipse, cardinalidade `(mín,máx)` nas linhas. *(Módulo 03)*

## Notação pé de galinha

A notação do modelo lógico: tabelas ligadas por linhas cujas pontas dizem o mínimo e o máximo de cada lado (`||` exatamente um, `o|` zero ou um, `|{` um ou muitos, `o{` zero ou muitos). É a que o MySQL Workbench desenha. *(Módulo 04)*

## NULL

A ausência de valor: "não sei" ou "não se aplica". Não é zero nem texto vazio. Qualquer comparação com `NULL` dá "não sei", por isso `= NULL` nunca encontra nada; o certo é `IS NULL`. *(Módulo 02)*

## ObjectId

O identificador que o MongoDB cria para o campo `_id` quando você não informa um. *(Módulo 18)*

## Ocorrência

Um exemplar de uma entidade: o Teclado mecânico é uma ocorrência da entidade Produto. *(Módulo 03)*

## Papel (role)

Um conjunto de permissões com nome, concedido a vários usuários. *(Módulo 16)*

## Participação

Se uma entidade é obrigada a participar de um relacionamento: mínimo 1 é obrigatória, mínimo 0 é opcional. Um pedido precisa de um cliente (obrigatória); um cliente pode não ter pedidos (opcional). *(Módulo 03)*

## Pipeline de agregação

A sequência de estágios (`$match`, `$group`, `$sort`...) pela qual os documentos passam no MongoDB. *(Módulo 21)*

## Procedimento (stored procedure)

Um roteiro de comandos guardado no banco, com nome e parâmetros, executado com `CALL`. *(Módulo 14b)*

## Projeção

A escolha dos campos ou colunas que uma consulta devolve. *(Módulos 09 e 18)*

## Redundância

O mesmo dado guardado em vários lugares, como o e-mail da cliente repetido em cada compra dela. Toda mudança precisa ser feita em todas as cópias, e uma cópia esquecida vira inconsistência. *(Módulo 01)*

## Relacionamento

Uma ligação entre entidades, como "cliente faz pedido". No diagrama de Chen, é um losango, e pode ter atributos próprios. *(Introdução; módulo 03)*

## Restrição

Uma regra declarada no banco que ele confere antes de gravar qualquer dado: preço positivo, e-mail que não se repete, venda que aponta para um cliente existente. O banco só recusa o que alguma restrição proíbe.

```sql
CONSTRAINT quantidade_positiva CHECK (quantidade > 0)
```

*(Módulo 01; módulo 07)*

## Safe update mode

Proteção do Workbench que recusa `UPDATE` e `DELETE` sem uma chave no `WHERE`. *(Guia do aluno; módulo 08)*

## Script

Um arquivo de texto, com extensão `.sql`, cheio de comandos SQL em sequência. Os `banco.sql` da trilha são scripts que apagam e recriam o banco de cada módulo. *(Módulo 00)*

## Servidor

O programa que guarda os dados e responde aos pedidos, sem janela, esperando conexões numa porta. No MySQL, é o serviço `MySQL84` do Windows. *(Módulo 00)*

## SGBD

Sistema gerenciador de banco de dados: o programa que guarda os dados, confere as regras e responde às consultas, como uma bibliotecária cuida do acervo. O MySQL e o MongoDB são SGBDs. *(Introdução; módulo 01)*

## SQL

*Structured Query Language*, a língua usada para conversar com bancos relacionais: criar tabelas, gravar, alterar, apagar e consultar dados. É quase a mesma em todos os SGBDs relacionais. *(Introdução; módulo 00)*

## SQL injection

Ataque em que o texto digitado por alguém vira parte do comando SQL. *(Módulo 16)*

## Subconsulta

Uma consulta dentro de outra. *(Módulo 13)*

## Subdocumento

Um documento guardado dentro de um campo de outro documento. *(Módulo 19)*

## Tabela

A forma como um banco relacional guarda dados: linhas com as mesmas colunas, como uma lista de chamada. Um banco costuma ter várias tabelas ligadas entre si. *(Introdução; módulo 02)*

## Tabela associativa

A tabela que representa um relacionamento N:N: tem as chaves estrangeiras dos dois lados (juntas, a chave primária) e os atributos do relacionamento, como a `item_pedido`. *(Módulo 04)*

## Tabela filha e tabela mãe

Numa chave estrangeira, a filha é a tabela que aponta (`produto`) e a mãe é a apontada (`categoria`). O erro 1452 fala da linha filha (child row); o 1451, da mãe (parent row). *(Módulo 04)*

## Teorema CAP

Quando a rede entre servidores falha, é preciso escolher entre responder sempre e responder só com certeza. *(Módulo 17)*

## Transação

Um grupo de operações que acontece por inteiro ou não acontece, como um Pix: o dinheiro sai de uma conta e entra na outra, ou nada muda. *(Introdução; módulo 14)*

## Usuário e permissão

Cada pessoa ou programa que acessa o banco entra com um usuário, e cada usuário tem permissões: só consultar, alterar dados, criar tabelas. É o crachá que abre só algumas portas. *(Introdução; módulo 16)*

## Validação de esquema

Regras (`$jsonSchema`) que o MongoDB confere ao gravar numa coleção. *(Módulo 20)*

## View

Uma consulta salva com nome, usada como se fosse uma tabela. Não guarda dados. *(Módulo 13)*
