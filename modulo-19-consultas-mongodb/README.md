# Módulo 19 — Consultas no MongoDB

O `find` por igualdade responde pouco. Este módulo traz os operadores, a ordenação e o que o modelo de documentos tem de próprio: procurar dentro de **listas** e de **subdocumentos**.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Filtrar com operadores de comparação e lógicos
- [ ] Ordenar e paginar com `sort`, `skip` e `limit`
- [ ] Consultar e alterar listas e subdocumentos
- [ ] Explicar quando usar `$elemMatch`
- [ ] Criar um índice e conferir com `explain`

## Pré-requisitos

[Módulo 18](../modulo-18-mongodb-crud/) concluído.

## Conceito

### Os operadores

Um operador começa com `$` e vai dentro do valor:

```javascript
db.produtos.find({ preco: { $gte: 100, $lt: 1000 } });
```

| SQL | MongoDB |
| --- | --- |
| `>`, `>=`, `<`, `<=`, `<>` | `$gt`, `$gte`, `$lt`, `$lte`, `$ne` |
| `IN` | `$in` |
| `AND` | condições no mesmo objeto |
| `OR` | `$or: [ {...}, {...} ]` |
| `IS NULL` | `$exists: false` (e `null`) |
| `LIKE 'mo%'` | `/^mo/i` |
| `ORDER BY preco DESC` | `.sort({ preco: -1 })` |
| `LIMIT 2 OFFSET 2` | `.skip(2).limit(2)` |

### Fichário com divisórias

Uma ficha pode ter uma subficha (subdocumento) e uma lista grampeada. Para chegar ao que está dentro, use o caminho com ponto, entre aspas: `'medidas.peso'`. Numa lista, `{ tags: 'presente' }` procura **um elemento** igual.

| Operador | Procura ou faz |
| --- | --- |
| `$all` | A lista tem todos os valores |
| `$size` | A lista tem exatamente N elementos |
| `$push` / `$addToSet` | Acrescenta (o segundo não repete) |
| `$pull` | Remove |
| `$elemMatch` | Um mesmo elemento atende a todas as condições |

### A armadilha das listas

`{ 'itens.produto': 'Notebook', 'itens.preco': { $lt: 100 } }` devolve um pedido que tem um notebook **e** algum item abaixo de 100, que pode ser o mouse. Para exigir que seja o mesmo item:

```javascript
{ itens: { $elemMatch: { produto: 'Notebook', preco: { $lt: 100 } } } }
```

### Índices

`createIndex({ categoria: 1 })` cria um índice, como no módulo 15. No `explain`, `COLLSCAN` é a leitura da coleção inteira e `IXSCAN` é o uso do índice.

**Regra de ouro: duas condições sobre o mesmo item de uma lista pedem `$elemMatch`.**

## Exemplo guiado

- [banco.js](exemplo/banco.js): oito produtos e quatro pedidos.
- [consultas.js](exemplo/consultas.js): operadores, paginação, listas, `$elemMatch` e índice.

Roteiro de leitura:

1. Carregue o `banco.js`.
2. Rode 1 a 6, traduzindo cada um para SQL em voz alta.
3. Rode 7 a 10 e observe o que acontece com o `$addToSet` repetido.
4. No 11, explique a diferença entre os dois resultados.
5. Rode 12 e 13.

Experimente: troque `$all` por `$in` no bloco 9 e compare.

## Exercícios

1. [EXERCICIO-01-operadores.md](exercicios/EXERCICIO-01-operadores.md) (fixação): um filtro para cada pergunta.
2. [EXERCICIO-02-garimpando-a-loja.md](exercicios/EXERCICIO-02-garimpando-a-loja.md) (aplicação): vitrines ordenadas e paginadas.
3. [EXERCICIO-03-pedidos-com-listas.md](exercicios/EXERCICIO-03-pedidos-com-listas.md) (desafio): perguntas sobre listas dentro de documentos.

## Auto-avaliação

- [ ] Sei usar `$in`, `$or` e `$exists`
- [ ] Sei paginar um resultado
- [ ] Sei consultar um campo de subdocumento
- [ ] Sei quando o `$elemMatch` muda a resposta
- [ ] Sei ler `COLLSCAN` e `IXSCAN`

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `unknown top level operator: $gt` | O operador vai dentro do campo: `{ preco: { $gt: 10 } }` |
| `SyntaxError` em `medidas.peso` | Caminho com ponto precisa de aspas |
| Uma condição "some" | A mesma chave repetida no objeto: a última vence. Use `{ $gte: 1, $lt: 9 }` junto |
| Resultado inesperado em listas | Faltou `$elemMatch` |

---

Anterior: [Módulo 18](../modulo-18-mongodb-crud/) | Próximo: [Módulo 20 — Modelagem de documentos](../modulo-20-modelagem-de-documentos/)
