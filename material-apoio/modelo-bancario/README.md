# Modelo de referência: a FlexEmpresta

Este é um projeto de modelagem completo, do texto do cliente até o banco funcionando, feito com as mesmas notações e regras da trilha. É maior que os exemplos dos módulos, de propósito: ele mostra como os três níveis ficam num sistema com nove tabelas, entidades fracas, uma entidade associativa e uma dependência circular. Use-o como consulta. Nenhum exercício pede que você o reproduza inteiro. Os exercícios 03 dos módulos 03, 04 e 06 trabalham com um pedaço dele: cliente, conta, empréstimo e pagamento.

| Arquivo | Nível | O que tem |
| --- | --- | --- |
| Este README | Os três | O minimundo, os diagramas e as decisões de cada passo |
| [flexempresta-conceitual.drawio](flexempresta-conceitual.drawio) | Conceitual | O diagrama de Chen completo, com todos os atributos |
| [flexempresta-logico.drawio](flexempresta-logico.drawio) | Lógico | As nove tabelas em pé de galinha, com (mín,máx) e os dois nomes em cada ligação |
| [flexempresta-fisico.drawio](flexempresta-fisico.drawio) | Físico | As mesmas tabelas com tipos do MySQL, `NOT NULL`, `UNIQUE`, `DEFAULT` e `CHECK` |
| [flexempresta.sql](flexempresta.sql) | Físico | O `CREATE TABLE` de tudo, com restrições e dados de exemplo |
| [consultas.sql](consultas.sql) | Físico | Quatro consultas de leitura e seis comandos que o banco recusa |

Para abrir os `.drawio`: no draw.io, **Arquivo > Abrir de > Dispositivo**. Para rodar os `.sql`: primeiro o `flexempresta.sql` inteiro, depois os blocos do `consultas.sql`. Os arquivos usam comandos de vários módulos da trilha (restrições, JOINs, agregação). Se algum ainda não for familiar, leia o comentário que vem antes dele e volte ao arquivo quando chegar ao módulo correspondente.

## O minimundo

> A FlexEmpresta é uma financeira que abre contas e concede empréstimos.
>
> Os **colaboradores** são cadastrados com CPF, nome, telefone, e-mail, cargo e salário. Cada colaborador trabalha em um **departamento**, que tem um número e um nome. Um departamento só existe se tiver pelo menos dois colaboradores, e cada departamento é gerenciado por um dos colaboradores. Um colaborador gerencia no máximo um departamento.
>
> Cada **cliente** é atendido por um colaborador, que é o seu gerente de relacionamento. Do cliente, a financeira guarda CPF, nome, e-mail, data de nascimento, endereço (rua, bairro, cidade, estado e CEP) e quantos telefones ele quiser informar.
>
> Antes de conceder crédito, a financeira consulta o **score de crédito** do cliente num birô (Serasa, Boa Vista...). Cada consulta registra a data, o birô consultado, a pontuação (de 0 a 1000) e, às vezes, uma justificativa. Todo cliente passa por pelo menos uma consulta no cadastro.
>
> O cliente pode contratar **empréstimos**: pessoal, consignado, de veículo ou imobiliário, com um valor, um prazo em meses, uma data de início e uma situação (pendente, ativo, quitado ou inadimplente). A financeira não faz dois empréstimos para o mesmo cliente no mesmo dia. Cada **pagamento** de um empréstimo quita uma parcela: guarda o número da parcela, a data, o valor e se foi pago em dia ou com atraso.
>
> Todo cliente tem pelo menos uma **conta**, corrente ou poupança, com número, data de abertura e saldo. Uma conta pode ser conjunta: vários clientes são titulares dela, e a financeira precisa saber quem é o titular principal, quem é cotitular e desde quando.

## Nível 1: o modelo conceitual

Primeiro, a visão geral: entidades e relacionamentos, sem atributos. Cada relacionamento tem um nome para cada sentido de leitura: "o colaborador **atende** o cliente / o cliente **é atendido por** o colaborador". Logo depois, o mesmo modelo em três partes, com todos os atributos. O desenho inteiro, numa folha só, está no [flexempresta-conceitual.drawio](flexempresta-conceitual.drawio).

