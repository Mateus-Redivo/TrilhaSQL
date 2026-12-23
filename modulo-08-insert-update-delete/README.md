# Módulo 08 — INSERT, UPDATE e DELETE

As tabelas estão criadas e protegidas. Agora os dados mudam: um cliente se cadastra, o preço sobe, um pedido é cancelado. São três comandos curtos, e dois deles conseguem estragar a tabela inteira se você esquecer uma única linha.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Inserir uma ou várias linhas, deixando o banco cuidar do `id` e dos valores padrão
- [ ] Alterar linhas escolhidas, inclusive calculando o valor novo a partir do antigo
- [ ] Apagar linhas, respeitando as chaves estrangeiras
- [ ] Conferir o alcance de um `WHERE` antes de executar um comando que altera dados

## Pré-requisitos

[Módulo 07](../modulo-07-restricoes/) concluído: você sabe o que cada restrição recusa.

## Conceito

### INSERT

A ficha nova vai para o arquivo. Liste as colunas e, na mesma ordem, os valores:

```sql
INSERT INTO produto (nome, preco, categoria_id)
VALUES ('Cabo HDMI', 29.90, 5);
```

Coluna fora da lista recebe o `DEFAULT`, o próximo número (`AUTO_INCREMENT`) ou `NULL`. Para várias linhas, separe os parênteses por vírgula. Se uma delas for recusada, **nenhuma** entra. `SELECT LAST_INSERT_ID();` devolve o último número gerado na sua conexão, útil para cadastrar os filhos logo depois.

### UPDATE

```sql
UPDATE produto
SET preco = preco * 1.10, estoque = 20
WHERE categoria_id = 5;
```

O `SET` diz o que muda, e o `WHERE` diz **em quais linhas**. O banco responde quantas linhas mudaram: se o valor novo é igual ao antigo, a linha não conta.

### DELETE

```sql
DELETE FROM produto WHERE id = 14;
```

Apaga linhas inteiras. As chaves estrangeiras continuam valendo: o `DELETE` é recusado, se propaga ou anula, conforme o `ON DELETE`.

### O WHERE esquecido

`UPDATE cliente SET cidade = 'Maringá';` é um comando válido. Ele muda **todos** os clientes, sem pedir confirmação. A defesa é um hábito:

1. Escreva primeiro o `SELECT * FROM cliente WHERE ...`.
2. Confira se vieram exatamente as linhas que você quer mudar.
3. Só então troque o `SELECT *` por `UPDATE ... SET` ou `DELETE`, **mantendo o mesmo `WHERE`**.

O Workbench ainda ajuda com o *safe update mode*, ligado por padrão: ele recusa `UPDATE` e `DELETE` cujo `WHERE` não use uma **chave** (`Error Code: 1175`). Chave, aqui, é uma coluna com índice: a chave primária (`id`), uma coluna `UNIQUE` (o `email` do cliente) ou uma chave estrangeira (`categoria_id`). `WHERE id = 1` passa; `WHERE nome = 'Cabo HDMI'` é barrado, porque o nome do produto não é chave.

Os scripts deste módulo filtram por colunas comuns de propósito. Antes de rodá-los, desligue a proteção em **Edit > Preferences > SQL Editor > Safe Updates** e reconecte, como mostra o [guia do aluno](../GUIA-DO-ALUNO.md). No terminal, ela já vem desligada: o hábito do `SELECT` é o que vale em qualquer lugar.

| | `DELETE` | `TRUNCATE TABLE` |
| --- | --- | --- |
| Filtro | Aceita `WHERE` | Esvazia tudo |
| Numeração do `id` | Continua de onde parou | Volta a 1 |
| Tabela apontada por chave estrangeira | Linha a linha, respeitando o `ON DELETE` | Recusado (erro `1701`) |

**Regra de ouro: antes de alterar ou apagar, faça o `SELECT` com o mesmo `WHERE`.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja completa.
- [consultas.sql](exemplo/consultas.sql): inserir, alterar, apagar e, no fim, o estrago de um `WHERE` esquecido.

Roteiro de leitura:

1. Rode o `banco.sql`.
2. Rode os blocos 1 a 4. No 4, confira que o "Filtro de linha" também não entrou.
3. Rode os blocos 5 a 7 e explique o zero do 7.
4. Rode os blocos 8 a 10.
5. Rode os blocos 11 e 12 e depois o `banco.sql` de novo.

Experimente: insira um pedido novo para a Ana e, em seguida, dois itens nele usando `LAST_INSERT_ID()` como `pedido_id`. O que acontece se o segundo item usar `LAST_INSERT_ID()` depois de o primeiro ter sido inserido?

## Exercícios

1. [EXERCICIO-01-prevendo-linhas-afetadas.md](exercicios/EXERCICIO-01-prevendo-linhas-afetadas.md) (fixação): prever o efeito de oito comandos.
2. [EXERCICIO-02-povoando-a-escola.md](exercicios/EXERCICIO-02-povoando-a-escola.md) (aplicação): cadastrar os dados da escola na ordem certa.
3. [EXERCICIO-03-reajuste-seguro.md](exercicios/EXERCICIO-03-reajuste-seguro.md) (desafio): aplicar mudanças na loja sem atingir o que não devia.

## Auto-avaliação

- [ ] Sei em que ordem inserir quando há chaves estrangeiras
- [ ] Sei usar `LAST_INSERT_ID()`
- [ ] Sei explicar por que um `UPDATE` pode afetar zero linhas sem erro
- [ ] Faço o `SELECT` antes do `UPDATE` e do `DELETE`
- [ ] Sei a diferença entre `DELETE` e `TRUNCATE`

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1136. Column count doesn't match value count at row 1` | A lista de colunas e a de valores têm tamanhos diferentes |
| `Error Code: 1452` num `INSERT` | A linha mãe ainda não existe: insira primeiro a mãe |
| `Error Code: 1175. You are using safe update mode` | O Workbench barrou um `UPDATE` ou `DELETE` sem filtro por chave |
| `0 row(s) affected` quando você esperava mudar algo | O `WHERE` não encontrou nada, ou o valor já era aquele |
| Todas as linhas mudaram | Faltou o `WHERE`. Recrie o banco e adote o `SELECT` antes |

---

Anterior: [Módulo 07](../modulo-07-restricoes/) | Próximo: [Módulo 09 — SELECT e filtros](../modulo-09-select-e-filtros/)
