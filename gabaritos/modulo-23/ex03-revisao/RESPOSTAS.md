# Respostas — Exercício 03 do módulo 23

## SQL

| Problema | O que dá errado |
| --- | --- |
| Sem chave primária | Dois pedidos com o mesmo `id` |
| Cliente repetido em cada pedido | Um e-mail corrigido num pedido e não nos outros |
| Restaurante como texto | "Cantina" e "cantina " viram dois |
| `pratos` numa coluna | Não dá para somar, filtrar ou ligar ao cardápio (quebra a 1FN) |
| `total FLOAT` | Erro de arredondamento em dinheiro |
| `data VARCHAR` | Aceita "ontem" e ordena errado |
| `status` livre | "entregue", "Entregue", "entrege" |
| Tudo aceita `NULL` | Pedido sem cliente |

A reescrita é o modelo do [banco.sql do exemplo](../../../modulo-23-estudo-de-caso/exemplo/banco.sql).

## Documento

| Problema | O que dá errado |
| --- | --- |
| Pedidos dentro do restaurante | Cresce sem limite até os 16 MB |
| Senha em texto | Vazamento expõe todas as senhas; e senha não pertence ao pedido |
| `pratos` como texto | Não dá para consultar por prato |
| `total` como texto com vírgula | `$sum` ignora |
| Sem data e sem status | Não há histórico nem acompanhamento |

A reescrita é uma coleção `pedidos`, como no [banco.js do exemplo](../../../modulo-23-estudo-de-caso/exemplo/banco.js).