```mermaid
flowchart LR
    DEP[Departamento] ---|"(1,1)"| CONTEM{"contém /<br>pertence a"}
    CONTEM ---|"(2,n)"| COL[Colaborador]
    COL ---|"(1,1)"| GER{"gerencia /<br>é gerenciado por"}
    GER ---|"(0,1)"| DEP
    COL ---|"(1,1)"| ATENDE{"atende /<br>é atendido por"}
    ATENDE ---|"(0,n)"| CLI[Cliente]
    CLI ---|"(1,1)"| POSSUI{"possui /<br>pertence a"}
    POSSUI ===|"(1,n)"| SCO[["Score de crédito"]]
    CLI ---|"(1,1)"| CONTRATA{"contrata /<br>é contratado por"}
    CONTRATA ===|"(0,n)"| EMP[["Empréstimo"]]
    EMP ---|"(1,1)"| PAGA{"é pago por /<br>paga"}
    PAGA ===|"(0,n)"| PAG[["Pagamento"]]
    CLI ---|"(1,n)"| TIT
    subgraph TIT ["Titularidade"]
        TITR{"é titular de /<br>tem como titular"}
    end
    TIT ---|"(1,n)"| CON[Conta]
```

Três símbolos deste diagrama não aparecem nos exemplos da loja:

| No draw.io | No Mermaid acima | Significa |
| --- | --- | --- |
| Retângulo duplo | Retângulo com barras nas laterais | **Entidade fraca**: só é identificada junto com a entidade de que depende |
| Losango duplo, ligado por linha dupla | Linha grossa | O relacionamento que identifica a entidade fraca |
| Losango dentro de um retângulo | Losango dentro de uma caixa com nome | **Entidade associativa**: um relacionamento N:N tratado como entidade |

### As entidades e seus atributos

● marca o identificador; ◐ marca o **identificador parcial** de uma entidade fraca, que no draw.io aparece com sublinhado tracejado.

| Entidade | Atributos |
| --- | --- |
| Departamento | ● número, nome |
| Colaborador | ● CPF, nome, telefone, e-mail, cargo, salário |
| Cliente | ● CPF, nome, e-mail, data de nascimento, idade (derivado), telefones (multivalorado), endereço (composto: rua, bairro, cidade, estado, CEP) |
| Score de crédito (fraca) | ◐ data da consulta, ◐ fonte, pontuação, justificativa |
| Empréstimo (fraca) | ◐ data de início, tipo, valor, prazo em meses, status |
| Pagamento (fraca) | ◐ número da parcela, data do pagamento, valor, status |
| Conta | ● número, tipo, data de abertura, saldo |
| Titularidade (associativa) | tipo (titular ou cotitular), desde |

### O modelo em três partes, com todos os atributos

**Departamento e colaborador.** Duas entidades ligadas por dois relacionamentos diferentes.

```mermaid
flowchart LR
    DEP[Departamento] ---|"(1,1)"| CONTEM{"contém /<br>pertence a"}
    CONTEM ---|"(2,n)"| COL[Colaborador]
    COL ---|"(1,1)"| GER{"gerencia /<br>é gerenciado por"}
    GER ---|"(0,1)"| DEP
    DEP --- D1(["● número"])
    DEP --- D2(["○ nome"])
    COL --- C1(["● CPF"])
    COL --- C2(["○ nome"])
    COL --- C3(["○ telefone"])
    COL --- C4(["○ e-mail"])
    COL --- C5(["○ cargo"])
    COL --- C6(["○ salário"])
```

**Cliente, score, empréstimo e pagamento.** O cliente tem um atributo composto, um multivalorado e um derivado; as três entidades fracas dependem dele, direta ou indiretamente.

```mermaid
flowchart LR
    CLI[Cliente] --- A1(["● CPF"])
    CLI --- A2(["○ nome"])
    CLI --- A3(["○ e-mail"])
    CLI --- A4(["○ data de nascimento"])
    CLI --- A5(["○ idade (derivado)"])
    CLI --- A6(["○ telefones (multivalorado)"])
    CLI --- END(["○ endereço"])
    END --- E1(["○ rua"])
    END --- E2(["○ bairro"])
    END --- E3(["○ cidade"])
    END --- E4(["○ estado"])
    END --- E5(["○ CEP"])
    CLI ---|"(1,1)"| POSSUI{"possui /<br>pertence a"}
    POSSUI ===|"(1,n)"| SCO[["Score de crédito"]]
    SCO --- S1(["◐ data da consulta"])
    SCO --- S2(["◐ fonte"])
    SCO --- S3(["○ pontuação"])
    SCO --- S4(["○ justificativa"])
    CLI ---|"(1,1)"| CONTRATA{"contrata /<br>é contratado por"}
    CONTRATA ===|"(0,n)"| EMP[["Empréstimo"]]
    EMP --- M1(["◐ data de início"])
    EMP --- M2(["○ tipo"])
    EMP --- M3(["○ valor"])
    EMP --- M4(["○ prazo (meses)"])
    EMP --- M5(["○ status"])
    EMP ---|"(1,1)"| PAGA{"é pago por /<br>paga"}
    PAGA ===|"(0,n)"| PAG[["Pagamento"]]
    PAG --- P1(["◐ nº da parcela"])
    PAG --- P2(["○ data do pagamento"])
    PAG --- P3(["○ valor"])
    PAG --- P4(["○ status"])
```

