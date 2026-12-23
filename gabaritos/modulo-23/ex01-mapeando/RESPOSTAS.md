# Respostas — Exercício 01 do módulo 23

| # | Relacional | Documentos | Garantido? |
| --- | --- | --- | --- |
| 1 | Tabela `prato`, `restaurante_id`, `preco`, `CHECK preco > 0` | Lista `pratos` no restaurante | Sim no relacional; não nos documentos (sem validação) |
| 2 | `pedido.restaurante_id` e `item_pedido` | `restaurante` e `itens` no pedido | "Um ou mais" não é garantido em nenhum; o prato ser do mesmo restaurante também não |
| 3 | `status` com `CHECK` | campo `status` | Relacional garante os valores, não a ordem das mudanças |
| 4 | Tabela `avaliacao` | Subdocumento `avaliacao` | "Depois da entrega" não é garantido em nenhum |
| 5 | `CHECK nota BETWEEN 1 AND 5` | Só com `$jsonSchema` | Sim no relacional |

As regras não garantidas ficam para a aplicação ou para gatilhos, como os do [módulo 14b](../../../modulo-14b-gatilhos-e-procedimentos/).
