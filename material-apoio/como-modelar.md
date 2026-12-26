# Como modelar um banco de dados, passo a passo

Este guia mostra **como se faz** um modelo: a ordem das decisões, a pergunta de cada passo e como escrever o diagrama. Os módulos 03 (conceitual), 04 (lógico) e 06 (físico) explicam os conceitos; aqui eles viram uma receita para consultar enquanto você modela.

O exemplo é uma **academia**, do texto até as tabelas.

> A academia cadastra os alunos com CPF, nome e um ou mais telefones. Cada aluno escolhe um plano (mensal, trimestral ou anual), que tem um nome e um preço. Os instrutores, identificados pelo registro profissional, montam as turmas de aulas coletivas. Cada turma tem um código, uma modalidade e um horário, e é conduzida por um único instrutor. Um aluno pode se inscrever em várias turmas, e a academia guarda a data de cada inscrição.

## Os passos

O fluxograma mostra a ordem. A seta de volta é normal: um passo costuma revelar um erro do anterior.

```mermaid
flowchart TD
    subgraph L1 ["Entender o texto"]
        direction LR
        A["1. Marcar substantivos e verbos"] --> B["2. Escolher as entidades"] --> C["3. Dar atributos e identificador"]
    end
    subgraph L2 ["Ligar e conferir"]
        direction LR
        D["4. Ligar com relacionamentos"] --> E["5. Cardinalidades, nos dois sentidos"] --> F["6. Entidades fracas e associativas"] --> G["7. Conferir com o texto<br>(não coube? volte ao 2)"]
    end
    subgraph L3 ["Levar ao banco"]
        direction LR
        H["8. Modelo lógico: tabelas e chaves"] --> I["9. Modelo físico: SQL"]
    end
    L1 --> L2 --> L3
```

### 1. Substantivos e verbos

Leia o texto marcando duas coisas: **substantivos** (aluno, telefone, plano, preço, instrutor, turma, modalidade, inscrição, academia) e **verbos** que os ligam (escolhe, conduz, se inscreve).

### 2. Quais substantivos são entidades

Para cada substantivo, pergunte: **o sistema precisa guardar várias ocorrências disso, cada uma com as suas informações?**

| Substantivo | Decisão | Motivo |
| --- | --- | --- |
| aluno, plano, instrutor, turma | Entidade | Há vários, cada um com dados próprios |
| telefone, preço, modalidade, horário | Atributo | É um dado **de** outra coisa |
| inscrição | Esperar o passo 4 | É o nome de uma ligação |
| academia | Nada | Só existe uma |

### 3. Atributos e identificador

Liste os atributos e escolha, em cada entidade, o que nunca se repete.

| Entidade | Identificador | Outros atributos |
| --- | --- | --- |
| Aluno | CPF | nome, telefones (multivalorado) |
| Plano | nome | preço |
| Instrutor | registro | nome |
| Turma | código | modalidade, horário |

### 4. Relacionamentos

Transforme os verbos em relacionamentos, com **um nome para cada sentido**: Aluno **escolhe / é escolhido por** Plano; Instrutor **conduz / é conduzida por** Turma; Aluno **se inscreve em / recebe** Turma.

A **data da inscrição** não é do aluno (ele tem várias) nem da turma (ela recebe vários): é do par. Fica no relacionamento.

### 5. Cardinalidades

Faça as duas perguntas (no mínimo quantos? no máximo quantos?) **nos dois sentidos**, e escreva a resposta junto da entidade que está sendo contada.

| Frase | Resposta | Onde escrever |
| --- | --- | --- |
| Um aluno escolhe quantos planos? | exatamente 1 | `(1,1)` junto do Plano |
| Um plano é escolhido por quantos alunos? | de 0 a n | `(0,n)` junto do Aluno |
| Um instrutor conduz quantas turmas? | de 0 a n | `(0,n)` junto da Turma |
| Uma turma é conduzida por quantos instrutores? | exatamente 1 | `(1,1)` junto do Instrutor |
| Um aluno se inscreve em quantas turmas? | de 0 a n | `(0,n)` junto da Turma |
| Uma turma recebe quantos alunos? | de 0 a n | `(0,n)` junto do Aluno |

O diagrama conceitual fica assim:

```mermaid
flowchart LR
    ALU[Aluno] ---|"(0,n)"| ESC{"escolhe /<br>é escolhido por"}
    ESC ---|"(1,1)"| PLA[Plano]
    INS[Instrutor] ---|"(1,1)"| CON{"conduz /<br>é conduzida por"}
    CON ---|"(0,n)"| TUR[Turma]
    ALU ---|"(0,n)"| INSC{"se inscreve em /<br>recebe"}
    INSC ---|"(0,n)"| TUR
    INSC --- DT(["○ data da inscrição"])
```

A trilha usa `(mín,máx)` junto da entidade que está sendo contada. Outros materiais usam `1:N`, `0..*` ou colocam o par do lado oposto: a [aula do módulo 03](../modulo-03-modelo-conceitual/) compara as formas.

### 6. Fracas e associativas

| Pergunta | Se a resposta for sim | Na academia |
| --- | --- | --- |
| Alguma entidade só é identificada junto com outra? | Entidade fraca | Nenhuma |
| Algum relacionamento precisa se ligar a outra entidade, ou é acompanhado como uma coisa? | Entidade associativa | Seria, se a academia registrasse a **presença** em cada inscrição |

### 7. Conferir com o texto

