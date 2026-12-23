# Módulo 17 — Por que NoSQL

A loja vai vender camisetas, notebooks e livros. Camiseta tem tamanho e cor; notebook tem memória e processador; livro tem autor e páginas. Numa tabela relacional, todas as linhas têm as mesmas colunas, e esse catálogo não cabe direito. Este módulo mostra o problema no MySQL, para entender o que os bancos **não relacionais** se propõem a resolver, e o que eles cobram em troca.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Descrever três formas de guardar atributos variáveis no relacional e o custo de cada uma
- [ ] Diferenciar os quatro principais tipos de banco NoSQL
- [ ] Explicar escala vertical e horizontal
- [ ] Comparar esquema na escrita com esquema na leitura

## Pré-requisitos

[Módulo 16](../modulo-16-usuarios-e-seguranca/) concluído.

## Conceito

### O catálogo que não cabe

| Jeito | Como é | Problema |
| --- | --- | --- |
| Uma coluna por atributo | Muitas colunas, quase todas `NULL` | Cada atributo novo exige `ALTER TABLE` |
| EAV (entidade, atributo, valor) | Uma linha por atributo | Tudo vira texto, sem regras, e remontar exige muitos `JOIN` |
| Coluna `JSON` | Um documento dentro da linha | Flexível, mas o banco quase não confere o conteúdo |

```sql
SELECT nome, atributos->>'$.cor' FROM produto_json;
```

### NoSQL: "não só SQL"

| Tipo | Guarda | Bom para | Exemplo |
| --- | --- | --- | --- |
| Documento | Fichas com campos livres | Catálogo, cadastro, conteúdo | MongoDB |
| Chave e valor | Um valor por chave | Sessão, cache | Redis |
| Colunar (família de colunas) | Linhas enormes e esparsas | Grande volume de escrita | Cassandra |
| Grafo | Nós e ligações | Redes sociais, recomendação | Neo4j |

A trilha segue com os bancos de **documentos**.

### Escala: um armário maior ou mais armários

**Escala vertical** é trocar o servidor por um mais forte. **Horizontal** é espalhar os dados em vários servidores. Bancos relacionais escalam bem na vertical e sabem replicar para leitura; dividir as tabelas entre servidores é trabalhoso, por causa dos `JOIN` e das transações. Muitos bancos NoSQL nasceram para a escala horizontal.

Quando os dados estão em vários servidores e a rede falha entre eles, é preciso escolher: responder com o que se tem (**disponibilidade**) ou recusar até ter certeza (**consistência**). É a ideia do **teorema CAP**. Alguns bancos abrem mão de parte das garantias **ACID** em favor do que se chama **BASE**: disponível quase sempre, consistente depois de um tempo.

### Onde mora o esquema

| | Esquema na escrita | Esquema na leitura |
| --- | --- | --- |
| Quem confere | O banco, ao gravar | O programa, ao ler |
| Mudar a estrutura | `ALTER TABLE` | Começar a gravar diferente |
| Risco | Rigidez | Dados antigos e novos convivendo |

"Sem esquema" não existe: se o programa espera um campo `cor`, há um esquema, só que escrito no programa.

**Regra de ouro: NoSQL não é "o moderno". É uma troca, e você precisa saber o que está entregando.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): o mesmo catálogo modelado dos três jeitos.
- [consultas.sql](exemplo/consultas.sql): o que cada jeito facilita e o que deixa passar.

Roteiro de leitura:

1. Rode o `banco.sql` e compare as três estruturas.
2. Rode os blocos 1 a 3.
3. Rode 4 e 5: o banco aceitou `'muita'` como memória.
4. Rode 6 a 8 e explique por que o boné preto não apareceu.

Experimente: acrescente um fone de ouvido com o atributo "sem fio" nos três jeitos. Quantos comandos cada um pediu?

## Exercícios

1. [EXERCICIO-01-qual-tipo-de-banco.md](exercicios/EXERCICIO-01-qual-tipo-de-banco.md) (fixação): escolher o tipo de banco para cada necessidade.
2. [EXERCICIO-02-tres-jeitos-no-mysql.md](exercicios/EXERCICIO-02-tres-jeitos-no-mysql.md) (aplicação): consultar o catálogo nos três modelos.
3. [EXERCICIO-03-onde-o-esquema-mora.md](exercicios/EXERCICIO-03-onde-o-esquema-mora.md) (desafio): encontrar dados sujos num catálogo flexível.

## Auto-avaliação

- [ ] Sei explicar o problema do catálogo
- [ ] Sei dar um uso para cada um dos quatro tipos
- [ ] Sei a diferença entre escala vertical e horizontal
- [ ] Sei explicar o que "sem esquema" realmente quer dizer

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| Achar que NoSQL substitui o relacional | São ferramentas para problemas diferentes |
| Guardar tudo em `JSON` | Perde tipos, chaves estrangeiras e `CHECK` no que deveria ser coluna |
| `Error Code: 3140. Invalid JSON text` | Aspas simples ou vírgula sobrando dentro do documento |
| `->>` devolve `NULL` | O caminho não existe naquele documento, muitas vezes por erro de digitação |

---

Anterior: [Módulo 16](../modulo-16-usuarios-e-seguranca/) | Próximo: [Módulo 18 — MongoDB: documentos e CRUD](../modulo-18-mongodb-crud/)
