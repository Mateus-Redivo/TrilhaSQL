# Módulo 20 — Modelagem de documentos

No relacional, a normalização diz onde cada dado mora. Nos documentos há uma escolha a cada relacionamento: **embutir** (guardar dentro) ou **referenciar** (guardar o `_id` e buscar depois). A resposta não vem dos dados sozinhos, vem de **como o sistema os usa**.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Decidir entre embutir e referenciar, e justificar
- [ ] Juntar coleções com `$lookup`
- [ ] Validar documentos com `$jsonSchema`
- [ ] Criar um índice único
- [ ] Explicar a atomicidade por documento

## Pré-requisitos

[Módulo 19](../modulo-19-consultas-mongodb/) concluído.

## Conceito

### A nota fiscal e o cadastro

A nota fiscal traz os itens escritos nela, com o preço do dia: ninguém quer que a nota de ontem mude com a tabela de hoje. O cadastro do cliente fica num arquivo só, e a nota aponta para ele. Embutir é a nota; referenciar é o cadastro.

```mermaid
flowchart LR
    A{"Os dados são lidos<br>sempre juntos?"} -->|não| R[Referenciar]
    A -->|sim| B{"A lista pode crescer<br>sem limite?"}
    B -->|sim| R
    B -->|não| C{"O mesmo dado é compartilhado<br>e muda com frequência?"}
    C -->|sim| R
    C -->|não| E[Embutir]
```

| | Embutir | Referenciar |
| --- | --- | --- |
| Leitura | Uma só | Duas, ou `$lookup` |
| Dado repetido | Sim, se for compartilhado | Não |
| Crescimento | Limitado a 16 MB por documento | Sem limite |
| Exemplo | Itens do pedido | Cliente do pedido |

### $lookup

```javascript
db.pedidos.aggregate([
  { $lookup: { from: 'clientes', localField: 'clienteId', foreignField: '_id', as: 'cliente' } }
]);
```

Traz, num campo `cliente`, a **lista** dos documentos que combinam. Se não houver nenhum, a lista vem vazia: não existe chave estrangeira, e uma referência quebrada passa sem erro.

### Regras no banco

`$jsonSchema` define campos obrigatórios, tipos e limites; `createIndex(..., { unique: true })` impede repetidos. Um documento recusado pela validação gera o erro `121`; um repetido, o `11000`.

### Atomicidade

A escrita em **um** documento é sempre tudo ou nada. É mais um motivo para embutir o que precisa mudar junto: o pedido e seus itens são gravados de uma vez.

**Regra de ouro: modele pelas consultas que o sistema faz, e não pelas tabelas que você faria.**

## Exemplo guiado

- [banco.js](exemplo/banco.js): clientes referenciados, itens embutidos.
- [consultas.js](exemplo/consultas.js): `$lookup`, preço histórico, referência quebrada, índice único e validação.

Roteiro de leitura:

1. Carregue o `banco.js` e identifique o que está embutido e o que é referência.
2. Rode 1 a 3.
3. No 4, explique por que o preço do pedido não mudou.
4. No 5, veja o que o `$lookup` devolve para um cliente que não existe.
5. Rode 6 e 7 e leia os erros.

Experimente: insira um produto com `preco: '10'` (texto) depois da validação.

## Exercícios

1. [EXERCICIO-01-embutir-ou-referenciar.md](exercicios/EXERCICIO-01-embutir-ou-referenciar.md) (fixação): decidir relacionamento por relacionamento.
2. [EXERCICIO-02-blog.md](exercicios/EXERCICIO-02-blog.md) (aplicação): modelar e consultar um blog.
3. [EXERCICIO-03-regras-no-banco.md](exercicios/EXERCICIO-03-regras-no-banco.md) (desafio): proteger uma coleção com validação e índice único.

## Auto-avaliação

- [ ] Sei três perguntas que decidem entre embutir e referenciar
- [ ] Sei ler o resultado de um `$lookup`
- [ ] Sei por que copiar o preço no pedido não é erro
- [ ] Sei criar uma validação
- [ ] Sei o que é atômico sem transação

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| Uma coleção para cada "tabela" e `$lookup` em tudo | Modelo relacional dentro do MongoDB |
| Embutir comentários, logs ou histórico sem limite | O documento cresce até estourar 16 MB |
| `MongoServerError: Document failed validation` | O documento não atende ao `$jsonSchema` |
| `$lookup` com lista vazia | `localField` e `foreignField` têm tipos diferentes (número e texto), ou a referência não existe |

---

Anterior: [Módulo 19](../modulo-19-consultas-mongodb/) | Próximo: [Módulo 21 — Agregação](../modulo-21-agregacao-mongodb/)
