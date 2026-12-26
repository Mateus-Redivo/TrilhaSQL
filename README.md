# Banco de Dados: SQL e NoSQL

Bem-vindo! Este repositório é uma trilha de **banco de dados**, do zero até um sistema modelado e implementado em dois tipos de banco. Ele foi organizado como uma **sequência de módulos**: cada módulo é uma aula autocontida, com teoria, exemplos, exercícios e um checklist para você saber se está pronto para avançar.

A trilha tem duas partes. A **Parte 1** é o banco relacional: modelar os dados, criar as tabelas e conversar com o banco em SQL, usando o MySQL. A **Parte 2** é o banco não relacional: guardar documentos no MongoDB, comparando o tempo todo com o que você já sabe da Parte 1. No fim, você decide quando usar cada um.

## Público-alvo

Estudantes de tecnologia que nunca trabalharam com banco de dados, e quem já usa um banco "no automático" e quer entender por que as tabelas são organizadas do jeito que são.

## Requisitos

- **MySQL Server 8.4 LTS** e **MySQL Workbench**, para a Parte 1. O passo a passo está no [GUIA-DO-ALUNO.md](GUIA-DO-ALUNO.md).
- **MongoDB** e **mongosh**, só para a Parte 2. A instalação está no módulo 18.

**Conhecimento prévio:** não é preciso saber programar. A trilha inteira usa só SQL e o shell do MongoDB.

## Como estudar com este repositório

1. **Comece pela [introdução](modulo-00-introducao/) e siga a ordem das pastas.** A introdução explica, com analogias do dia a dia, os termos que aparecem em toda a trilha. Cada módulo assume que você concluiu o anterior.
2. Em cada módulo, **leia o README primeiro** (a teoria), depois **rode o `banco.sql`** do `exemplo/`, **rode as consultas** do `consultas.sql` uma de cada vez e só então **faça os exercícios** de `exercicios/`.
3. Use o **checklist de auto-avaliação** no fim de cada módulo. Se algum item falhar, revise antes de seguir.
4. Só consulte a pasta [gabaritos/](gabaritos/) **depois de tentar de verdade**. Errar tentando ensina mais do que ler a resposta.
5. Nunca instalou um banco de dados? Comece pelo [Guia do aluno](GUIA-DO-ALUNO.md).

## A trilha de aprendizagem

O fluxograma mostra a trilha inteira, agrupada por fase. Cada seta quer dizer "o que vem depois assume que você concluiu o anterior".

```mermaid
flowchart TD
    I["Introdução - A trilha em linguagem simples"] --> A

    subgraph A ["Abertura"]
        direction LR
        M00["00 - Preparação"] --> M01["01 - Por que um banco de dados"]
    end

    subgraph B ["Parte 1: Modelagem"]
        direction LR
        M02["02 - Modelo relacional"] --> M03["03 - Modelo conceitual"] --> M04["04 - Modelo lógico"] --> M05["05 - Normalização"]
    end

    subgraph C ["Parte 1: SQL"]
        direction LR
        M06["06 - Modelo físico"] --> M07["07 - Restrições"] --> M08["08 - INSERT, UPDATE e DELETE"] --> M09["09 - SELECT e filtros"] --> M10["10 - Funções"]
        M10 --> M11["11 - Agregação"] --> M12["12 - JOINs"] --> M13["13 - Subconsultas e views"] --> M14["14 - Transações"] --> M14B["14b - Gatilhos e procedimentos"] --> M15["15 - Índices"] --> M16["16 - Usuários e segurança"]
    end

    subgraph D ["Parte 2: NoSQL"]
        direction LR
        M17["17 - Por que NoSQL"] --> M18["18 - MongoDB: CRUD"] --> M19["19 - Consultas"] --> M20["20 - Modelagem de documentos"] --> M21["21 - Agregação"] --> M22["22 - Relacional ou não?"]
    end

    subgraph E ["Fechamento"]
        direction LR
        M23["23 - Estudo de caso"] --> M24["24 - Projeto integrador"]
    end

    A --> B --> C --> D --> E
```

