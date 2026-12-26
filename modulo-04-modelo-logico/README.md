# Módulo 04 — Modelo lógico

O modelo conceitual do módulo 03 tem losangos, elipses e cardinalidades, mas um banco relacional só entende uma coisa: tabelas com colunas. O **modelo lógico** é a tradução de um para o outro. Cada entidade, cada atributo e cada relacionamento vira tabela ou coluna seguindo regras fixas, e a peça que faz a ligação entre as tabelas ganha um nome: **chave estrangeira**. É aqui também que o "cheiro de código" do módulo 01 (o preço que mudava o passado) é resolvido de vez.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Transformar entidades, atributos e relacionamentos do modelo conceitual em tabelas e colunas
- [ ] Decidir onde fica a chave estrangeira em relacionamentos 1:N, 1:1 e N:N
- [ ] Criar a tabela associativa de um N:N, com os atributos do relacionamento
- [ ] Explicar o que a chave estrangeira recusa e ler os erros 1451 e 1452
- [ ] Desenhar o modelo lógico na notação pé de galinha

## Pré-requisitos

[Módulo 03](../modulo-03-modelo-conceitual/) concluído: você lê e desenha um diagrama de Chen com cardinalidades (mín,máx). Do [módulo 02](../modulo-02-modelo-relacional/), a chave primária e o `NULL`.

## Conceito

### Do esboço à planta baixa

Voltando à casa do módulo 03: o esboço dizia "a cozinha fica perto da sala"; a planta baixa diz "a porta da cozinha abre na parede leste da sala, com 80 cm". O modelo lógico é essa planta: ele não inventa nada novo, só decide **como** cada ideia do conceitual vai ser construída com tabelas. As regras são poucas:

| No modelo conceitual | No modelo lógico | Na loja |
| --- | --- | --- |
| Entidade | Uma tabela | Cliente vira a tabela `cliente` |
| Identificador | Chave primária, natural ou artificial (`id`) | `id`, e o e-mail continua único |
| Atributo simples | Uma coluna | `nome` |
| Atributo composto | Uma coluna para cada parte | Endereço vira `cidade` e `uf` |
| Atributo multivalorado | Uma tabela nova, com uma linha por valor | (na escola: `telefone_aluno`) |
| Atributo derivado | Nenhuma coluna: é calculado na consulta | O total do pedido |
| Relacionamento 1:N | Chave estrangeira no lado N | `produto.categoria_id` |
| Relacionamento 1:1 | Chave estrangeira única num dos lados | `pagamento.pedido_id` |
| Relacionamento N:N | Uma tabela nova, a associativa | `item_pedido` |
| Entidade fraca | Tabela com a chave da dona: a chave primária é a da dona mais o identificador parcial | (no banco: `emprestimo`) |
| Entidade associativa | Tabela com as duas chaves; o identificador parcial, se houver, entra na chave primária | (na escola: `nota`) |

Um jeito compacto de escrever o modelo lógico, usado em livros e provas, é uma linha por tabela, com a chave primária sublinhada e as estrangeiras apontando com uma seta:

```text
categoria   (id, nome)
produto     (id, nome, preco, estoque, categoria_id → categoria)
cliente     (id, nome, email, telefone, cidade, uf, data_cadastro)
pedido      (id, cliente_id → cliente, data_pedido, status)
item_pedido (pedido_id → pedido, produto_id → produto, quantidade, preco_unitario)
pagamento   (pedido_id → pedido, codigo_transacao, forma, valor, data_pagamento)
```

Nos livros, a chave primária aparece sublinhada. Aqui, ela é sempre a primeira coluna, e na `item_pedido` são as duas primeiras juntas.

### Chave estrangeira: a coluna que aponta

A bibliotecária da introdução não copia o nome do aluno na ficha de empréstimo: ela anota o número da matrícula, e com o número encontra o resto. A **chave estrangeira** é essa anotação: uma coluna que guarda o valor da chave primária de **outra** tabela.

```sql
CREATE TABLE produto (
    id           INT PRIMARY KEY AUTO_INCREMENT,
    nome         VARCHAR(100) NOT NULL,
    ...
    categoria_id INT NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES categoria (id)
);
```

A última linha diz: "o valor de `categoria_id` precisa existir na coluna `id` da tabela `categoria`". A tabela que aponta (`produto`) é a **filha**; a tabela apontada (`categoria`) é a **mãe**.

### 1:N: a chave estrangeira mora no lado N

Uma categoria tem muitos produtos; um produto tem uma categoria. Onde guardar a ligação? Se fosse na categoria, a linha de Periféricos precisaria de uma coluna com "1, 2, 9, 11", uma lista numa célula só, e o banco não teria como conferir cada número. No produto, cada linha guarda **um** número, o da sua categoria. Por isso, no 1:N, a chave estrangeira vai sempre para a tabela do lado "muitos".

