# Módulo 03 — Modelo conceitual

Lembra da tabela `venda` do módulo 01, que só aceitava um produto por venda e não guardava o preço do dia? Ela nasceu do jeito mais comum: alguém abriu o banco e começou a criar tabelas. O defeito não estava no SQL, estava no raciocínio que veio antes. Este módulo é esse raciocínio: antes de qualquer tabela, você desenha **o que** o sistema precisa lembrar e **como** as coisas se ligam, numa linguagem que a dona da loja também entende. Nenhuma linha de código aqui, e é de propósito.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Encontrar entidades, atributos e relacionamentos num texto de requisitos
- [ ] Classificar atributos em simples, composto, multivalorado e derivado, e escolher o identificador
- [ ] Definir a cardinalidade (mínimo, máximo) de um relacionamento lendo-o nos dois sentidos, e dar a ele um nome para cada sentido
- [ ] Reconhecer uma entidade fraca e uma entidade associativa, e saber quando usar cada uma
- [ ] Desenhar um diagrama entidade-relacionamento na notação de Chen

## Pré-requisitos

[Módulo 02](../modulo-02-modelo-relacional/) concluído: você sabe o que é uma tabela, uma chave primária e o `NULL`. Os diagramas são escritos em Mermaid (ou desenhados no draw.io): o passo a passo e a cola dos símbolos estão em [como-modelar.md](../material-apoio/como-modelar.md).

## Conceito

### Três modelos, do esboço à obra

Uma casa passa por três desenhos antes do primeiro tijolo. O **esboço** que o arquiteto faz conversando com a família: quantos quartos, a cozinha perto da sala. A **planta baixa**, com medidas e paredes. E o **projeto executivo**, com os materiais e as instruções para o pedreiro. Um banco de dados passa pelos mesmos três níveis:

| Nível | Na casa | Pergunta que responde | Quem entende | Na trilha |
| --- | --- | --- | --- | --- |
| **Conceitual** | O esboço com a família | O que o sistema precisa lembrar, e como as coisas se ligam? | Qualquer pessoa, inclusive o cliente | Este módulo |
| **Lógico** | A planta baixa | Quais tabelas, colunas e chaves vão existir? | Quem trabalha com banco relacional | Módulo 04 |
| **Físico** | O projeto executivo | Com que tipos, em qual SGBD, com qual SQL? | O MySQL | Módulo 06 |

O diagrama resume o caminho de um texto até o banco funcionando.

```mermaid
flowchart LR
    M["Minimundo<br>(o texto do cliente)"] --> C["Modelo conceitual<br>(Chen)"]
    C --> L["Modelo lógico<br>(tabelas e chaves)"]
    L --> F["Modelo físico<br>(CREATE TABLE)"]
    F --> B[("Banco no MySQL")]
```

Repare que cada passo depende do anterior. Um erro no conceitual atravessa os outros três e só aparece quando o banco já está cheio de dados.

### O minimundo: substantivos e verbos

Tudo começa com um texto que descreve a parte do mundo que o sistema vai controlar: o **minimundo**. O da loja está em [minimundo.md](exemplo/minimundo.md). Um jeito prático de começar é ler o texto com dois marca-textos:

- **Substantivos** que o sistema precisa lembrar viram candidatos a **entidades**: produto, categoria, cliente, pedido, pagamento.
- **Verbos** que ligam esses substantivos viram candidatos a **relacionamentos**: o cliente **faz** pedidos, o pedido **contém** produtos.
- **Características** de um substantivo viram **atributos**: o nome, o preço, o e-mail.

Não é uma regra mecânica. "Loja" é substantivo, mas o sistema só controla uma loja, então ela não precisa ser guardada. "Internet" também não. A pergunta que decide é: **o sistema precisa guardar várias ocorrências disso, cada uma com as suas informações?**

### Entidade e ocorrência

Uma **entidade** é um tipo de coisa que o sistema guarda: Produto. Uma **ocorrência** é um exemplar dela: o Teclado mecânico. É a mesma diferença entre a forma de bolo e o bolo, ou entre o formulário em branco e a ficha preenchida do módulo 02. No diagrama de Chen, a entidade é um retângulo.

### Atributos: nem todo atributo é igual