| Módulo | Tema | O que você vai aprender |
| --- | --- | --- |
| [Introdução](modulo-00-introducao/) | A trilha em linguagem simples | Banco, tabela, chaves, SQL e NoSQL explicados com analogias, antes de qualquer instalação |
| [00](modulo-00-preparacao/) | Preparação do ambiente | Instalar o MySQL e o Workbench, rodar o primeiro script e a primeira consulta |
| [01](modulo-01-por-que-banco-de-dados/) | Por que um banco de dados | Os problemas de guardar dados numa planilha, comparando a mesma loja nas duas versões |
| [02](modulo-02-modelo-relacional/) | O modelo relacional | Tabela, linha, coluna, tipo, chave primária, `NULL` |
| [03](modulo-03-modelo-conceitual/) | Modelo conceitual | Entidades, atributos, relacionamentos, cardinalidade e o diagrama entidade-relacionamento na notação de Chen |
| [04](modulo-04-modelo-logico/) | Modelo lógico | Das entidades às tabelas: chave estrangeira, 1:1, 1:N e N:N, tabela associativa |
| [05](modulo-05-normalizacao/) | Normalização | Anomalias, primeira, segunda e terceira formas normais |
| [06](modulo-06-modelo-fisico/) | Modelo físico: criando tabelas | `CREATE`, `ALTER` e `DROP`, tipos de dados |
| [07](modulo-07-restricoes/) | Restrições | `PRIMARY KEY`, `FOREIGN KEY`, `NOT NULL`, `UNIQUE`, `CHECK`, `DEFAULT` |
| [08](modulo-08-insert-update-delete/) | INSERT, UPDATE e DELETE | Inserir, alterar e apagar dados, e o perigo do `WHERE` esquecido |
| [09](modulo-09-select-e-filtros/) | SELECT e filtros | `WHERE`, `LIKE`, `IN`, `BETWEEN`, `IS NULL`, `ORDER BY`, `LIMIT` |
| [10](modulo-10-funcoes-e-expressoes/) | Funções e expressões | Funções de texto, número e data, `CASE`, `COALESCE` |
| [11](modulo-11-agregacao/) | Agregação | `COUNT`, `SUM`, `AVG`, `GROUP BY`, `HAVING` |
| [12](modulo-12-joins/) | JOINs | Juntar tabelas: `INNER JOIN`, `LEFT JOIN`, auto-junção |
| [13](modulo-13-subconsultas-e-views/) | Subconsultas e views | Consulta dentro de consulta, `WITH`, `VIEW` |
| [14](modulo-14-transacoes/) | Transações | `COMMIT`, `ROLLBACK` e o "tudo ou nada" |
| [14b](modulo-14b-gatilhos-e-procedimentos/) | Gatilhos e procedimentos | `CREATE PROCEDURE`, `CALL`, `CREATE TRIGGER`, `SIGNAL`, quando não usar |
| [15](modulo-15-indices-e-desempenho/) | Índices e desempenho | Índices, `EXPLAIN`, quando o índice ajuda e quando atrapalha |
| [16](modulo-16-usuarios-e-seguranca/) | Usuários e segurança | Usuários, permissões, SQL injection e backup |
| [17](modulo-17-por-que-nosql/) | Por que NoSQL | Os limites do relacional e os tipos de banco não relacional |
| [18](modulo-18-mongodb-crud/) | MongoDB: documentos e CRUD | Instalar o MongoDB, inserir, buscar, alterar e apagar documentos |
| [19](modulo-19-consultas-mongodb/) | Consultas no MongoDB | Filtros, projeção, ordenação, arrays e subdocumentos |
| [20](modulo-20-modelagem-de-documentos/) | Modelagem de documentos | Embutir ou referenciar, validação de esquema |
| [21](modulo-21-agregacao-mongodb/) | Agregação no MongoDB | O pipeline: `$match`, `$group`, `$project`, `$unwind` |
| [22](modulo-22-relacional-ou-nao/) | Relacional ou não relacional? | Critérios de escolha e sistemas que usam os dois |
| [23](modulo-23-estudo-de-caso/) | Estudo de caso | O mesmo sistema nos dois bancos, comentado |
| [24](modulo-24-projeto-integrador/) | Projeto integrador | Você modela e implementa o seu próprio banco, do zero |

## Revisões

Cada fase tem uma [revisão](revisoes/README.md) com três exercícios que misturam o que foi ensinado nela. Não são pré-requisito de nenhum módulo.

## Estrutura de cada módulo

```text
modulo-XX-nome/
├── README.md          <- a aula: teoria, exemplo explicado, erros comuns
├── exemplo/
│   ├── banco.sql      <- recria o banco do módulo do zero: tabelas e dados
│   └── consultas.sql  <- o roteiro: uma consulta por bloco, com o resultado esperado
└── exercicios/        <- enunciados para você resolver (e arquivos de apoio, quando houver)
```

Na Parte 2, os scripts do MongoDB têm extensão `.js` e rodam no `mongosh`.

## Material de apoio

- [GUIA-DO-ALUNO.md](GUIA-DO-ALUNO.md): como instalar tudo e como rodar os scripts.
- [GLOSSARIO.md](GLOSSARIO.md): os termos de banco de dados explicados em linguagem simples.
- [material-apoio/resumo-sintaxe.md](material-apoio/resumo-sintaxe.md): cola rápida com a sintaxe de cada módulo.
- [material-apoio/como-modelar.md](material-apoio/como-modelar.md): como montar um modelo de dados, passo a passo, com os diagramas.
- [material-apoio/tipos-e-restricoes.md](material-apoio/tipos-e-restricoes.md): cada tipo de dado e cada restrição, explicados com exemplo.
- [material-apoio/modelo-bancario/](material-apoio/modelo-bancario/): um modelo maior, nos três níveis, para consulta.
- [material-apoio/rubrica-avaliacao.md](material-apoio/rubrica-avaliacao.md): como os exercícios são avaliados.
- [gabaritos/](gabaritos/): resoluções comentadas dos exercícios (use com responsabilidade).

## Licença

- **Conteúdo** (textos, exercícios e materiais didáticos): [CC BY-NC-SA 4.0](LICENSE-CONTEUDO.md). Uso e adaptação livres com crédito, sem fins comerciais, e compartilhando sob a mesma licença.
- **Código** (exemplos e scripts): [MIT](LICENSE).

Autor: [Mateus Redivo](https://github.com/Mateus-Redivo).
