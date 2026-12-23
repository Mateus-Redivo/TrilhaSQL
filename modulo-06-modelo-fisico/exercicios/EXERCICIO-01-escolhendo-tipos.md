# Exercício 01 — Escolhendo tipos (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 25 min | tipos de dados, número exato, texto, data |

## Objetivo

Decidir o tipo de cada campo de uma ficha real antes de escrever qualquer `CREATE TABLE`.

## A ficha

Uma academia cadastra: número de matrícula (gerado pelo sistema), nome, CPF, data de nascimento, CEP, telefone, altura em metros, peso em quilos, valor da mensalidade, data e hora da matrícula, se o atestado médico foi entregue, sigla do estado e observações do instrutor (um texto livre).

## Requisitos

1. Para cada campo, escolha o tipo do MySQL, com o tamanho quando houver.
2. Justifique cada escolha em uma frase.
3. Um colega sugeriu: `telefone INT`, `mensalidade FLOAT` e `data_nascimento VARCHAR(10)`. Para cada um, dê um exemplo concreto do que daria errado.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-06/
    ex01-tipos.md
```

## Critérios de aceitação

- [ ] Os treze campos com tipo e justificativa
- [ ] Nenhum valor com casas decimais em tipo aproximado
- [ ] Os três problemas do colega explicados com um valor de exemplo

## Dica

Faça as três perguntas do README: vou fazer conta? Precisa ser exato? É uma data?
