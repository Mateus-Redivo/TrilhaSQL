# Exercício 03 — Reajuste seguro (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 50 min | `UPDATE` com expressão, `DELETE`, `SELECT` de conferência, `INSERT` em tabelas ligadas |

## Objetivo

Atender pedidos da loja escritos em linguagem comum, atingindo exatamente as linhas certas.

## Requisitos

Recrie a loja com o [banco.sql](../exemplo/banco.sql). Para cada pedido, escreva primeiro o `SELECT` de conferência e depois o comando.

1. Os produtos de Armazenamento sobem 8%.
2. Produtos sem estoque recebem 10 unidades.
3. O pedido 13 foi pago por PIX hoje, 15/08/2026, com o código `PIX-260815-013`, no valor de 250,00. Registre o pagamento e mude a situação do pedido.
4. O cliente Felipe pediu para sair do cadastro.
5. Todos os pedidos cancelados devem ser apagados.
6. A Ana comprou mais um mousepad no pedido 14, que ainda está aberto: inclua o item com o preço atual do produto (59,90).

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-08/
    ex03-reajuste.sql
```

## Resultado esperado

```sql
SELECT id, nome, preco, estoque FROM produto WHERE categoria_id = 3 ORDER BY id;
```

```text
+----+-----------------+--------+---------+
| id | nome            | preco  | estoque |
+----+-----------------+--------+---------+
|  5 | SSD 1 TB        | 496.69 |      20 |
|  6 | Pendrive 64 GB  |  53.89 |      10 |
| 10 | HD externo 2 TB | 571.32 |       6 |
+----+-----------------+--------+---------+
```

## Critérios de aceitação

- [ ] Cada comando que altera dados tem o `SELECT` de conferência antes
- [ ] Nenhum `UPDATE` ou `DELETE` sem `WHERE`
- [ ] A consulta final devolve a tabela esperada
- [ ] Os pedidos cancelados e os itens deles não existem mais

## Dica

O item 6 não precisa de um número digitado por você para o preço: procure no `SELECT` de conferência, e depois pense se o valor deveria mudar quando o produto mudar de preço. A resposta está no módulo 04.
