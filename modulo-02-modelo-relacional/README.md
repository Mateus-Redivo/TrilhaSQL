# Módulo 02 — O modelo relacional

Nos módulos anteriores você rodou consultas em tabelas prontas sem parar para olhar o que é, exatamente, uma tabela. Ela parece uma planilha, mas segue regras que a planilha não tem: toda coluna tem um tipo, toda linha tem um identificador que não se repete, e "não sei" tem um jeito próprio de ser guardado. Essas regras formam o **modelo relacional**, a base de todos os bancos da Parte 1. Entender cada uma delas agora evita muita consulta errada depois.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Ler a estrutura de uma tabela com `DESCRIBE` e diferenciá-la do conteúdo
- [ ] Explicar o que é uma chave primária e escolher entre chave natural, artificial e composta
- [ ] Diferenciar `NULL`, zero e texto vazio, e prever o que acontece ao comparar com `NULL`
- [ ] Usar o vocabulário do modelo: relação, tupla, atributo, domínio, grau e cardinalidade

## Pré-requisitos

[Módulo 01](../modulo-01-por-que-banco-de-dados/) concluído: você sabe por que os dados vão para um banco e diferencia banco de dados, SGBD e SQL.

## Conceito

### Estrutura e conteúdo: o formulário em branco e os preenchidos

Pense na ficha de matrícula da escola. Existe o formulário em branco, com os campos impressos: nome, data de nascimento, turma. E existem as centenas de fichas preenchidas, uma por aluno. O formulário em branco diz **como** os dados são; as fichas preenchidas **são** os dados.

Toda tabela tem essas duas partes, e o SQL tem um comando para ver cada uma:

```sql
DESCRIBE produto;       -- a estrutura: uma linha por COLUNA, com o tipo de cada uma
SELECT * FROM produto;  -- o conteúdo: uma linha por PRODUTO
```

| | Estrutura (esquema) | Conteúdo (instância) |
| --- | --- | --- |
| Na escola | O formulário em branco | As fichas preenchidas |
| Muda quando... | Alguém decide guardar uma informação nova | Um produto é cadastrado, alterado ou apagado |
| Comando para ver | `DESCRIBE produto;` | `SELECT * FROM produto;` |
| Com que frequência muda | Raramente | O tempo todo |

O resultado do `DESCRIBE` é, ele mesmo, uma tabela. Cada linha descreve uma coluna: `Field` é o nome, `Type` é o tipo, `Null` diz se ela aceita ficar vazia, `Key` marca a chave primária (`PRI`), e `Extra` mostra o `auto_increment`, que você vai entender daqui a pouco.

### O vocabulário do modelo

O modelo relacional nasceu na matemática, e os livros usam os nomes de lá. No dia a dia, quase todo mundo usa os nomes da direita. Você vai encontrar os dois:

| Nome formal | Nome do dia a dia | No exemplo |
| --- | --- | --- |
| Relação | Tabela | `produto` |
| Tupla | Linha, registro | O Teclado mecânico, com todos os seus valores |
| Atributo | Coluna, campo | `preco` |
| Domínio | Tipo da coluna | `DECIMAL(10,2)`: números com duas casas decimais |
| Grau | Quantidade de colunas | A tabela `produto` tem grau 4 |
| Cardinalidade | Quantidade de linhas | A tabela `produto` tem cardinalidade 5 (e muda a cada cadastro) |

Guarde o **domínio**: cada coluna aceita um único tipo de valor. Na coluna `preco` cabem só números; na coluna `nome`, textos de até 100 caracteres (`VARCHAR(100)`); na `uf`, exatamente 2 caracteres (`CHAR(2)`). Foi o domínio que recusou o "cento e vinte" no módulo 01. Os tipos são assunto do módulo 06.

E cuidado com a palavra **cardinalidade**: aqui ela é a quantidade de linhas de uma tabela, mas no módulo 03 ela aparece com outro sentido, falando de relacionamentos.

### Chave primária: o que identifica cada linha

