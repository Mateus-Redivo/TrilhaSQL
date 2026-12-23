# Exercício 01 — Mapeando a escola (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 40 min | regras de mapeamento, chave estrangeira, multivalorado, identificador composto, pé de galinha |

## Objetivo

Aplicar as regras de mapeamento a um modelo conceitual completo e chegar às tabelas. A escola deste exercício é a mesma que você vai criar no MySQL no módulo 06.

## O modelo conceitual

Este é o modelo da escola (o mesmo do exercício 02 do módulo 03):

```mermaid
flowchart LR
    TUR[Turma] ---|"(1,1)"| TEM{"tem /<br>está em"}
    TEM ---|"(1,40)"| ALU[Aluno]
    PRO[Professor] ---|"(1,1)"| DA{"dá /<br>é dada por"}
    DA ---|"(0,n)"| DIS[Disciplina]
    ALU ---|"(0,n)"| NOTA
    subgraph NOTA ["Nota"]
        AV{"é avaliado em /<br>avalia"}
    end
    NOTA ---|"(0,n)"| DIS
```

| Entidade | Atributos |
| --- | --- |
| Turma | ● nome + ● ano letivo (identificador composto), turno |
| Aluno | ● matrícula, nome, e-mail, data de nascimento, telefones (multivalorado), idade (derivado) |
| Disciplina | ● código, nome, carga horária |
| Professor | ● código funcional, nome, e-mail |
| Nota (associativa entre Aluno e Disciplina) | ◐ bimestre, valor |

## Requisitos

### Parte 1: as tabelas

Escreva o modelo lógico na notação em texto do README, uma linha por tabela, com as setas das chaves estrangeiras. Use uma chave primária artificial (`id`) nas tabelas que representam entidades com identificador próprio, e mantenha os identificadores do conceitual como colunas que não se repetem.

### Parte 2: o diagrama

Desenhe o modelo lógico em pé de galinha, com as colunas de cada tabela e as pontas certas em cada linha. Use um `erDiagram` do Mermaid no próprio `ex01-escola-logico.md`, ou o draw.io ([como desenhar](../../material-apoio/como-modelar.md)).

### Parte 3: as justificativas

**a)** Para onde foram os telefones do aluno? Qual é a chave primária dessa tabela?

**b)** A turma tinha um identificador composto (nome e ano letivo). Se a chave primária da tabela `turma` for um `id`, o que garante que não existirão dois "2A de 2026"?

**c)** Qual é a chave primária da tabela `nota`? Por que ela precisa das três colunas?

**d)** Onde estão a idade do aluno e a média da disciplina no seu modelo lógico?

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-04/
    ex01-escola-logico.md
```

## Critérios de aceitação

- [ ] Uma tabela para cada entidade, mais a tabela do atributo multivalorado
- [ ] Toda chave estrangeira está no lado N do seu relacionamento
- [ ] A tabela `nota` tem chave primária composta pelas três colunas certas
- [ ] Nenhuma coluna para atributos derivados
- [ ] O diagrama pé de galinha aparece desenhado e as pontas batem com as cardinalidades do conceitual

## Dica

Siga a tabela de regras do README linha por linha: primeiro uma tabela por entidade, depois os atributos, e só no fim os relacionamentos. Para cada 1:N, pergunte "qual lado é o N?" e coloque a chave estrangeira lá.
