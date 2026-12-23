# Exercício 02 — Escolhendo a chave (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 40 min | chave primária, natural, artificial, composta, chave candidata |

## Objetivo

Decidir a chave primária de tabelas de verdade. Não existe uma resposta única para todas, mas existem escolhas que quebram no primeiro mês de uso. O objetivo é saber justificar a sua.

## As tabelas

Para cada tabela, as colunas são as informações que o sistema precisa guardar. Você pode acrescentar uma coluna `id` se decidir por uma chave artificial.

| # | Tabela | Colunas |
| --- | --- | --- |
| 1 | `veiculo` de um estacionamento | placa, modelo, cor, dono |
| 2 | `aluno` de uma escola | nome, data de nascimento, CPF, e-mail, turma |
| 3 | `nota` de uma escola | aluno, disciplina, bimestre, valor |
| 4 | `pais` de um cadastro internacional | sigla de 2 letras (BR, AR, PT...), nome |
| 5 | `sessao` de um cinema | filme, sala, data, horário |
| 6 | `mensagem` de um aplicativo de chat | remetente, destinatário, texto, momento do envio |

## Parte 1: a decisão

| # | Chave primária escolhida | Natural, artificial ou composta? | Outras chaves candidatas | Por que não usar a coluna mais "óbvia"? |
| --- | --- | --- | --- | --- |
| 1 | | | | |
| 2 | | | | |
| 3 | | | | |
| 4 | | | | |
| 5 | | | | |
| 6 | | | | |

## Parte 2: perguntas

**a)** Na tabela 1, a placa parece a chave natural perfeita. Pense em uma situação real em que ela deixa de ser única ou muda. A sua escolha resiste a essa situação?

**b)** Na tabela 2, o CPF identifica uma pessoa. Dê dois motivos para, mesmo assim, preferir um `id` artificial como chave primária.

**c)** Na tabela 3, por que nenhuma coluna sozinha serve de chave? Qual combinação serve? Existe alguma combinação de **duas** colunas que já baste?

**d)** Na tabela 6, duas mensagens podem ter o mesmo remetente, o mesmo destinatário e o mesmo momento (até o segundo)? O que isso diz sobre usar essas três colunas como chave composta?

## Critérios de aceitação

- [ ] As seis tabelas com chave escolhida, tipo e justificativa
- [ ] Pelo menos uma chave natural, uma artificial e uma composta entre as seis
- [ ] As quatro perguntas respondidas

## Dica

Para cada candidata, faça duas perguntas: "pode existir duas linhas com esse mesmo valor?" e "esse valor pode mudar algum dia?". Se alguma resposta for "sim", ela não é uma boa chave primária.
