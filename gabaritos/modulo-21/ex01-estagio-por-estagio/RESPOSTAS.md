# Respostas — Exercício 01 do módulo 21

| Estágio | Documentos | O que são |
| --- | --- | --- |
| `$match` cidade | 3 | pedidos 1, 3 e 4 |
| `$unwind` | 5 | dois itens do 1, dois do 3, um do 4 |
| `$match` preço | 3 | Notebook (3999), Luminária (129), Monitor (899) |
| `$group` | 2 | por status |
| `$sort` | 2 | ordem alfabética |

Resultado:

```javascript
{ _id: 'cancelado', itens: 1 }
{ _id: 'pago', itens: 2 }
```

Em SQL, com os itens numa tabela própria:

```sql
SELECT p.status, COUNT(*) AS itens
FROM pedido p JOIN item_pedido i ON i.pedido_id = p.id
WHERE p.cidade = 'Maringá' AND i.preco >= 100
GROUP BY p.status
ORDER BY p.status;
```