Releia o minimundo frase por frase e aponte no diagrama onde cada uma está. Frase sem lugar é entidade, atributo ou relacionamento que faltou.

### 8. Modelo lógico

Aplique as regras do módulo 04: cada entidade vira tabela; atributo multivalorado vira tabela; 1:N põe a chave estrangeira no lado N; N:N vira tabela associativa.

```mermaid
erDiagram
    PLANO ||--o{ ALUNO : "é escolhido por / escolhe"
    ALUNO ||--o{ TELEFONE_ALUNO : "tem / pertence a"
    INSTRUTOR ||--o{ TURMA : "conduz / é conduzida por"
    ALUNO ||--o{ INSCRICAO : "faz / é do aluno"
    TURMA ||--o{ INSCRICAO : "recebe / é da turma"
    ALUNO {
        int id PK
        char cpf UK
        varchar nome
        int plano_id FK
    }
    TELEFONE_ALUNO {
        int aluno_id PK,FK
        varchar telefone PK
    }
    PLANO {
        int id PK
        varchar nome UK
        decimal preco
    }
    INSTRUTOR {
        int id PK
        varchar registro UK
        varchar nome
    }
    TURMA {
        int id PK
        varchar codigo UK
        varchar modalidade
        time horario
        int instrutor_id FK
    }
    INSCRICAO {
        int aluno_id PK,FK
        int turma_id PK,FK
        date data_inscricao
    }
```

### 9. Modelo físico

Cada tabela vira um `CREATE TABLE`, com o tipo de cada coluna e as restrições. É o assunto dos módulos 06 e 07; para escolher tipos, consulte [tipos-e-restricoes.md](tipos-e-restricoes.md).

```sql
CREATE TABLE inscricao (
    aluno_id       INT NOT NULL,
    turma_id       INT NOT NULL,
    data_inscricao DATE NOT NULL,
    PRIMARY KEY (aluno_id, turma_id),
    FOREIGN KEY (aluno_id) REFERENCES aluno (id),
    FOREIGN KEY (turma_id) REFERENCES turma (id)
);
```

## Como desenhar

### Mermaid: o diagrama é texto

O **Mermaid** transforma texto em diagrama. Você escreve dentro de um bloco marcado como `mermaid` num arquivo `.md`, e o GitHub mostra o desenho. O arquivo é versionado junto com o resto, e corrigir um nome é editar uma palavra.

| Onde ver | Como |
| --- | --- |
| GitHub | Abra o arquivo `.md`: o desenho aparece sozinho |
| VS Code | Instale a extensão "Markdown Preview Mermaid Support" e abra a pré-visualização (`Ctrl+Shift+V`) |
| Navegador | Cole o texto no editor on-line `mermaid.live` |

### Cola do modelo conceitual (Chen)

O Mermaid não tem um tipo de diagrama próprio para Chen, então usamos o `flowchart` e combinamos o que cada forma significa.

| Elemento | Texto Mermaid |
| --- | --- |
| Entidade | `ALU[Aluno]` |
| Entidade fraca | `DEP[["Dependente"]]` |
| Relacionamento | `ESC{"escolhe /<br>é escolhido por"}` |
| Ligação com cardinalidade | `ALU ---\|"(0,n)"\| ESC` |
| Ligação da entidade fraca | `ESC ===\|"(0,n)"\| DEP` |
| Identificador | `ALU --- A1(["● CPF"])` |
| Identificador parcial | `DEP --- A2(["◐ nome"])` |
| Atributo | `ALU --- A3(["○ nome"])` |
| Entidade associativa | `subgraph INSC ["Inscrição"]` + o losango + `end` |

Cada nome curto (`ALU`, `ESC`) identifica uma caixa: repetir o nome liga mais linhas à mesma caixa.

### Cola dos modelos lógico e físico (pé de galinha)

Aqui o Mermaid tem um tipo próprio, o `erDiagram`. A linha diz quantos há em cada ponta:

| Símbolo à esquerda | Símbolo à direita | Significa |
| --- | --- | --- |
| `\|\|` | `\|\|` | Exatamente um |
| `\|o` | `o\|` | Zero ou um |
| `}\|` | `\|{` | Um ou muitos |
| `}o` | `o{` | Zero ou muitos |

`PLANO ||--o{ ALUNO : "é escolhido por"` lê-se: um aluno é de exatamente um plano, e um plano tem zero ou muitos alunos. Dentro das chaves de cada tabela, escreva `tipo nome` e marque `PK`, `FK` ou `UK` (único).

### draw.io, se você preferir arrastar formas

O draw.io (app.diagrams.net) é gratuito, funciona no navegador e tem as formas das duas notações (**Mais formas > Entity Relation**). O desenho fica mais livre, mas um arquivo `.drawio` não aparece como imagem no GitHub. Se quiser mostrar lá, exporte como **SVG** marcando "incluir uma cópia do diagrama": o arquivo `.drawio.svg` aparece no GitHub e continua editável.

Nos exercícios, **vale qualquer um dos dois**.

## Antes de dizer que terminou

- [ ] Toda entidade tem identificador (ou identificador parcial, se for fraca)
- [ ] Todo relacionamento tem dois nomes e cardinalidade nas duas pontas
- [ ] Nenhum atributo repete um dado que já está em outra entidade
- [ ] Todo atributo de relacionamento é mesmo do par
- [ ] Cada frase do minimundo aparece em algum lugar do desenho
- [ ] No lógico, toda chave estrangeira aponta para uma chave que existe
