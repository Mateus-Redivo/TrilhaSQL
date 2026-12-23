# Tipos de dados e restrições: guia de consulta

O **tipo** diz o formato do que cabe numa coluna. A **restrição** diz quais desses valores fazem sentido. Este guia resume os dois, no MySQL 8.4. Cada comportamento descrito aqui pode ser visto rodando o [tipos-e-restricoes.sql](tipos-e-restricoes.sql), um bloco de cada vez.

## Qual tipo usar?

Siga as perguntas de cima para baixo.

```mermaid
flowchart TD
    A{"Vou fazer conta<br>com esse valor?"}
    A -->|"sim"| B{"Tem casas<br>decimais?"}
    B -->|"não"| INT["INT"]
    B -->|"sim, e precisa ser exato"| DEC["DECIMAL(p, s)"]
    B -->|"sim, e pode ser aproximado"| DBL["DOUBLE"]
    A -->|"não"| C{"É uma data<br>ou um horário?"}
    C -->|"só o dia"| DATE["DATE"]
    C -->|"dia e hora"| DT["DATETIME"]
    C -->|"não"| D{"É sim ou não?"}
    D -->|"sim"| BOOL["BOOLEAN"]
    D -->|"não"| E{"Tamanho sempre<br>igual?"}
    E -->|"sim"| CHAR["CHAR(n)"]
    E -->|"não, e curto"| VAR["VARCHAR(n)"]
    E -->|"não, e muito longo"| TXT["TEXT"]
```

## Tipos

### Números inteiros

| Tipo | Vai de | Use para |
| --- | --- | --- |
| `TINYINT` | -128 a 127 (`UNSIGNED`: 0 a 255) | Bimestre, nota inteira, pequenas escalas |
| `INT` | cerca de -2,1 a 2,1 bilhões | Quantidades e `id`. É o padrão |
| `BIGINT` | cerca de 9,2 quintilhões para cada lado | `id` de tabelas gigantes |

`UNSIGNED` tira os negativos e dobra o limite positivo. Valor fora do intervalo: erro `1264`.

### Números com casas decimais

| Tipo | Como guarda | Use para |
| --- | --- | --- |
| `DECIMAL(p, s)` | Exato: `p` dígitos no total, `s` depois da vírgula | Dinheiro, notas, medidas que serão comparadas |
| `FLOAT`, `DOUBLE` | Aproximado | Medidas científicas, em que um erro minúsculo não importa |

`DECIMAL(5, 2)` vai até `999.99`. Três moedas de `0.1` somam `0.30000000447034836` em `FLOAT` e `0.30` em `DECIMAL`: por isso **dinheiro é sempre `DECIMAL`**.

### Texto

| Tipo | Guarda | Use para |
| --- | --- | --- |
| `CHAR(n)` | Sempre `n` posições | `uf`, códigos de tamanho fixo, CPF, CEP |
| `VARCHAR(n)` | Até `n` caracteres | Nome, e-mail, telefone |
| `TEXT` | Cerca de 65 mil bytes | Descrições e observações |

O `n` do `VARCHAR` é uma regra, e não um espaço reservado: um nome curto ocupa só o que tem. Texto maior que o limite: erro `1406`. `VARCHAR(255)` em tudo é preguiça, porque o limite deixa de proteger.

**Número que não é número.** CPF, CEP, telefone e número de conta são texto. Como número, `'04512398700'` vira `4512398700`: o zero some. O teste é: "eu somaria dois desses?".

**Acentos e maiúsculas.** O padrão do MySQL 8.4 é o conjunto de caracteres `utf8mb4` (acentos e emoji) com a *collation* `utf8mb4_0900_ai_ci`. O `ai` quer dizer que ignora acento e o `ci` que ignora maiúscula: `'Maringá' = 'MARINGA'` é verdadeiro. Isso vale nas buscas e também no `UNIQUE`.

### Data e hora

| Tipo | Guarda | Exemplo |
| --- | --- | --- |
| `DATE` | Dia | `'2026-03-05'` |
| `TIME` | Horário ou duração | `'19:30:00'` |
| `DATETIME` | Dia e hora, como foi escrito | `'2026-03-05 10:15:00'` |
| `TIMESTAMP` | Um instante, convertido pelo fuso da conexão | Registro automático de criação |