Os atributos descrevem uma entidade, e o modelo conceitual separa quatro tipos, porque cada um vai virar coisa diferente no modelo lógico:

| Tipo | O que é | Exemplo na loja | O que vira no lógico (módulo 04) |
| --- | --- | --- | --- |
| Simples | Um valor só, que não se divide | O nome do produto | Uma coluna |
| Composto | Formado por partes que têm sentido sozinhas | O endereço: cidade e estado | Uma coluna para cada parte |
| Multivalorado | Pode ter vários valores ao mesmo tempo | Se o cliente pudesse informar vários telefones | Uma tabela própria |
| Derivado | Pode ser calculado a partir de outros | O total do pedido (soma de quantidade × preço cobrado) | Em geral, nada: é calculado na consulta |

Um atributo especial é o **identificador**: o que distingue uma ocorrência de todas as outras, como o e-mail do cliente ou o código do produto. Ele é marcado com ● (ou sublinhado) no diagrama. No modelo conceitual o identificador é algo do mundo real; o `id` com `AUTO_INCREMENT` é uma decisão técnica, que só aparece no modelo lógico.

### Relacionamento e cardinalidade: as duas perguntas

Um **relacionamento** liga entidades: o cliente **faz** pedidos. No diagrama, ele é um losango. Todo relacionamento tem uma **cardinalidade**, escrita como **(mínimo, máximo)**, que você descobre com duas perguntas, feitas **nos dois sentidos**:

| Pergunta | Cliente → Pedido | Pedido → Cliente |
| --- | --- | --- |
| No mínimo, quantos? | Um cliente pode ter feito 0 pedidos (acabou de se cadastrar) | Um pedido tem pelo menos 1 cliente |
| No máximo, quantos? | Um cliente pode fazer muitos (n) pedidos | Um pedido tem no máximo 1 cliente |
| Cardinalidade | `(0,n)`, escrita junto ao Pedido | `(1,1)`, escrita junto ao Cliente |

O número fica junto da entidade que está sendo **contada**. Por isso o `(0,n)` fica do lado do Pedido: ele diz quantos pedidos um cliente tem.

O **mínimo** diz se a participação é **opcional** (0) ou **obrigatória** (1 ou mais: uma regra como "todo time tem pelo menos 11 jogadores" vira `(11,n)`). O **máximo** dá o nome ao relacionamento, olhando os dois lados:

| Máximos | Tipo | Exemplo na loja | Leitura |
| --- | --- | --- | --- |
| 1 e 1 | 1:1 (um para um) | Pedido é pago por Pagamento | Um pedido tem no máximo um pagamento; um pagamento é de um pedido só |
| 1 e n | 1:N (um para muitos) | Cliente faz Pedido | Um cliente faz muitos pedidos; um pedido é de um cliente só |
| n e n | N:N (muitos para muitos) | Pedido contém Produto | Um pedido tem muitos produtos; um produto está em muitos pedidos |

**Regra de ouro: leia todo relacionamento nos dois sentidos e responda "no mínimo quantos?" e "no máximo quantos?" para cada um.**

### Outras formas de escrever a cardinalidade

Você vai encontrar o mesmo relacionamento escrito de vários jeitos, em livros, ferramentas e provas. Nenhum está errado: são notações diferentes. Para "um cliente faz nenhum ou vários pedidos, e cada pedido é de exatamente um cliente":

| Forma | Como aparece (lado do Cliente e lado do Pedido) | Onde é comum |
| --- | --- | --- |
| `(mín,máx)` | `(1,1)` e `(0,n)` | Esta trilha, brModelo, muitos livros brasileiros |
| `mín..máx` | `1` (ou `1..1`) e `0..*` | UML |
| Só os máximos | `1` e `N` | Diagramas de Chen mais antigos, conversas rápidas |
| Pé de galinha | dois traços e o "pé" com um círculo | Modelo lógico (módulo 04), MySQL Workbench |

Há também autores que escrevem o par `(mín,máx)` do **lado oposto**: o `(0,n)` fica junto do Cliente, querendo dizer "cada cliente participa de 0 a n pedidos". Antes de ler um diagrama que não é seu, confira a legenda e leia a frase nos dois sentidos. Nos seus diagramas, escolha uma forma e use só ela.