**Cliente, titularidade e conta.** A entidade associativa tem atributos próprios, que não são do cliente nem da conta.

```mermaid
flowchart LR
    CLI[Cliente] --- A1(["● CPF"])
    CLI ---|"(1,n)"| TIT
    subgraph TIT ["Titularidade"]
        TITR{"é titular de /<br>tem como titular"}
    end
    TIT --- T1(["○ tipo (titular ou cotitular)"])
    TIT --- T2(["○ desde"])
    TIT ---|"(1,n)"| CON[Conta]
    CON --- K1(["● número"])
    CON --- K2(["○ tipo"])
    CON --- K3(["○ data de abertura"])
    CON --- K4(["○ saldo"])
```

### Por que três entidades fracas

A pergunta que decide é: **esta coisa pode ser identificada sem a entidade de que ela depende?**

| Entidade | Identificada sozinha? | Com o dono |
| --- | --- | --- |
| Pagamento | Não: "a parcela 3" existe em quase todo empréstimo | A parcela 3 **do empréstimo da Carla de 04/05/2026** |
| Empréstimo | Não: "o empréstimo de 04/05/2026" pode ser de qualquer cliente | O empréstimo **da Carla** de 04/05/2026 |
| Score de crédito | Não: "a consulta de 02/05/2026 na Serasa" vale para vários clientes | A consulta **da Carla** de 02/05/2026 na Serasa |

A Conta, ao contrário, tem número próprio, único na financeira: é uma entidade comum. Repare também que a entidade fraca sempre tem mínimo 1 do lado do dono, `(1,1)`: não existe pagamento sem empréstimo.

### Por que Titularidade é associativa

Cliente e Conta são N:N: um cliente tem várias contas, e uma conta conjunta tem vários clientes. Até aqui seria um relacionamento comum, com atributos. Ele vira entidade associativa porque a financeira trata cada titularidade como uma coisa com vida própria: ela tem um tipo (titular ou cotitular) e uma data de início, e é ela, e não o cliente nem a conta, que um sistema de cartões ou de procurações usaria para se ligar. O desenho deixa isso explícito.

### Os relacionamentos, lidos nos dois sentidos

| Relacionamento | Sentido 1 | Sentido 2 | Tipo |
| --- | --- | --- | --- |
| Departamento **contém** / Colaborador **pertence a** | Um departamento contém de 2 a n colaboradores | Um colaborador pertence a exatamente 1 departamento | 1:N |
| Colaborador **gerencia** / Departamento **é gerenciado por** | Um colaborador gerencia 0 ou 1 departamento | Um departamento é gerenciado por exatamente 1 colaborador | 1:1 |
| Colaborador **atende** / Cliente **é atendido por** | Um colaborador atende de 0 a n clientes | Um cliente é atendido por exatamente 1 colaborador | 1:N |
| Cliente **possui** / Score **pertence a** | Um cliente possui de 1 a n consultas de score | Uma consulta pertence a exatamente 1 cliente | 1:N |
| Cliente **contrata** / Empréstimo **é contratado por** | Um cliente contrata de 0 a n empréstimos | Um empréstimo é contratado por exatamente 1 cliente | 1:N |
| Empréstimo **é pago por** / Pagamento **paga** | Um empréstimo é pago por 0 a n pagamentos | Um pagamento paga exatamente 1 empréstimo | 1:N |
| Cliente **é titular de** / Conta **tem como titular** | Um cliente é titular de 1 a n contas | Uma conta tem de 1 a n titulares | N:N |

