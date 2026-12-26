# Módulo 23 — Estudo de caso: sistema de entregas

Um mesmo problema, do levantamento ao banco, resolvido nos dois mundos. Nada de novo para aprender: é a hora de ver as peças juntas e comparar.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Ir do texto do cliente ao modelo conceitual, lógico e físico
- [ ] Modelar o mesmo sistema em documentos
- [ ] Comparar as duas soluções consulta por consulta
- [ ] Revisar um modelo e apontar problemas

## Pré-requisitos

[Módulo 22](../modulo-22-relacional-ou-nao/) concluído.

## Conceito

### O pedido do cliente

> "Os restaurantes cadastram os pratos do cardápio, com preço. O cliente faz um pedido em um restaurante, com um ou mais pratos, e informa o endereço de entrega. O pedido passa por recebido, em preparo, a caminho e entregue, e pode ser cancelado. Depois da entrega, o cliente pode avaliar o pedido com uma nota de 1 a 5."

### Conceitual

O diagrama está em duas partes, para não cruzar linhas. O ● marca o identificador, e o ○, os demais atributos. A primeira parte mostra quem faz e quem recebe o pedido, e a avaliação, que depende dele (entidade fraca).

```mermaid
flowchart LR
    C["Cliente"] ---|"(1,1)"| R1{"faz /<br>é feito por"}
    R1 ---|"(0,n)"| P["Pedido"]
    T["Restaurante"] ---|"(1,1)"| R2{"recebe /<br>é feito a"}
    R2 ---|"(0,n)"| P
    P ===|"(1,1)"| R5{"recebe /<br>avalia"}
    R5 ===|"(0,1)"| V[["Avaliação"]]
    C --- C1(["● e-mail"])
    C --- C2(["○ nome"])
    T --- T1(["● código"])
    T --- T2(["○ nome"])
    T --- T3(["○ cidade"])
    P --- P1(["● número"])
    P --- P2(["○ data e hora"])
    P --- P3(["○ endereço de entrega"])
    P --- P4(["○ situação"])
    V --- V1(["○ nota"])
    V --- V2(["○ comentário"])
```

A segunda parte mostra o cardápio e os itens. O item é uma entidade associativa entre pedido e prato.

```mermaid
flowchart LR
    P["Pedido"] ---|"(0,n)"| R4
    subgraph I ["Item"]
        R4{"contém /<br>aparece em"}
    end
    R4 ---|"(1,n)"| M["Prato"]
    R4 --- A1(["○ quantidade"])
    R4 --- A2(["○ preço unitário"])
    M ---|"(0,n)"| R3{"é oferecido por /<br>oferece"}
    R3 ---|"(1,1)"| T["Restaurante"]
    M --- M1(["● código"])
    M --- M2(["○ nome"])
    M --- M3(["○ preço"])
    M --- M4(["○ disponível"])
```

### Lógico

As linhas abaixo mostram como o conceitual virou tabelas.

```mermaid
erDiagram
    direction LR
    cliente ||--o{ pedido : "faz / é feito por"
    restaurante ||--o{ pedido : "recebe / é feito a"
    restaurante ||--o{ prato : "oferece / pertence a"
    pedido ||--|{ item_pedido : "contém / está em"
    prato ||--o{ item_pedido : "aparece em / refere-se a"
    pedido ||--o| avaliacao : "recebe / avalia"
    cliente {
        int id PK
        varchar nome
        varchar email UK
    }
    restaurante {
        int id PK
        varchar nome
        varchar cidade
    }
    prato {
        int id PK
        int restaurante_id FK
        varchar nome
        decimal preco
        boolean disponivel
    }
    pedido {
        int id PK
        int cliente_id FK
        int restaurante_id FK
        datetime data_hora
        varchar endereco
        varchar status
    }
    item_pedido {
        int pedido_id PK,FK
        int prato_id PK,FK
        int quantidade
        decimal preco_unitario
    }
    avaliacao {
        int pedido_id PK,FK
        tinyint nota
        varchar comentario
    }
```

### Documentos

O cardápio fica dentro do restaurante. O pedido leva itens, endereço, avaliação e uma cópia do nome do restaurante. O cliente é referência.

```javascript
{ _id: 1, clienteId: 1, restaurante: { id: 1, nome: 'Cantina Bela' }, status: 'ENTREGUE',
  itens: [ { prato: 'Lasanha', quantidade: 2, preco: 42 } ],
  avaliacao: { nota: 5 } }
```

### A comparação

| Ponto | Relacional | Documentos |
| --- | --- | --- |
| Tela do pedido | Quatro tabelas, três junções | Um documento |
| Nota de 1 a 5 | `CHECK` | Precisa de validação escrita |
| Restaurante muda de nome | Um `UPDATE` | Atualizar as cópias, ou aceitar o nome da época |
| Relatório novo | Uma consulta nova | Um pipeline, às vezes com `$lookup` |

**Regra de ouro: não há modelo certo sem as consultas na mesa.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql) e [consultas.sql](exemplo/consultas.sql): versão relacional.
- [banco.js](exemplo/banco.js) e [consultas.js](exemplo/consultas.js): versão em documentos.

Roteiro de leitura:

1. Releia o pedido do cliente e sublinhe os substantivos e os verbos.
2. Compare com o conceitual e o lógico.
3. Rode as duas versões, pergunta por pergunta, lado a lado.
4. Explique o `COALESCE` da consulta 4 e por que o terceiro restaurante não aparece no MongoDB.
5. Corrija, com `$jsonSchema`, o problema da consulta 5 do MongoDB.

Experimente: mude o preço da lasanha nas duas versões e confira o pedido 1.

## Exercícios

1. [EXERCICIO-01-mapeando.md](exercicios/EXERCICIO-01-mapeando.md) (fixação): relacionar cada parte do modelo com o banco.
2. [EXERCICIO-02-cupom.md](exercicios/EXERCICIO-02-cupom.md) (aplicação): acrescentar cupons de desconto nas duas versões.
3. [EXERCICIO-03-revisao.md](exercicios/EXERCICIO-03-revisao.md) (desafio): revisar um modelo com problemas.

## Auto-avaliação

- [ ] Sei explicar cada tabela a partir do texto do cliente
- [ ] Sei explicar o que foi embutido e por quê
- [ ] Sei dizer onde cada solução é mais trabalhosa
- [ ] Sei revisar um modelo com um roteiro

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| Pedido sem `preco_unitario` | O total de pedidos antigos muda quando o cardápio muda |
| `SUM` inflado depois de juntar itens e avaliação | A junção multiplicou as linhas. Some os itens antes |
| Copiar a estrutura relacional no MongoDB | Muitas coleções e `$lookup` para montar uma tela |

---

Anterior: [Módulo 22](../modulo-22-relacional-ou-nao/) | Próximo: [Módulo 24 — Projeto integrador](../modulo-24-projeto-integrador/)