O formato é sempre ano, mês e dia. Data que não existe: erro `1292`. O `TIMESTAMP` acaba em janeiro de 2038, então uma data de 2040 é recusada nele e aceita no `DATETIME`.

### Lógico e outros

`BOOLEAN` é um apelido de `TINYINT(1)`: `TRUE` é 1 e `FALSE` é 0. Existem ainda `ENUM` (uma lista fechada de textos dentro do tipo; um `CHECK` costuma ser mais fácil de alterar e funciona em outros bancos) e `JSON` (um documento dentro de uma coluna, assunto do módulo 22).

### NULL, vazio e zero

`NULL` é "não sei" ou "não se aplica". `''` é um texto sem letras. `0` é um número. Numa tabela com as três situações:

| Pergunta | Resposta |
| --- | --- |
| `COUNT(*)` | Conta todas as linhas |
| `COUNT(coluna)` e `AVG(coluna)` | Ignoram o `NULL`, mas contam `''` e `0` |
| `coluna = ''` | Acha só o texto vazio |
| `coluna = NULL` | Não acha nada: use `IS NULL` |

## Restrições

| Restrição | O que garante | Na coluna | Na tabela | Erro |
| --- | --- | --- | --- | --- |
| `NOT NULL` | Há um valor | `nome VARCHAR(100) NOT NULL` | | `1048`, `1364` |
| `UNIQUE` | Não repete | `email VARCHAR(100) UNIQUE` | `CONSTRAINT uq_x UNIQUE (a, b)` | `1062` |
| `PRIMARY KEY` | Identifica a linha | `id INT PRIMARY KEY` | `PRIMARY KEY (a, b)` | `1062` |
| `FOREIGN KEY` | O valor apontado existe | | `CONSTRAINT fk_x FOREIGN KEY (a) REFERENCES t (id)` | `1452`, `1451` |
| `CHECK` | A regra é verdadeira | `preco DECIMAL(8,2) CHECK (preco > 0)` | `CONSTRAINT ck_x CHECK (fim >= inicio)` | `3819` |
| `DEFAULT` | Preenche o que faltou | `estoque INT DEFAULT 0` | | |
| `AUTO_INCREMENT` | Numera sozinho | `id INT PRIMARY KEY AUTO_INCREMENT` | | |

Faixas e listas são `CHECK`: `CHECK (nota BETWEEN 0 AND 10)` e `CHECK (turno IN ('MANHA', 'TARDE'))`. O mínimo e o máximo de um valor são escritos assim; não existe restrição `MIN` ou `MAX`.

Em uma chave estrangeira, `ON DELETE` e `ON UPDATE` aceitam `RESTRICT` (padrão), `CASCADE` e `SET NULL`. `SET NULL` numa coluna `NOT NULL` é recusado com o erro `1830`.

### O que as restrições não fazem

- Um `CHECK` vê só a própria linha: não conta outras linhas nem consulta outra tabela.
- Ele não pode usar o dia de hoje: `CHECK (dia >= CURDATE())` é recusado (erro `3814`).
- Um `NULL` passa pelo `CHECK`. Combine com `NOT NULL`.

### Colunas geradas

Um atributo derivado pode virar uma coluna que o banco calcula e mantém sozinho:

```sql
subtotal DECIMAL(10, 2) GENERATED ALWAYS AS (quantidade * preco) STORED
```

Vale para cálculos com a própria linha. A idade **não** pode ser uma coluna gerada, porque depende de hoje (erro `3763`): calcule-a na consulta.

### Nomes e índices

A trilha nomeia `uq_`, `ck_` e `fk_`, seguidos da tabela e do assunto. O nome dado à chave primária é ignorado: ela sempre se chama `PRIMARY`. `PRIMARY KEY`, `UNIQUE` e `FOREIGN KEY` criam índices automaticamente (módulo 15).

## Da modelagem para as restrições

