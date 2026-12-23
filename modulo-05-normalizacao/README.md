# Módulo 05 — Normalização

Um modelo pode ter todas as tabelas e chaves no lugar e, mesmo assim, repetir informação por todo lado. A planilha de vendas do módulo 01 era isso: a cidade da Ana escrita em cada compra, até o dia em que uma das cópias ficou diferente. A **normalização** é um conjunto de testes, as **formas normais**, que encontram essas repetições olhando para a estrutura das tabelas, antes de um único dado entrar. É a revisão que se faz no modelo lógico antes de passar para o físico.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Reconhecer as anomalias de inserção, de atualização e de exclusão numa tabela com dados repetidos
- [ ] Identificar dependências funcionais ("saber A basta para saber B")
- [ ] Verificar se uma tabela está na 1ª, na 2ª e na 3ª forma normal, e dizer qual regra ela quebra
- [ ] Decompor uma tabela até a 3ª forma normal sem perder informação
- [ ] Explicar quando uma repetição é proposital, e não um erro de modelagem

## Pré-requisitos

[Módulo 04](../modulo-04-modelo-logico/) concluído: você transforma um modelo conceitual em tabelas com chaves primárias e estrangeiras, e sabe o que é uma chave composta.

## Conceito

### O preço de repetir: as três anomalias

Pense numa agenda de papel em que, a cada ligação que você recebe, você anota o nome, o telefone e o endereço de quem ligou. Três coisas ruins acontecem com o tempo, e cada uma tem nome:

| Anomalia | Na agenda | Na tabela `item_bruto` do exemplo |
| --- | --- | --- |
| **De atualização** | O amigo mudou de casa, e o endereço está em 30 anotações. Você corrige 29 | A Ana mudou de cidade, e a cidade dela está em 4 linhas. Corrigir uma deixa a Ana morando em duas cidades |
| **De inserção** | Você quer guardar o endereço de alguém que ainda não te ligou, e não há onde | Um produto novo, que ainda não foi vendido, não cabe: a chave pede um pedido |
| **De exclusão** | Você apaga as anotações de ligações antigas e perde o endereço de quem só ligou uma vez | Apagar o único pedido com Pendrive apaga a informação de que o Pendrive existe |

As três vêm da mesma causa: **informações sobre coisas diferentes (o pedido, o cliente, o produto) guardadas na mesma linha**.

### Dependência funcional: "saber A basta para saber B"

A ferramenta para encontrar essa mistura é a **dependência funcional**. Dizemos que B depende de A (escrito `A → B`) quando, sabendo A, só existe um B possível. Na `item_bruto`:

```text
cliente_email            → cliente_nome, cliente_cidade     (o e-mail diz quem é o cliente)
pedido_id                → data_pedido, cliente_email       (o número diz de quando e de quem é o pedido)
produto                  → categoria                        (o produto diz a sua categoria)
(pedido_id, produto)     → quantidade, preco_unitario       (só o par diz quanto e por quanto)
```

Numa tabela bem feita, **tudo depende da chave primária, e só dela**. Na `item_bruto`, cuja chave é (`pedido_id`, `produto`), só a última linha acima obedece. As outras três são as informações que estão no lugar errado.

### Primeira forma normal (1FN): um valor por célula

Uma tabela está na **1FN** quando cada célula guarda **um único valor**. Nada de listas numa coluna (`'Teclado x1; Mousepad x1'`) e nada de colunas repetidas (`produto1`, `produto2`, `produto3`).

A `pedido_planilha` do exemplo não está em 1FN: a coluna `itens` guarda uma lista. Para saber quantos mouses foram vendidos, seria preciso recortar texto. A correção é uma linha por item, que é a `item_bruto`.

### Segunda forma normal (2FN): a chave inteira

A **2FN** só pode falhar em tabelas com chave **composta**. Uma tabela está em 2FN quando está em 1FN e **nenhuma coluna depende só de uma parte da chave**.

A `item_bruto` tem chave (`pedido_id`, `produto`), e está cheia de dependências parciais: a `data_pedido` depende só do `pedido_id`; a `categoria` depende só do `produto`. A correção é separar cada grupo na sua própria tabela:

```text
item    (pedido_id, produto, quantidade, preco_unitario)     -- depende do par inteiro
pedido  (pedido_id, data_pedido, cliente_email, cliente_nome, cliente_cidade)
produto (produto, categoria)
```

### Terceira forma normal (3FN): nada além da chave

Uma tabela está em **3FN** quando está em 2FN e **nenhuma coluna depende de outra coluna que não seja a chave**. A dependência "de segunda mão" se chama **dependência transitiva**.

A tabela `pedido` acima ainda tem uma: `pedido_id → cliente_email → cliente_nome, cliente_cidade`. O nome e a cidade não são do pedido: são do cliente, e só chegam ao pedido através do e-mail. A correção é a última separação:

```text
cliente (cliente_email, cliente_nome, cliente_cidade)
pedido  (pedido_id, data_pedido, cliente_email → cliente)
```

O diagrama resume o caminho da tabela de planilha até as tabelas da loja.

```mermaid
flowchart LR
    A["pedido_planilha<br>(não normalizada:<br>lista numa célula)"] -->|"1FN: um item por linha"| B["item_bruto<br>(tudo repetido)"]
    B -->|"2FN: tirar o que depende<br>de parte da chave"| C["item<br>pedido<br>produto"]
    C -->|"3FN: tirar o que depende<br>de outra coluna"| D["item_pedido<br>pedido<br>produto<br>cliente"]
```