O mínimo da cardinalidade também vira regra: se todo produto precisa de uma categoria (mínimo 1), a chave estrangeira é `NOT NULL`. Se fosse opcional (mínimo 0), ela aceitaria `NULL`.

### 1:1: a chave estrangeira única

Um pedido tem no máximo um pagamento, e um pagamento é de um pedido só. A chave estrangeira pode ficar em qualquer lado, mas o natural é colocá-la no lado **opcional** (nem todo pedido tem pagamento), para não sobrar coluna vazia no pedido. E ela precisa ser **única**, senão o 1:1 vira 1:N. Na loja, a chave estrangeira do pagamento é a própria chave primária, e a chave primária já é única:

```sql
CREATE TABLE pagamento (
    pedido_id INT PRIMARY KEY,           -- chave primária E estrangeira
    ...
    FOREIGN KEY (pedido_id) REFERENCES pedido (id)
);
```

### N:N: nasce uma tabela nova

Um pedido tem muitos produtos, e um produto está em muitos pedidos. Colocar a chave estrangeira em qualquer um dos lados cairia de novo na lista numa célula. A solução é uma terceira tabela, a **tabela associativa**, com uma linha para cada par pedido e produto. A chave primária dela é o par, e os atributos do relacionamento viram colunas dela:

```sql
CREATE TABLE item_pedido (
    pedido_id      INT NOT NULL,
    produto_id     INT NOT NULL,
    quantidade     INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL,  -- o preço cobrado NAQUELE dia
    PRIMARY KEY (pedido_id, produto_id),
    FOREIGN KEY (pedido_id) REFERENCES pedido (id),
    FOREIGN KEY (produto_id) REFERENCES produto (id)
);
```

A coluna `preco_unitario` resolve o problema do módulo 01. O preço do produto pode mudar à vontade: o que foi cobrado em cada pedido está guardado no item, e o total de um pedido antigo nunca muda.

**Regra de ouro: no 1:N, a chave estrangeira mora no lado N; no N:N, nasce uma tabela nova.**

### Entidade fraca e entidade associativa

A **entidade fraca** vira uma tabela que carrega a chave da entidade dona, e a chave primária junta as duas partes: a chave da dona e o identificador parcial. Os dependentes do módulo 03 ficam assim:

```text
funcionario (id, matricula, nome)
dependente  (funcionario_id → funcionario, nome, parentesco)
```

A chave primária de `dependente` é (`funcionario_id`, `nome`): pode haver muitos "Pedro", mas não dois do mesmo funcionário. Quando essa chave fica comprida demais para ser apontada por outras tabelas, é comum criar um `id` artificial e manter a combinação como `UNIQUE` (módulo 07), que é o que o [modelo bancário](../material-apoio/modelo-bancario/) faz.

A **entidade associativa** segue a regra do N:N: uma tabela com as duas chaves estrangeiras. Se ela tiver identificador parcial, como o bimestre da nota, ele entra na chave primária. Se ela se ligar a outra entidade, a outra tabela recebe as duas colunas como chave estrangeira.

### O que a chave estrangeira recusa

A chave estrangeira não é só uma anotação: o banco a confere em toda gravação, nos dois sentidos.

| Tentativa | O que aconteceria | Erro |
| --- | --- | --- |
| Criar um produto na categoria 99, que não existe | Um filho órfão, apontando para o nada | `1452` Cannot add or update a child row |
| Apagar uma categoria que tem produtos | Os produtos ficariam órfãos | `1451` Cannot delete or update a parent row |

A ordem das palavras ajuda a lembrar: o 1452 fala de **child row** (a linha filha, a que aponta) e o 1451 de **parent row** (a mãe, a apontada). O que fazer em vez de recusar, por exemplo apagar os filhos junto, é assunto do módulo 07.

### O diagrama lógico: pé de galinha

