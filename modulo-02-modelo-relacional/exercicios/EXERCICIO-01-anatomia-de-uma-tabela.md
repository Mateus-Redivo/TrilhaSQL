# Exercício 01 — Anatomia de uma tabela (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | estrutura e conteúdo, domínio, grau, cardinalidade, chave primária e candidata, `NULL` |

## Objetivo

Olhar uma tabela que você nunca viu e dar nome a cada parte dela, usando o vocabulário do módulo. É o que você vai fazer toda vez que abrir um banco novo.

## A tabela

Um cinema guarda os filmes na tabela `filme`. Estas são as saídas do `DESCRIBE` e do `SELECT *`:

```text
mysql> DESCRIBE filme;
+---------------+--------------+------+-----+---------+----------------+
| Field         | Type         | Null | Key | Default | Extra          |
+---------------+--------------+------+-----+---------+----------------+
| id            | int          | NO   | PRI | NULL    | auto_increment |
| titulo        | varchar(150) | NO   |     | NULL    |                |
| ano           | int          | NO   |     | NULL    |                |
| duracao_min   | int          | YES  |     | NULL    |                |
| classificacao | varchar(5)   | YES  |     | NULL    |                |
| codigo_imdb   | char(9)      | NO   |     | NULL    |                |
+---------------+--------------+------+-----+---------+----------------+

mysql> SELECT * FROM filme;
+----+-----------------------+------+-------------+---------------+-------------+
| id | titulo                | ano  | duracao_min | classificacao | codigo_imdb |
+----+-----------------------+------+-------------+---------------+-------------+
|  1 | Central do Brasil     | 1998 |         113 | 14            | tt0140888   |
|  2 | Cidade de Deus        | 2002 |         130 | 16            | tt0317248   |
|  3 | O Auto da Compadecida | 2000 |         104 |               | tt0271383   |
|  4 | Bacurau               | 2019 |        NULL | 16            | tt2762506   |
|  5 | Que Horas Ela Volta?  | 2015 |         112 | 12            | tt3742378   |
+----+-----------------------+------+-------------+---------------+-------------+
```

O `codigo_imdb` é o código de cada filme no site IMDb, que nunca se repete.

## Perguntas

**a)** Qual é o grau e qual é a cardinalidade da tabela `filme`? Qual dos dois muda quando o cinema cadastra um filme novo?

**b)** Qual é o domínio (tipo) das colunas `titulo`, `ano` e `codigo_imdb`? Por que você acha que o `codigo_imdb` é `char(9)` e o `titulo` é `varchar(150)`?

**c)** Qual coluna é a chave primária? Como você sabe, olhando só o `DESCRIBE`? Ela é natural ou artificial?

**d)** Existe outra coluna que poderia ter sido a chave primária? Como se chama uma coluna assim? E por que o `titulo` não serve?

**e)** Quais colunas aceitam `NULL`? Em qual linha aparece um `NULL`, e o que ele quer dizer?

**f)** A linha 3 tem a `classificacao` em branco, e a linha 4 tem a `duracao_min` como `NULL`. Essas duas situações querem dizer a mesma coisa? Explique.

**g)** Se o cinema cadastrar um filme sem informar o `id`, qual número ele vai receber? E se informar `id = 3`?

## Critérios de aceitação

- [ ] As sete perguntas respondidas, cada uma com base na saída mostrada
- [ ] As respostas usam os termos do módulo: grau, cardinalidade, domínio, chave primária, chave candidata

## Dica

Comece pelo `DESCRIBE`: cada linha dele é uma coluna do `SELECT`. As colunas `Null` e `Key` do `DESCRIBE` respondem sozinhas a metade das perguntas.