### Um nome para cada sentido

Se todo relacionamento é lido nos dois sentidos, ele merece um nome em cada um. "Cliente faz Pedido" funciona da esquerda para a direita; da direita para a esquerda, a frase certa é "Pedido **é feito por** Cliente". Por isso o losango traz os dois nomes, separados por uma barra: **faz / é feito por**. O primeiro nome vale para quem lê a partir da entidade que aparece primeiro (o Cliente); o segundo, para quem lê a partir da outra.

Os dois nomes parecem redundantes quando um é a voz passiva do outro, mas nem sempre é assim: "Colaborador **atende** / Cliente **é atendido por**" é previsível; "Estádio **recebe** / Partida **acontece em**" não é. Escrever os dois obriga você a fazer as duas perguntas da cardinalidade, uma para cada frase.

### Atributo do relacionamento

A quantidade de cada produto num pedido é de quem? Não é do pedido, porque um pedido tem vários produtos, cada um com a sua quantidade. E não é do produto, porque cada pedido compra uma quantidade diferente. Ela é do **par**: deste produto neste pedido. Por isso fica pendurada no losango "contém", junto com o preço cobrado. Esse é exatamente o dado que faltou na tabela `venda` do módulo 01.

### Entidade fraca: a que depende de outra para ser identificada

Uma empresa guarda os **dependentes** de cada funcionário para o plano de saúde: nome, parentesco e data de nascimento. Qual atributo identifica um dependente? O nome não serve: dois funcionários podem ter um filho chamado Pedro. O dependente só é identificado **junto com o funcionário**: "o Pedro **do funcionário 1520**". Uma entidade assim é uma **entidade fraca**, e o funcionário é a sua entidade **dona**.

| | Entidade comum (forte) | Entidade fraca |
| --- | --- | --- |
| Tem identificador próprio? | Sim (o e-mail do cliente, o número do pedido) | Não: só um **identificador parcial** (o nome do dependente), que distingue os dependentes **de um mesmo** dono |
| Existe sem outra entidade? | Sim | Não: se o funcionário sai da empresa, os dependentes dele saem junto |
| No diagrama | Retângulo | Retângulo duplo, ligado ao dono por um losango duplo e uma linha dupla |

O identificador parcial é marcado com ◐ (no draw.io, sublinhado tracejado). E do lado do dono a cardinalidade é sempre `(1,1)`: todo dependente é de exatamente um funcionário.

```mermaid
flowchart LR
    FUN[Funcionário] ---|"(1,1)"| TEM{"tem /<br>depende de"}
    TEM ===|"(0,n)"| DEP[["Dependente"]]
    FUN --- MAT(["● matrícula"])
    DEP --- NOME(["◐ nome"])
    DEP --- PAR(["○ parentesco"])
```

No Mermaid, o retângulo duplo aparece como um retângulo com barras nas laterais, e a linha dupla, como uma linha grossa.

Cuidado para não chamar de fraca toda entidade que tem mínimo 1 do lado de outra. Todo pedido precisa de um cliente, mas o pedido tem um número próprio, que não se repete na loja inteira: ele é identificado sozinho, e é uma entidade comum. A pergunta que decide é: **consigo identificar esta coisa sem citar a outra?**

### Entidade associativa: o relacionamento que vira entidade

Às vezes um relacionamento N:N precisa ser tratado como uma coisa. Imagine que a loja passe a aceitar devoluções: "o cliente devolveu **o mouse do pedido 12**". A devolução não é do pedido inteiro nem do produto em geral: é de um item, ou seja, de um par do relacionamento "contém". Mas na notação de Chen um relacionamento só liga entidades, nunca outro relacionamento. A saída é promover "contém" a **entidade associativa**: o losango ganha um retângulo em volta e um nome de coisa, **Item do pedido**, e aí pode se ligar à Devolução.

```mermaid
flowchart LR
    PED[Pedido] ---|"(0,n)"| ITEM
    subgraph ITEM ["Item do pedido"]
        CONTEM{"contém /<br>está em"}
    end
    ITEM ---|"(1,n)"| PROD[Produto]
    ITEM ---|"(1,1)"| GERA{"gera /<br>é gerada por"}
    GERA ---|"(0,1)"| DEV[Devolução]
```