Dois clientes podem ter o mesmo nome. Duas vendas podem ter o mesmo valor, no mesmo dia. Como o banco sabe de qual linha você está falando? Pela **chave primária**: uma coluna (ou um grupo de colunas) cujo valor **nunca se repete** e **nunca fica vazio**.

```sql
CREATE TABLE produto (
    id      INT PRIMARY KEY AUTO_INCREMENT,  -- a chave primária
    nome    VARCHAR(100) NOT NULL,
    ...
);
```

O banco garante as duas regras sozinho: ele recusa um segundo produto com `id = 2` (erro 1062) e recusa uma linha sem chave (erro 1048). E o `AUTO_INCREMENT` faz o banco escolher o próximo número quando você não informa o `id`.

**Regra de ouro: toda tabela tem uma chave primária, e ela identifica uma linha e só uma, para sempre.**

### Natural, artificial ou composta

Nem toda chave primária é um número inventado. Existem três jeitos de escolher:

| Tipo | O que é | Exemplo | Cuidado |
| --- | --- | --- | --- |
| Natural | Uma informação que já existe no mundo e já é única | A sigla do estado (`PR`), a placa de um carro | Precisa ser única de verdade e nunca mudar. CPF parece bom, mas nem todo cliente é brasileiro, e um erro de digitação vira uma chave errada para sempre |
| Artificial | Um número inventado só para identificar, sem significado | O `id` com `AUTO_INCREMENT` do produto | Não impede duplicatas "de verdade": dois cadastros da mesma pessoa ganham ids diferentes |
| Composta | Duas ou mais colunas que, **juntas**, não se repetem | Numa tabela de notas: aluno + disciplina + bimestre | Nenhuma coluna sozinha é única; só a combinação |

Na loja do exemplo, `produto` e `cliente` usam chave artificial, e a tabela `estado` usa a natural (`uf`). Na prática, a chave artificial é a escolha mais comum, porque nunca precisa mudar.

As colunas que **poderiam** ser chave primária são chamadas de **chaves candidatas**. O e-mail do cliente é uma: cada cliente tem um e-mail diferente. Escolhemos o `id` como chave primária, e o e-mail continua sendo uma informação que não deveria se repetir.

> **Cheiro de código.** Na tabela `cliente` do exemplo, nada impede dois clientes com o mesmo e-mail. Ele é uma chave candidata, mas o banco ainda não sabe disso. O [módulo 07 — Restrições](../modulo-07-restricoes/) ensina a declarar a regra "o e-mail não se repete".

### NULL: "não sei" não é zero nem vazio

O Bruno não informou o telefone. O que fica guardado? Nem `0`, nem um texto vazio: fica `NULL`, a **ausência de valor**. `NULL` quer dizer "não sei" ou "não se aplica". Na tabela do exemplo, a Elisa informou um telefone em branco (`''`), e isso é diferente de não informar.

| Valor | Quer dizer | Exemplo |
| --- | --- | --- |
| `NULL` | Não sei, não foi informado | O Bruno não disse o telefone |
| `''` (texto vazio) | Informou, e a resposta é "nada" | A Elisa deixou o campo em branco no cadastro |
| `0` | Informou, e o número é zero | O Pendrive tem estoque zero: sabemos que não há nenhum |

Por ser "não sei", o `NULL` tem uma regra que pega todo mundo: **qualquer comparação com `NULL` dá "não sei"**, e nunca "verdadeiro". "O telefone do Bruno é igual a nada?" Não sei, porque não sei qual é o telefone dele. Por isso esta consulta não encontra ninguém:

```sql
SELECT nome FROM cliente WHERE telefone = NULL;   -- vazio, sempre
SELECT nome FROM cliente WHERE telefone IS NULL;  -- Bruno e Diego
```

Para procurar `NULL`, o SQL tem um operador próprio, o `IS NULL`, que o módulo 09 apresenta junto com os outros filtros. A coluna `Null` do `DESCRIBE` diz se a coluna aceita `NULL`: só o `telefone` diz `YES`.

