# Módulo 13 — Subconsultas e views

"Quais produtos custam mais que a média?" tem uma pergunta dentro da outra: primeiro a média, depois a comparação. Uma **subconsulta** resolve isso num comando só. E quando uma consulta longa passa a ser usada toda hora, ela ganha um nome e vira uma **view**.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Usar subconsultas que devolvem um valor, uma lista ou uma tabela
- [ ] Usar `EXISTS` e `NOT EXISTS` e evitar a armadilha do `NOT IN` com `NULL`
- [ ] Organizar consultas em etapas com `WITH`
- [ ] Criar, usar e remover uma view

## Pré-requisitos

[Módulo 12](../modulo-12-joins/) concluído.

## Conceito

### Os formatos de subconsulta

```sql
SELECT nome, preco FROM produto
WHERE preco > (SELECT AVG(preco) FROM produto);
```

| A subconsulta devolve | Usa-se com | Exemplo |
| --- | --- | --- |
| Um valor (escalar) | `=`, `>`, `<` | Acima da média |
| Uma coluna (lista) | `IN`, `NOT IN` | Clientes com pedido aberto |
| Existe ou não | `EXISTS`, `NOT EXISTS` | Clientes sem pedido |
| Uma tabela | No `FROM`, com apelido | Média dos totais |

### Correlacionada

Quando a subconsulta usa uma coluna da consulta de fora, ela é avaliada para cada linha. "O produto mais caro **da categoria dele**" precisa saber de qual categoria se está falando.

### NOT IN e NULL

`id NOT IN (1, 2, NULL)` nunca é verdadeiro: o banco não sabe se o `id` é diferente do valor desconhecido. Se a lista vem de uma coluna que aceita `NULL`, prefira `NOT EXISTS`.

### CTE: dar nome às etapas

```sql
WITH totais AS (
    SELECT pedido_id, SUM(quantidade * preco_unitario) AS total
    FROM item_pedido GROUP BY pedido_id
)
SELECT * FROM totais WHERE total > (SELECT AVG(total) FROM totais);
```

A **CTE** (expressão de tabela comum) existe só durante o comando. Ela deixa a leitura de cima para baixo e pode ser usada mais de uma vez. Com `RECURSIVE`, ela chama a si mesma, útil para hierarquias e sequências.

### View

Uma **view** é uma consulta guardada com um nome. É como uma janela para os dados: não guarda cópia nenhuma.

| | Tabela | CTE | View |
| --- | --- | --- | --- |
| Guarda dados | Sim | Não | Não |
| Dura | Até o `DROP` | Um comando | Até o `DROP` |
| Serve para | Armazenar | Organizar uma consulta | Reaproveitar uma consulta |

**Regra de ouro: se você não entende a consulta, quebre-a em etapas com nome.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja completa.
- [consultas.sql](exemplo/consultas.sql): os quatro formatos, a armadilha do `NOT IN`, CTEs e uma view.

Roteiro de leitura:

1. Rode o `banco.sql`.
2. Rode as subconsultas 1 a 3. Execute antes, sozinha, a parte entre parênteses.
3. Rode a 4 e explique o resultado vazio.
4. Compare a 6 com a 7.
5. Rode 9 e 10 e procure a view no painel Schemas, em **Views**.

Experimente: reescreva a consulta 3 com `LEFT JOIN ... IS NULL`, do módulo 12. As duas respostas são iguais?

## Exercícios

1. [EXERCICIO-01-lendo-subconsultas.md](exercicios/EXERCICIO-01-lendo-subconsultas.md) (fixação): prever consultas com subconsultas.
2. [EXERCICIO-02-perguntas-em-duas-etapas.md](exercicios/EXERCICIO-02-perguntas-em-duas-etapas.md) (aplicação): perguntas que precisam de uma resposta intermediária.
3. [EXERCICIO-03-painel-do-streaming.md](exercicios/EXERCICIO-03-painel-do-streaming.md) (desafio): CTEs e uma view de relatório.

## Auto-avaliação

- [ ] Sei quando uma subconsulta precisa devolver um valor só
- [ ] Sei a diferença entre `IN` e `EXISTS`
- [ ] Sei explicar o resultado vazio do `NOT IN` com `NULL`
- [ ] Sei reescrever uma subconsulta do `FROM` como CTE
- [ ] Sei criar e apagar uma view

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1242. Subquery returns more than 1 row` | Usou `=` onde a subconsulta devolve várias linhas. Use `IN` ou agregue |
| `Error Code: 1248. Every derived table must have its own alias` | Faltou o apelido na subconsulta do `FROM` |
| `NOT IN` volta vazio | Há um `NULL` na lista |
| `Error Code: 1146` ao usar a CTE no comando seguinte | A CTE só existe no comando em que foi escrita |
| `Error Code: 1050` ao criar a view | Já existe. Use `CREATE OR REPLACE VIEW` |

---

Anterior: [Módulo 12](../modulo-12-joins/) | Próximo: [Módulo 14 — Transações](../modulo-14-transacoes/)
