# Exercício 03 — Estoque em movimento (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 50 min | `$set`, `$inc`, `$unset`, `$lt`, `updateMany`, `deleteMany` |

## Objetivo

Atender pedidos da loja atingindo exatamente os documentos certos.

## Requisitos

Carregue o [banco.js do exemplo](../exemplo/banco.js). Antes de cada mudança, rode o `find` com o mesmo filtro.

1. Uma venda: 1 Notebook e 3 Camisetas saem do estoque.
2. Todo produto de informática passa a ter o campo `garantiaMeses` com 12.
3. Produtos sem estoque ganham `disponivel: false`.
4. O campo `autor` do Romance passa a se chamar `escritor`, sem apagar o valor. Procure o operador `$rename`.
5. Saem do catálogo os produtos com preço abaixo de 40.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-18/
    ex03-estoque.js
```

## Resultado esperado

```javascript
db.produtos.find({}, { _id: 0, nome: 1, estoque: 1, garantiaMeses: 1 }).sort({ nome: 1 });
```

```text
{ nome: 'Camiseta', estoque: 27 }
{ nome: 'Mouse sem fio', estoque: 40, garantiaMeses: 12 }
{ nome: 'Notebook', estoque: 3, garantiaMeses: 12 }
{ nome: 'Romance', estoque: 12 }
```

## Critérios de aceitação

- [ ] Cada mudança tem o `find` de conferência antes
- [ ] A venda usa `$inc` com número negativo
- [ ] A consulta final devolve o esperado

## Dica

`sort({ nome: 1 })` ordena pelo nome, do A ao Z.