### A ordem das linhas não é garantida

Uma tabela é um conjunto de linhas, e conjunto não tem ordem. Até agora, os `SELECT` devolveram as linhas na ordem em que foram cadastradas, mas isso é coincidência do jeito que o MySQL guarda os dados, e não uma promessa. Quando a ordem importa, você pede: é o `ORDER BY` do módulo 09.

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): três tabelas da loja: `produto` e `cliente`, com chave artificial, e `estado`, com chave natural.
- [consultas.sql](exemplo/consultas.sql): doze blocos em três partes: estrutura e conteúdo, a chave primária em ação e o `NULL`.

Roteiro de leitura:

1. Rode o `banco.sql` inteiro no Workbench.
2. Rode as consultas 1 a 3. Compare o `DESCRIBE produto` com o `CREATE TABLE produto` do `banco.sql`: cada linha do `DESCRIBE` corresponde a uma linha do `CREATE`.
3. Rode as tentativas 4, 5 e 8 e leia as mensagens: duas repetem uma chave (`Duplicate entry`), uma deixa a chave vazia (`cannot be null`).
4. Rode a 6 e a 7: sem informar o `id`, o produto novo ganhou o número 6.
5. Rode as consultas 9 a 12 e explique, com suas palavras, por que a 10 não encontrou ninguém e a 12 encontrou só a Elisa.

Experimente: rode `SELECT NULL = NULL;` e depois `SELECT 1 = 1;`. O primeiro devolve `NULL`, e não `1` (verdadeiro). Por que "não sei" igual a "não sei" continua sendo "não sei"? Depois rode `SELECT NULL + 10;` e explique o resultado com a mesma ideia.

## Exercícios

1. [EXERCICIO-01-anatomia-de-uma-tabela.md](exercicios/EXERCICIO-01-anatomia-de-uma-tabela.md) (fixação): ler a estrutura e o conteúdo de uma tabela e dar nome a cada parte.
2. [EXERCICIO-02-escolhendo-a-chave.md](exercicios/EXERCICIO-02-escolhendo-a-chave.md) (aplicação): escolher a chave primária de seis tabelas, com justificativa.
3. [EXERCICIO-03-prevendo-o-banco.md](exercicios/EXERCICIO-03-prevendo-o-banco.md) (desafio): prever as respostas do banco da clínica veterinária e conferir rodando.

## Auto-avaliação

- [ ] Sei explicar a diferença entre o resultado do `DESCRIBE` e o do `SELECT *`
- [ ] Sei dizer o grau e a cardinalidade de uma tabela que estou vendo
- [ ] Sei as duas regras da chave primária e o que o banco faz quando alguém as quebra
- [ ] Sei dar um exemplo de chave natural, de artificial e de composta
- [ ] Sei explicar por que `WHERE telefone = NULL` não encontra ninguém
- [ ] Sei a diferença entre `NULL`, `''` e `0`

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1062. Duplicate entry '2' for key 'produto.PRIMARY'` | Você informou um `id` que já existe. Deixe o `id` de fora do `INSERT` e o `AUTO_INCREMENT` escolhe |
| `Error Code: 1048. Column 'uf' cannot be null` | Toda chave primária é obrigatória: uma linha sem identificador não pode existir |
| `WHERE telefone = NULL` não encontra nada, mesmo com clientes sem telefone | Comparar com `NULL` dá "não sei", nunca verdadeiro. Use `IS NULL` |
| Consulta devolvendo as linhas "fora de ordem" | Sem `ORDER BY`, o banco não promete ordem nenhuma |
| Escolher o nome como chave primária | Nomes se repetem e mudam. Use uma chave artificial, ou uma natural que seja única e estável de verdade |

---

Anterior: [Módulo 01](../modulo-01-por-que-banco-de-dados/) | Próximo: [Módulo 03 — Modelo conceitual](../modulo-03-modelo-conceitual/)
