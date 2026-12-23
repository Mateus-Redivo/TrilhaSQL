# Módulo 21 — Agregação

"Quanto cada cliente comprou?" No SQL, a resposta é `GROUP BY` com `JOIN`. No MongoDB, é o **pipeline de agregação**: uma linha de montagem em que cada estágio recebe os documentos do anterior, transforma e passa adiante.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Montar um pipeline com `$match`, `$group`, `$sort` e `$project`
- [ ] Usar os acumuladores `$sum`, `$avg`, `$min` e `$max`
- [ ] Abrir listas com `$unwind`
- [ ] Juntar coleções dentro do pipeline com `$lookup`

## Pré-requisitos

[Módulo 20](../modulo-20-modelagem-de-documentos/) concluído.

## Conceito

### A linha de montagem

O diagrama mostra um pipeline que soma o gasto de cada cliente.

```mermaid
flowchart LR
    A[(pedidos)] --> B["$match<br>filtra"] --> C["$unwind<br>abre os itens"] --> D["$group<br>soma por cliente"] --> E["$sort<br>ordena"] --> F[resultado]
```

| SQL | Estágio |
| --- | --- |
| `WHERE` | `$match` antes do `$group` |
| `GROUP BY` | `$group` |
| `HAVING` | `$match` depois do `$group` |
| `SELECT` | `$project` |
| `ORDER BY` | `$sort` |
| `LIMIT` | `$limit` |
| `JOIN` | `$lookup` |

### $group

```javascript
{ $group: { _id: '$categoria', produtos: { $sum: 1 }, unidades: { $sum: '$estoque' } } }
```

O `_id` é o critério do grupo, e `_id: null` junta tudo. O `$` antes do nome quer dizer "o **valor** deste campo". `$sum: 1` conta documentos.

### $unwind

Um pedido com dois itens vira dois documentos, um para cada item. É o passo que permite somar o que está dentro da lista. Documentos com a lista vazia ou ausente **somem**.

### Ordem importa

Coloque o `$match` o mais cedo possível: menos documentos seguem adiante, e ele pode usar um índice. A ordem dos grupos que saem do `$group` não é garantida: se importa, use `$sort`.

**Regra de ouro: construa o pipeline um estágio por vez, olhando a saída de cada um.**

## Exemplo guiado

- [banco.js](exemplo/banco.js): produtos e pedidos.
- [consultas.js](exemplo/consultas.js): oito relatórios, do mais simples ao `$lookup`.

Roteiro de leitura:

1. Carregue o `banco.js`.
2. Rode 1 a 3 e reescreva cada um em SQL.
3. No 4, compare o número de documentos antes e depois do `$unwind`.
4. No 6, apague estágios do fim, um a um, e veja as saídas intermediárias.
5. Rode 7 e 8.

Experimente: no bloco 5, apague o `$unwind` e leia o erro. O que o `$multiply` recebeu no lugar de um número?

## Exercícios

1. [EXERCICIO-01-estagio-por-estagio.md](exercicios/EXERCICIO-01-estagio-por-estagio.md) (fixação): prever a saída de um pipeline.
2. [EXERCICIO-02-relatorios-da-loja.md](exercicios/EXERCICIO-02-relatorios-da-loja.md) (aplicação): quatro relatórios.
3. [EXERCICIO-03-painel-do-mes.md](exercicios/EXERCICIO-03-painel-do-mes.md) (desafio): os produtos que mais faturam.

## Auto-avaliação

- [ ] Sei a diferença entre `$match` antes e depois do `$group`
- [ ] Sei o que o `_id` significa no `$group`
- [ ] Sei quando preciso de `$unwind`
- [ ] Sei depurar um pipeline estágio a estágio

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| Todos os documentos num grupo só, com `_id: 'categoria'` | Faltou o `$`: `'$categoria'` |
| `$sum` devolve 0 | O caminho está errado, ou o campo está numa lista sem `$unwind` |
| Documentos desaparecem | `$unwind` de lista vazia |
| `Unrecognized pipeline stage name` | Nome do estágio digitado errado, ou um objeto com dois estágios |

---

Anterior: [Módulo 20](../modulo-20-modelagem-de-documentos/) | Próximo: [Módulo 22 — Relacional ou não?](../modulo-22-relacional-ou-nao/)
