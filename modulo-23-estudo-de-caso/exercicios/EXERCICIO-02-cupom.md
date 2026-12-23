# Exercício 02 — Cupom (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 70 min | mudança de modelo, `ALTER TABLE`, `$set` |

## Objetivo

Acrescentar uma funcionalidade sem estragar o que já existe.

## Requisitos

O cliente pede: "quero cupons de desconto. Cada cupom tem um código único, um percentual de 1 a 50 e uma validade. Um pedido usa no máximo um cupom."

1. Desenhe a mudança no modelo lógico (Mermaid).
2. Altere a versão relacional **sem** recriar o banco. Cadastre o cupom `BEMVINDO10` (10%, válido até 31/12/2026) e aplique ao pedido 5.
3. Mostre o total do pedido 5 com o desconto.
4. Faça o mesmo na versão de documentos.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-23/
    ex02-cupom.sql
    ex02-cupom.js
```

## Resultado esperado

O total do pedido 5 passa de `78.00` para `70.20`.

## Critérios de aceitação

- [ ] Pedidos sem cupom continuam válidos
- [ ] O percentual aplicado fica registrado no pedido
- [ ] O código do cupom não se repete

## Dica

Pense no preço unitário: por que o percentual também deve ser copiado para o pedido?