No modelo lógico, o losango some: o que sobra são tabelas e linhas entre elas. A notação mais usada para esse nível é a **pé de galinha** (*crow's foot*), a mesma que o Workbench desenha. As pontas de cada linha dizem, como no Chen, o mínimo e o máximo **daquele** lado:

| Ponta | Leitura |
| --- | --- |
| `\|\|` (dois traços) | Exatamente um |
| `o\|` (círculo e traço) | Zero ou um |
| `\|{` (traço e pé de galinha) | Um ou muitos |
| `o{` (círculo e pé de galinha) | Zero ou muitos |

O diagrama mostra a loja inteira nessa notação.

```mermaid
erDiagram
    direction LR
    CATEGORIA ||--o{ PRODUTO : "classifica / é classificado em"
    CLIENTE ||--o{ PEDIDO : "faz / é feito por"
    PEDIDO ||--|{ ITEM_PEDIDO : "tem / está em"
    PRODUTO ||--o{ ITEM_PEDIDO : "aparece em / refere-se a"
    PEDIDO ||--o| PAGAMENTO : "é pago por / paga"
    CATEGORIA {
        int id PK
        varchar nome UK
    }
    PRODUTO {
        int id PK
        varchar nome
        decimal preco
        int estoque
        int categoria_id FK
    }
    CLIENTE {
        int id PK
        varchar nome
        varchar email UK
        varchar telefone
        varchar cidade
        char uf
        date data_cadastro
    }
    PEDIDO {
        int id PK
        int cliente_id FK
        datetime data_pedido
        varchar status
    }
    ITEM_PEDIDO {
        int pedido_id PK,FK
        int produto_id PK,FK
        int quantidade
        decimal preco_unitario
    }
    PAGAMENTO {
        int pedido_id PK,FK
        varchar codigo_transacao UK
        varchar forma
        decimal valor
        date data_pagamento
    }
```

Compare com o diagrama de Chen do módulo 03: o losango "contém", que tinha atributos, virou a tabela `ITEM_PEDIDO`, e o N:N virou dois 1:N que se encontram nela. No draw.io, a mesma biblioteca **Entity Relation** tem as tabelas e as pontas do pé de galinha.

O caminho inteiro, do texto às tabelas, está resumido em [como-modelar.md](../material-apoio/como-modelar.md).

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja completa, com as seis tabelas, as chaves e os dados. É a base de todos os próximos módulos.
- [consultas.sql](exemplo/consultas.sql): doze blocos em três partes: a chave como ponte, o que ela recusa, e o preço do dia.
- [loja-logico.drawio](exemplo/loja-logico.drawio): o modelo lógico da loja no draw.io.

Roteiro de leitura:

1. Abra o `banco.sql` e, para cada `CREATE TABLE`, diga qual regra de mapeamento da tabela do Conceito foi usada.
2. Rode o `banco.sql` inteiro.
3. Rode as consultas 1 a 4. Na 3, repare que o nome da categoria não está na tabela `produto`: ele foi buscado pela chave.
4. Rode as tentativas 5 a 9, uma de cada vez, e classifique cada erro: órfão (1452), mãe protegida (1451) ou chave repetida (1062).
5. Rode a 10, a 11 e a 12: o preço do mouse mudou e o pedido antigo não.
6. No Workbench, abra **Database > Reverse Engineer...**, escolha o banco `loja` e avance até o fim. O Workbench desenha o diagrama pé de galinha a partir do banco de verdade. Compare com o `loja-logico.drawio`.

Experimente: tente apagar o pedido 1 com `DELETE FROM pedido WHERE id = 1;`. Qual erro aparece, e quantas tabelas apontam para o pedido? Depois pense: em que ordem você teria de apagar as linhas para conseguir apagar esse pedido? Rode o `banco.sql` de novo no fim.

## Exercícios

1. [EXERCICIO-01-mapeando-a-escola.md](exercicios/EXERCICIO-01-mapeando-a-escola.md) (fixação): transformar o modelo conceitual da escola em modelo lógico.
2. [EXERCICIO-02-streaming.md](exercicios/EXERCICIO-02-streaming.md) (aplicação): o modelo lógico de um serviço de streaming de música, com dois N:N.
3. [EXERCICIO-03-banco-logico.md](exercicios/EXERCICIO-03-banco-logico.md) (desafio): mapear o banco do módulo 03 e provar o que as chaves recusam.

## Auto-avaliação

- [ ] Sei dizer em que se transforma cada tipo de atributo e de relacionamento do conceitual
- [ ] Sei explicar por que, no 1:N, a chave estrangeira fica no lado N
- [ ] Sei montar a tabela associativa de um N:N, com a chave primária composta e os atributos do relacionamento
- [ ] Sei a diferença entre o erro 1451 e o 1452
- [ ] Sei explicar como a `item_pedido` resolveu o problema do preço do módulo 01
- [ ] Vi o diagrama da loja gerado pelo Workbench

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1452. Cannot add or update a child row: a foreign key constraint fails` | A linha aponta para uma chave que não existe na tabela mãe. Cadastre a mãe antes, ou corrija o número |
| `Error Code: 1451. Cannot delete or update a parent row: a foreign key constraint fails` | Ainda existem linhas filhas apontando para esta. Apague ou mude os filhos antes (ou veja o `ON DELETE` do módulo 07) |
| Colocar a chave estrangeira no lado 1, como uma lista de números numa coluna | O banco não consegue conferir uma lista. No 1:N, a chave vai para o lado N |
| Tentar resolver um N:N com uma chave estrangeira num dos lados | Um lado só aponta para um valor. N:N sempre pede a tabela associativa |
| Esquecer os atributos do relacionamento na tabela associativa | A quantidade e o preço cobrado são do par, e só cabem na `item_pedido` |

---

Anterior: [Módulo 03](../modulo-03-modelo-conceitual/) | Próximo: [Módulo 05 — Normalização](../modulo-05-normalizacao/)
