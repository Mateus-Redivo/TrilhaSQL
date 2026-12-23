# Exercício 03 — Lendo resultados (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 40 min | resultado de consulta, linhas afetadas, conjunto vazio, erro |

## Objetivo

Interpretar o que o banco respondeu **sem rodar nada**, só lendo a saída. É a habilidade que você mais vai usar daqui para a frente: olhar uma resposta e saber se deu certo, se veio dado, se algo mudou.

## As saídas

Os comandos abaixo foram rodados no terminal, em ordem, logo depois do `banco.sql` do exemplo, e estas foram as respostas.

**A**

```text
mysql> SELECT nome, estoque FROM produto WHERE estoque < 10;
+----------------------+---------+
| nome                 | estoque |
+----------------------+---------+
| Monitor 24 polegadas |       8 |
| Pendrive 64 GB       |       0 |
+----------------------+---------+
2 rows in set (0.00 sec)
```

**B**

```text
mysql> SELECT * FROM produto WHERE preco > 5000;
Empty set (0.00 sec)
```

**C**

```text
mysql> UPDATE produto SET preco = 79.90 WHERE id = 2;
Query OK, 1 row affected (0.00 sec)
```

**D**

```text
mysql> UPDATE produto SET estoque = 10 WHERE id = 99;
Query OK, 0 rows affected (0.00 sec)
```

**E**

```text
mysql> SELECT COUNT(*) FROM produto WHERE estoque = 0;
+----------+
| COUNT(*) |
+----------+
|        1 |
+----------+
1 row in set (0.00 sec)
```

**F**

```text
mysql> SELECT nome, preco FROM produtos;
ERROR 1146 (42S02): Table 'loja.produtos' doesn't exist
```

**G**

```text
mysql> INSERT INTO produto (nome, preco, estoque) VALUES ('Webcam Full HD', 279.00, 5);
Query OK, 1 row affected (0.00 sec)
```

## Parte 1: classifique

Para cada saída, marque com X.

| Saída | Devolveu dados | Alterou dados | Deu erro | Nenhuma das três |
| --- | --- | --- | --- | --- |
| A | | | | |
| B | | | | |
| C | | | | |
| D | | | | |
| E | | | | |
| F | | | | |
| G | | | | |

## Parte 2: perguntas

**a)** A saída **A** tem quantas colunas e quantas linhas? E a **E**?

**b)** A **B** e a **F** não mostram nenhum produto. Qual é a diferença entre as duas? Qual delas é um problema a corrigir?

**c)** A **D** diz `Query OK`. Ela deu certo? Ela mudou alguma coisa no banco? Por quê?

**d)** A **E** devolve uma tabela com uma linha. Qual é a resposta à pergunta "quantos produtos estão sem estoque"? A tabela tem 1 linha porque existe 1 produto sem estoque, ou por outro motivo?

**e)** Depois de todos esses comandos, se alguém rodar `SELECT COUNT(*) FROM produto;`, qual número aparece? Justifique olhando as saídas.

## Critérios de aceitação

- [ ] A tabela da Parte 1 preenchida nas sete linhas
- [ ] As cinco perguntas respondidas com base nas saídas, sem rodar os comandos
- [ ] A resposta de (e) explica quais saídas mudaram a quantidade de produtos

## Dica

Olhe primeiro o rodapé de cada saída: `rows in set`, `Empty set`, `rows affected` ou `ERROR`. Ele já diz se veio dado, se algo mudou ou se deu errado. Só depois leia o resto.

## Para pensar (traga para a aula)

Na saída **D**, o banco respondeu `Query OK` para uma alteração que não encontrou nenhum produto. Se um sistema de verdade fizesse esse comando para dar baixa no estoque de uma venda, quem perceberia que nada aconteceu?
