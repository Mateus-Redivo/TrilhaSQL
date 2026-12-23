# Exercício 03 — O banco conceitual (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 75 min | entidade fraca, identificador parcial, entidade associativa, atributo composto e multivalorado, nomes nos dois sentidos |

## Objetivo

Modelar um pedaço de um sistema financeiro, em que nem toda entidade se identifica sozinha e um dos relacionamentos tem vida própria. Este mesmo pedaço volta no módulo 04, como tabelas, e no 06, como `CREATE TABLE`.

## O minimundo

> Uma financeira cadastra os **clientes** com CPF, nome, data de nascimento, endereço (rua, bairro, cidade, estado e CEP) e quantos telefones o cliente quiser informar.
>
> O cliente tem pelo menos uma **conta**, corrente ou poupança, com número (que nunca se repete), data de abertura e saldo. Uma conta pode ser conjunta: vários clientes são titulares dela, e para cada um a financeira anota se é o titular ou um cotitular, e desde quando.
>
> O cliente pode contratar **empréstimos**, com data de início, valor, prazo em meses e situação. A financeira não faz dois empréstimos para o mesmo cliente no mesmo dia, e não dá número próprio ao contrato.
>
> Cada **pagamento** quita uma parcela de um empréstimo: guarda o número da parcela (1, 2, 3...), a data e o valor pago.

## Requisitos

### Parte 1: a lista

1. Liste as entidades, dizendo quais são **fracas** e de quem cada uma depende.
2. Para cada entidade, liste os atributos, marcando o identificador (ou o identificador parcial) e o tipo dos que não são simples.
3. Liste os relacionamentos com um nome para cada sentido e a cardinalidade dos dois lados.

### Parte 2: o diagrama

Desenhe o DER completo em Chen, em Mermaid (`banco-conceitual.md`) ou no draw.io. A cola dos símbolos está em [como-modelar.md](../../material-apoio/como-modelar.md).

### Parte 3: as perguntas

**a)** Por que o Empréstimo é fraco, e a Conta não?

**b)** Qual é o identificador completo de um pagamento? Escreva todos os atributos que você precisaria dizer a um atendente para apontar uma parcela.

**c)** Por que "se é titular ou cotitular" não pode ser atributo do Cliente nem da Conta?

**d)** Se a financeira passasse a dar um número único a cada contrato, o que mudaria no diagrama?

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-03/
    ex03-banco.md
    banco-conceitual.md
```

## Critérios de aceitação

- [ ] Quatro entidades, duas delas fracas, com o relacionamento que identifica cada uma marcado
- [ ] A ligação entre Cliente e Conta desenhada como entidade associativa, com os dois atributos
- [ ] Todo relacionamento com dois nomes e cardinalidade (mín,máx) nas duas pontas
- [ ] As quatro perguntas respondidas

## Dica

Para cada entidade, faça a pergunta do README: "consigo identificar esta coisa sem citar a outra?". E repare que a resposta pode depender em cadeia: se A depende de B para ser identificada, e B depende de C, quantos nomes você precisa dizer para apontar um A?

## Para pensar (traga para a aula)

Compare o seu diagrama com o do [modelo de referência](../../material-apoio/modelo-bancario/) só **depois** de terminar. O que o modelo completo acrescenta ao seu pedaço?