As cardinalidades entre Pedido e Produto continuam as do "contém". O que mudou é que o par pedido e produto agora é uma coisa com nome, que pode ter os seus próprios relacionamentos: um item gera no máximo uma devolução, e uma devolução é de exatamente um item.

A entidade associativa também resolve o par que **se repete**. Na escola, um aluno tem quatro notas na mesma disciplina, uma por bimestre. O par aluno e disciplina não identifica a nota sozinho; o par mais o ◐ bimestre identifica.

Há dois motivos para desenhar uma entidade associativa:

- O relacionamento precisa **se ligar a outra entidade**, como o item e a devolução.
- O par tem **vida própria** que o sistema acompanha, com dados que só fazem sentido para ele e, muitas vezes, com um nome no vocabulário do cliente. Numa conta conjunta de banco, a **titularidade** de cada cliente em cada conta tem um tipo (titular ou cotitular) e uma data de início.

Enquanto nenhum dos dois motivos aparecer, um relacionamento com atributos, como o "contém" da loja, é suficiente. No modelo lógico (módulo 04), os dois viram o mesmo tipo de tabela.

### O diagrama de Chen

A notação de Chen é a do diagrama entidade-relacionamento clássico, a que aparece nos livros e nas provas:

| Símbolo | Significa |
| --- | --- |
| Retângulo | Entidade |
| Losango | Relacionamento |
| Elipse ligada à entidade | Atributo (● ou sublinhado: identificador) |
| Elipse ligada a outras elipses | Atributo composto |
| Elipse dupla | Atributo multivalorado |
| Elipse tracejada | Atributo derivado |
| `(mín,máx)` na linha | Cardinalidade daquela entidade no relacionamento |
| Retângulo duplo, losango duplo e linha dupla | Entidade fraca e o relacionamento que a identifica |
| Elipse com sublinhado tracejado | Identificador parcial de uma entidade fraca (◐ no Mermaid) |
| Losango dentro de um retângulo | Entidade associativa |

A loja inteira, sem os atributos das entidades:

```mermaid
flowchart LR
    CAT[Categoria] ---|"(1,1)"| CLASS{"classifica /<br>é classificado por"}
    CLASS ---|"(0,n)"| PROD[Produto]
    CLI[Cliente] ---|"(1,1)"| FAZ{"faz /<br>é feito por"}
    FAZ ---|"(0,n)"| PED[Pedido]
    PED ---|"(0,n)"| CONTEM{"contém /<br>está em"}
    CONTEM ---|"(1,n)"| PROD
    CONTEM --- Q(["○ quantidade"])
    CONTEM --- PC(["○ preço cobrado"])
    PED ---|"(1,1)"| PAGO{"é pago por /<br>paga"}
    PAGO ---|"(0,1)"| PAG[Pagamento]
```

Leia a linha entre "contém" e Produto: `(1,n)` diz que um pedido contém de 1 a n produtos. E a linha entre Pedido e "contém": `(0,n)` diz que um produto está em 0 a n pedidos, porque um produto novo ainda não foi vendido.

Para desenhar o seu no draw.io: no painel da esquerda, clique em **+ Mais formas** e ative a biblioteca **Entity Relation**. Ela tem o retângulo, o losango e as elipses de atributo (simples, identificador, multivalorado e derivado), e também o retângulo e o losango duplos da entidade fraca. A entidade associativa é um losango colocado dentro de um retângulo.

Um projeto maior, com nove entidades, três entidades fracas, uma associativa e os três níveis de modelo, está no material de apoio: [modelo-bancario](../material-apoio/modelo-bancario/). Vale abrir depois de terminar os exercícios.

> **Cheiro de código.** O modelo conceitual diz que "contém" é N:N e tem atributos próprios, mas um banco relacional só tem tabelas: não existe "losango" no MySQL. Como um relacionamento com atributos vira tabela é o assunto do [módulo 04 — Modelo lógico](../modulo-04-modelo-logico/).

## Exemplo guiado