O `(2,n)` do "contém" mostra que o mínimo não precisa ser 0 ou 1: a regra "um departamento só existe com pelo menos dois colaboradores" está no desenho. E Departamento e Colaborador estão ligados **duas vezes**, por relacionamentos diferentes. É comum, e cada ligação vira uma chave estrangeira diferente no modelo lógico.

## Nível 2: o modelo lógico

Cada elemento do conceitual vira tabela ou coluna pelas regras do módulo 04:

| No conceitual | No lógico |
| --- | --- |
| As entidades Departamento, Colaborador, Cliente e Conta | Uma tabela cada, com chave primária artificial `id`. O identificador do mundo real (número, CPF) continua único |
| Endereço (composto) | Cinco colunas: `rua`, `bairro`, `cidade`, `uf`, `cep` |
| Telefones (multivalorado) | A tabela `telefone_cliente`, uma linha por telefone |
| Idade (derivado) | Nenhuma coluna: é calculada a partir da `data_nascimento` |
| "contém" (1:N) | `colaborador.departamento_id`, obrigatória |
| "gerencia" (1:1) | `departamento.gerente_id`, única |
| "atende" (1:N) | `cliente.colaborador_id`, obrigatória |
| As entidades fracas | Uma tabela cada, com a chave estrangeira do dono obrigatória. O identificador (dono + identificador parcial) vira uma restrição de unicidade: `(cliente_id, data_inicio)` no empréstimo, `(emprestimo_id, numero_parcela)` no pagamento |
| Titularidade (associativa) | A tabela `titularidade`, com chave primária `(cliente_id, conta_id)` e as colunas `tipo` e `desde` |

As entidades fracas poderiam usar o identificador completo como chave primária composta, por exemplo `(emprestimo_id, numero_parcela)` no pagamento. O modelo usa `id` artificial + restrição de unicidade porque o pagamento é apontado por outras partes do sistema, e é mais simples apontar para uma coluna só. As duas formas são corretas; o importante é que a combinação dono + identificador parcial nunca se repita.

```mermaid
erDiagram
    direction LR
    DEPARTAMENTO ||--|{ COLABORADOR : "contém / pertence a"
    COLABORADOR ||--o| DEPARTAMENTO : "gerencia / é gerenciado por"
    COLABORADOR ||--o{ CLIENTE : "atende / é atendido por"
    CLIENTE ||--o{ TELEFONE_CLIENTE : "tem / é de"
    CLIENTE ||--|{ SCORE_CREDITO : "possui / pertence a"
    CLIENTE ||--o{ EMPRESTIMO : "contrata / é contratado por"
    EMPRESTIMO ||--o{ PAGAMENTO : "é pago por / paga"
    CLIENTE ||--|{ TITULARIDADE : "é titular em / é de"
    CONTA ||--|{ TITULARIDADE : "tem como titular / é de"
    DEPARTAMENTO {
        int id PK
        int numero UK
        varchar nome UK
        int gerente_id FK "único"
    }
    COLABORADOR {
        int id PK
        char cpf UK
        varchar nome
        varchar telefone
        varchar email UK
        varchar cargo
        decimal salario
        int departamento_id FK
    }
    CLIENTE {
        int id PK
        char cpf UK
        varchar nome
        varchar email UK
        date data_nascimento
        varchar rua
        varchar bairro
        varchar cidade
        char uf
        char cep
        int colaborador_id FK
    }
    TELEFONE_CLIENTE {
        int cliente_id PK,FK
        varchar telefone PK
    }
    SCORE_CREDITO {
        int id PK
        int cliente_id FK
        date data_consulta
        varchar fonte
        int pontuacao
        text justificativa
    }
    EMPRESTIMO {
        int id PK
        int cliente_id FK
        date data_inicio
        varchar tipo
        decimal valor
        int prazo_meses
        varchar status
    }
    PAGAMENTO {
        int id PK
        int emprestimo_id FK
        int numero_parcela
        date data_pagamento
        decimal valor
        varchar status
    }
    CONTA {
        int id PK
        varchar numero UK
        varchar tipo
        date data_abertura
        decimal saldo
    }
    TITULARIDADE {
        int cliente_id PK,FK
        int conta_id PK,FK
        varchar tipo
        date desde
    }
```

No [flexempresta-logico.drawio](flexempresta-logico.drawio), cada ligação traz também a cardinalidade `(mín,máx)` escrita em cada ponta e os dois nomes do relacionamento, como no conceitual. O Mermaid não tem lugar para os números, só para as pontas.

