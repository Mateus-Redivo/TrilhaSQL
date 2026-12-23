# Módulo 06 — Modelo físico: criando tabelas

O modelo lógico diz quais tabelas e colunas existem. O banco ainda não sabe disso: falta dizer, na língua dele, que tipo de dado cabe em cada coluna e criar tudo. Esse é o **modelo físico**, e ele se escreve em SQL, no dialeto do MySQL. A partir daqui, cada erro de modelagem deixa de ser um desenho torto e passa a ser um dado errado gravado.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Criar bancos e tabelas com `CREATE`
- [ ] Escolher o tipo de cada coluna e justificar a escolha
- [ ] Conferir a estrutura criada com `SHOW TABLES`, `DESCRIBE` e `SHOW CREATE TABLE`
- [ ] Evoluir uma tabela com `ALTER TABLE` e apagar com `DROP TABLE`

## Pré-requisitos

[Módulo 05](../modulo-05-normalizacao/) concluído: você tem um modelo lógico normalizado. Do [módulo 02](../modulo-02-modelo-relacional/), a chave primária e o `NULL`.

## Conceito

### A planta vira obra

O modelo lógico é a planta baixa. O físico é a obra: agora é preciso escolher o material de cada parede. Na tabela, o material é o **tipo** da coluna, e ele decide o que entra, quanto espaço ocupa e como o dado é comparado e ordenado.

### CREATE DATABASE e CREATE TABLE

```sql
CREATE DATABASE loja;
USE loja;

CREATE TABLE produto (
    id      INT PRIMARY KEY AUTO_INCREMENT,
    nome    VARCHAR(100),
    preco   DECIMAL(10, 2),
    estoque INT
);
```

Cada linha entre parênteses é uma coluna: **nome, tipo e, se houver, o que mais vale para ela**. As linhas são separadas por vírgula, e a última não leva. `PRIMARY KEY` marca a chave primária, e `AUTO_INCREMENT` faz o banco numerar sozinho. Este módulo usa só a chave primária; as outras regras são o módulo 07.

### Os tipos que você vai usar

| Tipo | Guarda | Exemplo na loja |
| --- | --- | --- |
| `INT` | Número inteiro | `estoque`, `quantidade`, os `id` |
| `DECIMAL(10, 2)` | Número exato: 10 dígitos, 2 depois da vírgula | `preco` |
| `VARCHAR(n)` | Texto de até `n` caracteres | `nome`, `email` |
| `CHAR(n)` | Texto de tamanho fixo | `uf` (sempre 2) |
| `TEXT` | Texto longo, sem limite prático | uma descrição |
| `DATE` | Dia | `data_cadastro` |
| `DATETIME` | Dia e hora | `data_pedido` |
| `BOOLEAN` | Verdadeiro ou falso (guardado como 1 ou 0) | se o produto está ativo |

A lista completa, com tamanhos e os erros de cada um, está no material de apoio [tipos-e-restricoes.md](../material-apoio/tipos-e-restricoes.md).

Três perguntas resolvem a maioria das escolhas:

1. **Vou fazer conta com isso?** Se não, é texto. CPF, CEP e telefone são feitos de algarismos, mas ninguém soma dois CEPs, e um `INT` apagaria o zero da frente.
2. **É dinheiro ou precisa ser exato?** `DECIMAL`. O `FLOAT` guarda valores aproximados: três moedas de 0,10 somam `0.30000000447034836` no exemplo.
3. **É uma data?** `DATE` ou `DATETIME`, nunca texto. Como texto, `'10/01/2026'` vem antes de `'25/12/2025'` na ordenação.

### Conferindo o que foi criado

```sql
SHOW TABLES;                 -- quais tabelas existem neste banco
DESCRIBE produto;            -- colunas, tipos e chaves
SHOW CREATE TABLE produto;   -- o comando completo que recria a tabela
```

### ALTER TABLE: mudar sem perder os dados

Tabela criada não está congelada.