Repare que o resultado final é, coluna por coluna, o modelo lógico que o módulo 04 construiu a partir do modelo conceitual. Modelagem bem feita e normalização chegam ao mesmo lugar por caminhos diferentes: uma é o projeto, a outra é a inspeção.

**Regra de ouro: toda coluna depende da chave, da chave inteira e de nada além da chave.**

A frase é uma versão de um resumo clássico das três formas normais, e cada pedaço dela é uma forma: "da chave" é a 1FN (existe uma chave e um valor por célula), "da chave inteira" é a 2FN, "nada além da chave" é a 3FN.

### Repetição de propósito

Nem toda repetição é erro. O `preco_unitario` da `item_pedido` parece repetir o `preco` do produto, mas não repete: ele guarda um fato diferente, o preço **cobrado naquele dia**, que não muda quando o produto muda de preço. Ele depende do par pedido e produto, e está em 3FN.

Às vezes a equipe também **desnormaliza** de propósito: guarda o total do pedido numa coluna, mesmo podendo calculá-lo, porque um relatório que roda o tempo todo fica mais rápido. É uma decisão consciente, com um custo: alguém passa a ser responsável por manter essa cópia certa. Normalizar é o ponto de partida; desnormalizar é uma exceção justificada.

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja normalizada do módulo 04 e, no fim, as duas tabelas "de planilha": `pedido_planilha` (não normalizada) e `item_bruto` (1FN, cheia de repetições).
- [consultas.sql](exemplo/consultas.sql): onze blocos: a 1FN, as três anomalias acontecendo na `item_bruto` e as mesmas operações sem anomalia nas tabelas normalizadas.

Roteiro de leitura:

1. Rode o `banco.sql` inteiro e compare as colunas da `item_bruto` com as tabelas `cliente`, `pedido`, `produto` e `item_pedido`.
2. Para cada coluna da `item_bruto`, escreva de que ela depende: do pedido, do cliente, do produto ou do par. É o exercício da seção "Dependência funcional".
3. Rode os blocos 1 a 8 **em ordem**. No 5, a Ana mora em duas cidades; no 6, o produto novo não entra; no 8, o Pendrive sumiu.
4. Rode os blocos 9 a 11: as mesmas três operações, sem nenhuma anomalia.

Experimente: na `item_bruto`, conserte a cidade da Ana do jeito certo, com um `UPDATE` que mude todas as linhas dela: `UPDATE item_bruto SET cliente_cidade = 'Sarandi' WHERE cliente_email = 'ana.souza@email.com';`. Quantas linhas foram afetadas? E se amanhã entrar um pedido novo da Ana digitado com a cidade antiga? A tabela normalizada teria esse problema?

## Exercícios

1. [EXERCICIO-01-em-que-forma-esta.md](exercicios/EXERCICIO-01-em-que-forma-esta.md) (fixação): classificar cinco tabelas pela forma normal e apontar a regra quebrada.
2. [EXERCICIO-02-normalizando-o-boletim.md](exercicios/EXERCICIO-02-normalizando-o-boletim.md) (aplicação): levar a planilha do boletim da escola até a 3FN.
3. [EXERCICIO-03-provocando-anomalias.md](exercicios/EXERCICIO-03-provocando-anomalias.md) (desafio): provocar as três anomalias num banco de boletim e provar que a versão normalizada não as tem.

## Auto-avaliação

- [ ] Sei dar um exemplo de cada anomalia: de atualização, de inserção e de exclusão
- [ ] Sei escrever as dependências funcionais de uma tabela como `A → B`
- [ ] Sei dizer por que uma tabela com chave simples está automaticamente em 2FN se estiver em 1FN
- [ ] Sei encontrar uma dependência transitiva e desfazê-la
- [ ] Rodei o exemplo e vi as três anomalias acontecerem na `item_bruto`
- [ ] Sei explicar por que o `preco_unitario` não é redundância

Este módulo fecha o bloco de modelagem. Antes de seguir, vale fazer a [revisão de modelagem](../revisoes/README.md), que mistura tudo o que o bloco ensinou.

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| Achar que 1FN é "não ter linhas repetidas" | 1FN é sobre as **células**: um valor em cada uma. Listas separadas por vírgula e colunas `produto1`, `produto2` quebram a 1FN |
| Procurar violação de 2FN numa tabela de chave simples | A 2FN só fala de dependência de **parte** da chave. Com chave de uma coluna só, não existe "parte" |
| Separar tabelas sem deixar a coluna de ligação | Toda decomposição precisa manter a chave estrangeira (o `cliente_email` no pedido, por exemplo), senão a informação de quem comprou o quê se perde |
| Tratar todo dado parecido como redundância | O `preco_unitario` e o `preco` parecem iguais, mas são fatos diferentes: o preço cobrado naquele dia e o preço de hoje |
| Normalizar até sobrar uma tabela por coluna | O objetivo é separar assuntos diferentes, e não colunas. Nome, e-mail e cidade do cliente dependem da mesma chave e ficam juntos |

---

Anterior: [Módulo 04](../modulo-04-modelo-logico/) | Próximo: [Módulo 06 — Modelo físico: criando tabelas](../modulo-06-modelo-fisico/)