## Nível 3: o modelo físico

O modelo físico é o lógico com as decisões do MySQL: o tipo de cada coluna, o que pode ficar vazio e as restrições que protegem as regras do minimundo. O diagrama está em [flexempresta-fisico.drawio](flexempresta-fisico.drawio), e o script que cria tudo, em [flexempresta.sql](flexempresta.sql). Em Mermaid, com os tipos exatos e as restrições nos comentários:

```mermaid
erDiagram
    DEPARTAMENTO ||--|{ COLABORADOR : "contém / pertence a"
    COLABORADOR |o--o| DEPARTAMENTO : "gerencia / é gerenciado por"
    COLABORADOR ||--o{ CLIENTE : "atende / é atendido por"
    CLIENTE ||--o{ TELEFONE_CLIENTE : "tem / é de"
    CLIENTE ||--|{ SCORE_CREDITO : "possui / pertence a"
    CLIENTE ||--o{ EMPRESTIMO : "contrata / é contratado por"
    EMPRESTIMO ||--o{ PAGAMENTO : "é pago por / paga"
    CLIENTE ||--|{ TITULARIDADE : "é titular em / é de"
    CONTA ||--|{ TITULARIDADE : "tem como titular / é de"
    DEPARTAMENTO {
        INT id PK "AUTO_INCREMENT"
        INT numero UK "NOT NULL"
        VARCHAR(60) nome UK "NOT NULL"
        INT gerente_id FK,UK "aceita NULL"
    }
    COLABORADOR {
        INT id PK "AUTO_INCREMENT"
        CHAR(11) cpf UK "NOT NULL"
        VARCHAR(100) nome "NOT NULL"
        VARCHAR(20) telefone
        VARCHAR(100) email UK "NOT NULL"
        VARCHAR(50) cargo "NOT NULL"
        DECIMAL salario "(10,2) NOT NULL, CHECK maior que 0"
        INT departamento_id FK "NOT NULL"
    }
    CLIENTE {
        INT id PK "AUTO_INCREMENT"
        CHAR(11) cpf UK "NOT NULL"
        VARCHAR(100) nome "NOT NULL"
        VARCHAR(100) email UK
        DATE data_nascimento "NOT NULL"
        VARCHAR(100) rua "NOT NULL"
        VARCHAR(60) bairro "NOT NULL"
        VARCHAR(60) cidade "NOT NULL"
        CHAR(2) uf "NOT NULL"
        CHAR(8) cep "NOT NULL"
        INT colaborador_id FK "NOT NULL"
    }
    TELEFONE_CLIENTE {
        INT cliente_id PK,FK
        VARCHAR(20) telefone PK
    }
    SCORE_CREDITO {
        INT id PK "AUTO_INCREMENT"
        INT cliente_id FK "NOT NULL, único com data_consulta e fonte"
        DATE data_consulta "NOT NULL"
        VARCHAR(30) fonte "NOT NULL"
        INT pontuacao "NOT NULL, CHECK de 0 a 1000"
        TEXT justificativa
    }
    EMPRESTIMO {
        INT id PK "AUTO_INCREMENT"
        INT cliente_id FK "NOT NULL, único com data_inicio"
        DATE data_inicio "NOT NULL"
        VARCHAR(20) tipo "NOT NULL, CHECK lista"
        DECIMAL valor "(12,2) NOT NULL, CHECK maior que 0"
        INT prazo_meses "NOT NULL, CHECK de 1 a 420"
        VARCHAR(20) status "NOT NULL, DEFAULT PENDENTE, CHECK lista"
    }
    PAGAMENTO {
        INT id PK "AUTO_INCREMENT"
        INT emprestimo_id FK "NOT NULL, único com numero_parcela"
        INT numero_parcela "NOT NULL, CHECK maior ou igual a 1"
        DATE data_pagamento "NOT NULL"
        DECIMAL valor "(10,2) NOT NULL, CHECK maior que 0"
        VARCHAR(10) status "NOT NULL, CHECK lista"
    }
    CONTA {
        INT id PK "AUTO_INCREMENT"
        VARCHAR(10) numero UK "NOT NULL"
        VARCHAR(10) tipo "NOT NULL, CHECK lista"
        DATE data_abertura "NOT NULL"
        DECIMAL saldo "(12,2) NOT NULL, DEFAULT 0, CHECK maior ou igual a 0"
    }
    TITULARIDADE {
        INT cliente_id PK,FK
        INT conta_id PK,FK
        VARCHAR(10) tipo "NOT NULL, CHECK lista"
        DATE desde "NOT NULL"
    }
```