| No modelo | No físico |
| --- | --- |
| Cardinalidade mínima 1 | Chave estrangeira `NOT NULL` |
| Cardinalidade mínima 0 | Chave estrangeira que aceita `NULL` |
| Identificador | `PRIMARY KEY`, ou `UNIQUE` quando há um `id` |
| Relacionamento 1:1 | Chave estrangeira com `UNIQUE` |
| Identificador parcial | Chave primária ou `UNIQUE` junto com a chave da dona |
| Regra de negócio sobre um valor | `CHECK` |

## O modo estrito

O MySQL 8.4 vem com o **modo estrito** ligado (`STRICT_TRANS_TABLES`): valor que não cabe é recusado. Desligado, ele grava uma versão estragada e só emite um aviso. Com o modo desligado, `300` num `TINYINT UNSIGNED`, `1000.00` num `DECIMAL(5,2)`, `'Guilherme'` num `VARCHAR(5)` e `'2026-02-30'` numa data viram:

```text
+-------+--------+---------+------------+
| idade | preco  | apelido | nascimento |
+-------+--------+---------+------------+
|   255 | 999.99 | Guilh   | 0000-00-00 |
+-------+--------+---------+------------+
```

Não desligue. Se encontrar um servidor assim, desconfie dos dados.

## Erros de escolha mais comuns

| Escolha | Problema | Melhor |
| --- | --- | --- |
| Telefone ou CEP em `INT` | Perde o zero, não cabe, não aceita traço | `VARCHAR(20)`, `CHAR(8)` |
| Preço em `FLOAT` | Centavos aproximados | `DECIMAL(10, 2)` |
| Data em `VARCHAR` | Aceita datas falsas e ordena errado | `DATE` |
| `VARCHAR(255)` em tudo | O limite não protege | O limite do negócio |
| Guardar a idade | Fica errada no aniversário | Guardar a data de nascimento |
| Lista em uma coluna | Quebra a 1FN | Outra tabela |

## Ponte para a Parte 2

No MongoDB os valores também têm tipo (os tipos **BSON**), mas quem decide é cada documento, e as regras são opcionais, escritas com `$jsonSchema` (módulo 20).

| MySQL | MongoDB |
| --- | --- |
| `INT`, `BIGINT` | `int`, `long` |
| `DOUBLE` | `double` |
| `DECIMAL` | `decimal128` |
| `VARCHAR`, `CHAR`, `TEXT` | `string` |
| `DATETIME` | `date` |
| `BOOLEAN` | `bool` |
| `id` com `AUTO_INCREMENT` | `_id` com `ObjectId` |
| Tabela filha | `array` ou `object` dentro do documento |
| `NULL` | `null`, ou o campo nem existir |

## Mini-exercício

Uma clínica cadastra pacientes. Para cada campo, escolha o tipo e as restrições: código do paciente, nome, CPF, data de nascimento, sexo (F, M ou não informado), celular (opcional), peso em quilos, se tem convênio, data e hora do cadastro, e o número de consultas já feitas (começa em zero).

<details><summary>Ver uma resposta</summary>

```sql
CREATE TABLE paciente (
    id            INT PRIMARY KEY AUTO_INCREMENT,
    nome          VARCHAR(100) NOT NULL,
    cpf           CHAR(11) NOT NULL,
    nascimento    DATE NOT NULL,
    sexo          CHAR(1),
    celular       VARCHAR(20),
    peso          DECIMAL(5, 2),
    tem_convenio  BOOLEAN NOT NULL DEFAULT FALSE,
    cadastrado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    consultas     INT NOT NULL DEFAULT 0,
    CONSTRAINT uq_paciente_cpf UNIQUE (cpf),
    CONSTRAINT ck_paciente_sexo CHECK (sexo IN ('F', 'M')),
    CONSTRAINT ck_paciente_peso CHECK (peso > 0),
    CONSTRAINT ck_paciente_consultas CHECK (consultas >= 0)
);
```

O sexo "não informado" é o `NULL`, que o `CHECK` deixa passar. "Número de consultas" provavelmente nem deveria ser guardado: se houver uma tabela de consultas, ele é derivado.

</details>