```sql
ALTER TABLE produto ADD COLUMN descricao TEXT;
ALTER TABLE produto MODIFY COLUMN nome VARCHAR(150);
ALTER TABLE produto RENAME COLUMN estoque TO quantidade_estoque;
ALTER TABLE produto DROP COLUMN descricao;
```

O `MODIFY` recebe a definição **inteira** da coluna: o que você não repetir, ela perde. E o banco recusa uma mudança que cortaria dados já gravados.

### DROP TABLE: não tem volta

```sql
DROP TABLE IF EXISTS moeda;
```

`DROP TABLE` apaga a estrutura e todos os dados, sem pedir confirmação. O `IF EXISTS` evita o erro quando a tabela não existe, e o `IF NOT EXISTS` faz o mesmo no `CREATE`. É por isso que todo `banco.sql` da trilha começa com `DROP DATABASE IF EXISTS`: rodar de novo recomeça do zero.

| | `ALTER TABLE` | `DROP TABLE` |
| --- | --- | --- |
| Mexe em | Parte da estrutura | A tabela inteira |
| Os dados | Continuam (menos os de colunas removidas) | Somem todos |

**Regra de ouro: escolha o tipo pelo que o dado é, e não pela aparência dele.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): cria o banco `loja` vazio.
- [consultas.sql](exemplo/consultas.sql): dezoito blocos em quatro partes: criar, testar os tipos, alterar e apagar.

Roteiro de leitura:

1. Rode o `banco.sql` e confira no painel Schemas que o banco está vazio.
2. Rode os blocos 1 a 6. No 5 e no 6, compare o erro com o aviso.
3. Rode os blocos 7 a 10 e anote o que o banco recusou, o que ele ajustou e o que aceitou.
4. Rode os blocos 11 a 16. Depois do 15, leia o comando que o banco devolveu.
5. Rode os blocos 17 e 18.

Experimente: crie uma tabela `pessoa` com o CPF como `INT` e insira `'04512398700'`. Depois faça `SELECT * FROM pessoa;`. O que aconteceu com o zero, e o que acontece com um CPF maior que 2147483647?

## Exercícios

1. [EXERCICIO-01-escolhendo-tipos.md](exercicios/EXERCICIO-01-escolhendo-tipos.md) (fixação): escolher o tipo de cada campo de uma ficha e justificar.
2. [EXERCICIO-02-criando-a-escola.md](exercicios/EXERCICIO-02-criando-a-escola.md) (aplicação): criar no MySQL as seis tabelas da escola.
3. [EXERCICIO-03-banco-fisico.md](exercicios/EXERCICIO-03-banco-fisico.md) (desafio): criar o banco da financeira e depois evoluí-lo com `ALTER TABLE`.

## Auto-avaliação

- [ ] Sei dizer quando usar `CHAR`, `VARCHAR` e `TEXT`
- [ ] Sei explicar por que preço não é `FLOAT`
- [ ] Sei por que CPF e telefone são texto
- [ ] Criei uma tabela e conferi com `DESCRIBE`
- [ ] Alterei uma tabela sem apagá-la
- [ ] Sei a diferença entre `DROP TABLE` e `DROP COLUMN`

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1050. Table 'categoria' already exists` | A tabela já foi criada. Rode o `banco.sql` para recomeçar, ou use `IF NOT EXISTS` |
| `Error Code: 1064. You have an error in your SQL syntax` num `CREATE TABLE` | Quase sempre uma vírgula sobrando antes do `)` ou faltando entre duas colunas |
| `Error Code: 1366. Incorrect decimal value` | Texto numa coluna de número. Confira a ordem das colunas no `INSERT` |
| `Error Code: 1406. Data too long for column` | O texto passa do limite do `VARCHAR(n)`, no `INSERT` ou no `ALTER TABLE` |
| `Error Code: 1051. Unknown table` | `DROP TABLE` de uma tabela que não existe. `IF EXISTS` evita o erro |

---

Anterior: [Módulo 05](../modulo-05-normalizacao/) | Próximo: [Módulo 07 — Restrições](../modulo-07-restricoes/)