Repare na única ponta que mudou em relação ao lógico: no "gerencia", o lado do colaborador passou de `||` para `|o`. O motivo está em "A dependência circular", logo abaixo.

As regras do minimundo e a restrição que protege cada uma:

| Regra do minimundo | Onde está no banco |
| --- | --- |
| A pontuação vai de 0 a 1000 | `CHECK (pontuacao BETWEEN 0 AND 1000)` |
| Tipos e situações do empréstimo são uma lista fechada | `CHECK (tipo IN (...))` e `CHECK (status IN (...))` |
| Nada de dois empréstimos do mesmo cliente no mesmo dia | `UNIQUE (cliente_id, data_inicio)` |
| Cada parcela é paga uma vez só | `UNIQUE (emprestimo_id, numero_parcela)` |
| O saldo nunca fica negativo | `CHECK (saldo >= 0)` |
| Um colaborador gerencia no máximo um departamento | `gerente_id INT UNIQUE` |

### A dependência circular

O colaborador aponta para o departamento (onde trabalha) e o departamento aponta para o colaborador (o gerente). Qual tabela criar primeiro? Qualquer uma que venha primeiro apontaria para uma tabela que ainda não existe. O script sai do círculo em três passos:

1. Cria o `departamento` **sem** a coluna do gerente.
2. Cria o `colaborador`, com a chave estrangeira para o departamento.
3. Com as duas tabelas prontas, acrescenta a coluna `gerente_id` ao departamento com `ALTER TABLE`.

Os dados passam pelo mesmo problema: um departamento novo não tem colaboradores, então não pode nascer com gerente. Por isso `gerente_id` aceita `NULL`, e os departamentos são cadastrados primeiro, os colaboradores depois e, por último, um `UPDATE` define cada gerente. É uma decisão consciente: o conceitual diz "todo departamento tem gerente", e o banco aceita um departamento sem gerente durante o cadastro. Garantir que ele não fique assim é tarefa de quem cadastra.

### Decisões que valem uma conversa

| Tentação | Por que o modelo não faz assim |
| --- | --- |
| Guardar os telefones numa coluna `telefones VARCHAR(100)` com vírgulas | É uma lista numa célula: quebra a 1ª forma normal (módulo 05), e buscar "quem tem este telefone?" vira recorte de texto |
| Repetir o nome do cliente no empréstimo e na titularidade | O nome já está no cliente. Uma cópia em outra tabela fica desatualizada no dia em que o cliente muda de nome |
| Guardar o nome do gerente no departamento | Mesmo problema: basta o `gerente_id`, e o nome vem do colaborador |
| Guardar o endereço numa coluna `endereco_completo` | Não daria para listar os clientes de uma cidade sem recortar texto |
| Calcular o saldo somando movimentações | Seria o certo se o sistema guardasse cada movimentação. Como não guarda, o saldo é um atributo da conta, protegido pelo `CHECK` |

### O banco recusando o que o modelo proíbe

O [consultas.sql](consultas.sql) termina com seis comandos que o banco recusa, um para cada tipo de regra:

| # | Tentativa | Erro |
| --- | --- | --- |
| 5 | Empréstimo para o cliente 999, que não existe | `1452` (chave estrangeira) |
| 6 | Segundo empréstimo da Carla no mesmo dia | `1062` (identificador da entidade fraca) |
| 7 | Pagar de novo a parcela 2 do mesmo empréstimo | `1062` (identificador da entidade fraca) |
| 8 | Sacar 500,00 de uma conta com 320,50 | `3819` (`CHECK` do saldo) |
| 9 | Apagar a colaboradora que gerencia um departamento | `1451` (chave estrangeira do gerente) |
| 10 | Pôr a mesma gerente em dois departamentos | `1062` (`UNIQUE` do 1:1) |

O saque do bloco 8 é o ponto de partida de uma pergunta maior: numa transferência, se o débito da conta de origem for recusado depois que o crédito na conta de destino já foi feito, o dinheiro aparece do nada. Como garantir que as duas operações aconteçam juntas ou nenhuma aconteça é o assunto do módulo 14, que usa este banco.

Dúvidas sobre os tipos e as restrições do script? Veja [tipos-e-restricoes](../tipos-e-restricoes.md).
