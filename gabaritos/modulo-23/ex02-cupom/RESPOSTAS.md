# Respostas — Exercício 02 do módulo 23

O diagrama mostra só o que muda no modelo lógico.

```mermaid
erDiagram
    cupom |o--o{ pedido : "é usado em / usa"
    cupom {
        int id PK
        varchar codigo UK
        tinyint percentual
        date validade
    }
    pedido {
        int id PK
        int cupom_id FK "opcional"
        tinyint desconto_percentual
    }
```

`cupom_id` aceita `NULL` porque o cupom é opcional. `desconto_percentual` é copiado para o pedido, como o preço unitário: mudar o cupom depois não altera o passado. A validade na data do pedido é regra da aplicação.

Os scripts estão em [solucao.sql](solucao.sql) e [solucao.js](solucao.js). No MongoDB, o cupom é uma coleção com índice único no código, e o pedido guarda uma cópia do código e do percentual.
