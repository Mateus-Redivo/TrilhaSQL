# Módulo 15 — Índices e desempenho

Com onze produtos, qualquer consulta é instantânea. Com dez milhões de linhas, a mesma consulta pode levar minutos, porque o banco lê a tabela inteira para achar três. O **índice** é o que evita essa leitura, e o `EXPLAIN` é como você descobre se ele está sendo usado.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Ler as colunas `type`, `key` e `rows` de um `EXPLAIN`
- [ ] Criar índices simples, compostos e únicos
- [ ] Reconhecer consultas que impedem o uso de um índice
- [ ] Explicar o custo de um índice

## Pré-requisitos

[Módulo 14b](../modulo-14b-gatilhos-e-procedimentos/) concluído.

## Conceito

### O índice remissivo

Para achar "transação" num livro de 600 páginas, você pode folhear tudo ou ir ao índice no fim, que está em ordem alfabética e aponta a página. O índice do banco é isso: uma cópia **ordenada** de uma ou mais colunas, apontando para as linhas.

```sql
CREATE INDEX idx_acesso_cliente ON acesso (cliente_id);
```

### EXPLAIN: o plano da consulta

Escreva `EXPLAIN` antes do `SELECT`. O banco não devolve os dados, devolve o plano.

| Coluna | O que diz |
| --- | --- |
| `type` | Como a tabela é lida. Do melhor para o pior: `const`, `eq_ref`, `ref`, `range`, `index`, `ALL` |
| `key` | O índice escolhido. `NULL` é nenhum |
| `rows` | Quantas linhas o banco estima examinar |

`ALL` é a varredura da tabela inteira. Numa tabela pequena é normal; numa grande, é o primeiro suspeito.

### Índice composto e a ordem das colunas

Um índice em (`cliente_id`, `data_hora`) é ordenado como uma lista telefônica por sobrenome e depois nome. Serve para buscar por cliente, ou por cliente **e** data. Não serve para buscar só por data, assim como a lista não ajuda a achar todos os "Carlos". Essa é a regra do **prefixo à esquerda**. Coloque primeiro a coluna comparada com `=`.

### Quando o índice não é usado

| Consulta | Por quê | Troque por |
| --- | --- | --- |
| `WHERE YEAR(data) = 2026` | A função esconde a coluna | `data >= '2026-01-01' AND data < '2027-01-01'` |
| `WHERE preco * 2 > 100` | Conta na coluna | `preco > 50` |
| `WHERE nome LIKE '%silva'` | Sem começo, a ordem não ajuda | Começo fixo, ou outra técnica |

O banco também ignora um índice quando a consulta pega boa parte da tabela: ler tudo sai mais barato.

### O preço

Cada índice ocupa espaço e precisa ser atualizado em todo `INSERT`, `UPDATE` e `DELETE`. `PRIMARY KEY`, `UNIQUE` e chave estrangeira já criam os seus.

**Regra de ouro: índice se cria para uma consulta que existe, e se confere com `EXPLAIN`.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja e uma tabela `acesso` com 50 mil linhas geradas.
- [consultas.sql](exemplo/consultas.sql): o mesmo `SELECT` antes e depois do índice, e os casos em que ele não é usado.

Roteiro de leitura:

1. Rode o `banco.sql` (leva alguns segundos).
2. Rode o bloco 1 e anote `type` e `rows`.
3. Crie o índice (bloco 2) e compare no bloco 3.
4. Rode os blocos 4 a 7. Antes de cada um, preveja o `type`.
5. Rode 8 a 10.

Experimente: rode `EXPLAIN SELECT * FROM acesso WHERE cliente_id > 0;`. Existe índice na coluna. Por que o banco não o usou?

## Exercícios

1. [EXERCICIO-01-lendo-explain.md](exercicios/EXERCICIO-01-lendo-explain.md) (fixação): interpretar planos e propor índices.
2. [EXERCICIO-02-indexando-a-biblioteca.md](exercicios/EXERCICIO-02-indexando-a-biblioteca.md) (aplicação): criar o índice certo para cada consulta.
3. [EXERCICIO-03-o-indice-que-nao-funciona.md](exercicios/EXERCICIO-03-o-indice-que-nao-funciona.md) (desafio): reescrever consultas que ignoram o índice.

## Auto-avaliação

- [ ] Sei dizer o que significa `type: ALL`
- [ ] Sei escolher a ordem das colunas de um índice composto
- [ ] Sei três motivos para um índice não ser usado
- [ ] Sei quais índices o banco cria sozinho
- [ ] Sei explicar por que não se indexa tudo

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `key: NULL` apesar de haver índice | Função ou conta na coluna, `LIKE '%...'`, ou a coluna não é a primeira do índice composto |
| `Error Code: 1061. Duplicate key name` | Já existe um índice com esse nome |
| `Error Code: 1062` ao criar um índice único | Os dados atuais têm repetidos |
| `Error Code: 1553. Cannot drop index: needed in a foreign key constraint` | A chave estrangeira depende daquele índice |
| Inserções cada vez mais lentas | Índices demais na tabela |

---

Anterior: [Módulo 14b](../modulo-14b-gatilhos-e-procedimentos/) | Próximo: [Módulo 16 — Usuários e segurança](../modulo-16-usuarios-e-seguranca/)