- [minimundo.md](exemplo/minimundo.md): o texto da dona da loja.
- [modelo-conceitual.md](exemplo/modelo-conceitual.md): o diagrama, o quadro de atributos e os relacionamentos lidos nos dois sentidos.
- [loja-conceitual.drawio](exemplo/loja-conceitual.drawio): o mesmo modelo, completo, para abrir e editar no draw.io.

Roteiro de leitura:

1. Leia o minimundo e faça a sua lista: substantivos que o sistema precisa lembrar, verbos que os ligam, características de cada um.
2. Compare a sua lista com o quadro de entidades do `modelo-conceitual.md`. O que você marcou e ficou de fora do modelo? Por quê?
3. Abra o `loja-conceitual.drawio` no draw.io (**Arquivo > Abrir de > Dispositivo**). Ache o atributo composto, o derivado e os identificadores.
4. Para cada um dos quatro relacionamentos, diga em voz alta as duas frases, uma com cada nome do losango, como na tabela "Os relacionamentos, lidos nos dois sentidos", e confira as cardinalidades no diagrama.

Experimente: a dona da loja mudou de ideia. "Quero deixar o cliente pagar um pedido em partes: um pouco no Pix e o resto no cartão." Edite o `.drawio` para atender o pedido. Qual cardinalidade muda, e de que lado da linha? Depois tente outra: "Uma categoria pode ter subcategorias, como Periféricos, que tem Teclados e Mouses." Qual entidade se relaciona com ela mesma? Pense antes de ler "Erros comuns".

## Exercícios

1. [EXERCICIO-01-lendo-um-der.md](exercicios/EXERCICIO-01-lendo-um-der.md) (fixação): ler o diagrama de um campeonato e traduzir cada relacionamento em frases.
2. [EXERCICIO-02-do-texto-ao-der.md](exercicios/EXERCICIO-02-do-texto-ao-der.md) (aplicação): modelar a escola a partir do minimundo.
3. [EXERCICIO-03-banco-conceitual.md](exercicios/EXERCICIO-03-banco-conceitual.md) (desafio): modelar as contas e os empréstimos de uma financeira, com entidades fracas e uma entidade associativa.

## Auto-avaliação

- [ ] Sei explicar a diferença entre os modelos conceitual, lógico e físico com a analogia da casa
- [ ] Sei encontrar as entidades de um minimundo e justificar as que deixei de fora
- [ ] Sei dar um exemplo de atributo composto, multivalorado e derivado
- [ ] Sei ler uma cardinalidade (mín,máx) e dizer de que lado da linha ela fica
- [ ] Sei dizer se um relacionamento é 1:1, 1:N ou N:N
- [ ] Dou a cada relacionamento um nome para cada sentido de leitura
- [ ] Sei explicar, com um exemplo, por que uma entidade é fraca e qual é o seu identificador parcial
- [ ] Sei dar os dois motivos para transformar um relacionamento em entidade associativa
- [ ] Abri o `.drawio` da loja, editei o diagrama e fiz o "Experimente"

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| Colocar um `id` inventado em cada entidade do conceitual | O conceitual usa identificadores do mundo real (e-mail, código). O `id` artificial é uma decisão técnica do modelo lógico |
| Ler a cardinalidade num sentido só e chamar de 1:N um relacionamento N:N | "Um pedido tem muitos produtos" parece 1:N, até você perguntar "e um produto, está em quantos pedidos?" |
| Pendurar a quantidade no Pedido ou no Produto | A quantidade é do par pedido e produto: é atributo do relacionamento "contém" |
| Chamar de fraca toda entidade com mínimo 1 do lado de outra | Depender de outra para existir não basta. O pedido precisa de um cliente, mas tem número próprio: é uma entidade comum. Fraca é a que não se identifica sem a dona |
| Ligar um relacionamento a outro relacionamento | Na notação de Chen, relacionamento só liga entidades. Se o par precisa se ligar a algo, o relacionamento vira entidade associativa |
| Escrever um nome só no losango e ler o outro sentido com ele | "Cliente faz Pedido" lido ao contrário é "Pedido é feito por Cliente". Com os dois nomes no losango, cada frase tem o seu verbo |

---

Anterior: [Módulo 02](../modulo-02-modelo-relacional/) | Próximo: [Módulo 04 — Modelo lógico](../modulo-04-modelo-logico/)
