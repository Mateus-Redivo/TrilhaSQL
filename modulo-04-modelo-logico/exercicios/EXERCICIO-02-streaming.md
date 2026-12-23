# Exercício 02 — Streaming de música (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 50 min | 1:N, N:N com atributos, entidade que nasce de repetição, tabela associativa, pé de galinha |

## Objetivo

Mapear um modelo com dois N:N, cada um com atributos próprios, e uma entidade que registra acontecimentos repetidos. O banco do streaming volta nos módulos 11 a 13, quando você fizer contagens e junções nele.

## O modelo conceitual

Um serviço de streaming de música foi modelado assim:

```mermaid
flowchart LR
    ART[Artista] ---|"(1,1)"| LANCA{lança}
    LANCA ---|"(0,n)"| ALB[Álbum]
    ALB ---|"(1,1)"| TEM{tem}
    TEM ---|"(1,n)"| MUS[Música]
    USU[Usuário] ---|"(1,1)"| CRIA{cria}
    CRIA ---|"(0,n)"| PLA[Playlist]
    PLA ---|"(0,n)"| CONTEM{contém}
    CONTEM ---|"(0,n)"| MUS
    CONTEM --- POS(["○ posição"])
    CONTEM --- ADI(["○ adicionada em"])
    USU ---|"(0,n)"| SEGUE{segue}
    SEGUE ---|"(0,n)"| ART
    SEGUE --- DES(["○ desde"])
    USU ---|"(1,1)"| OUVE{faz}
    OUVE ---|"(0,n)"| REP[Reprodução]
    MUS ---|"(1,1)"| TOCA{é tocada em}
    TOCA ---|"(0,n)"| REP
```

| Entidade | Atributos |
| --- | --- |
| Artista | ● código, nome, país |
| Álbum | ● código, título, ano de lançamento |
| Música | ● código, título, duração em segundos |
| Usuário | ● e-mail, nome, plano (gratuito ou premium), data de cadastro |
| Playlist | ● código, nome, criada em |
| Reprodução | ● data e hora (junto com o usuário) |

A Reprodução é uma entidade porque o mesmo usuário ouve a mesma música muitas vezes, e cada vez é um registro.

## Requisitos

### Parte 1: as tabelas

Escreva o modelo lógico em texto, uma linha por tabela, com chaves primárias e estrangeiras. Use chave artificial (`id`) nas entidades e chave composta nas associativas.

### Parte 2: o diagrama

Desenhe em pé de galinha no draw.io (`streaming-logico.drawio`).

### Parte 3: perguntas

**a)** Quantas tabelas o seu modelo tem? Quantas delas são associativas?

**b)** Onde ficam a posição da música na playlist e a data em que ela foi adicionada? E o "desde" do relacionamento "segue"?

**c)** A mesma música pode aparecer duas vezes na mesma playlist, no seu modelo? Isso é bom ou ruim para um serviço de streaming? (Não há resposta única: justifique.)

**d)** Por que a Reprodução tem uma chave artificial, e não uma chave composta por usuário e música?

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-04/
    ex02-streaming-logico.md
    streaming-logico.drawio
```

## Critérios de aceitação

- [ ] Uma tabela para cada entidade e uma para cada N:N
- [ ] Os atributos dos dois N:N estão nas tabelas associativas
- [ ] Toda chave estrangeira aponta para a chave primária da tabela certa
- [ ] O diagrama pé de galinha mostra os dois N:N como duas linhas 1:N chegando na tabela associativa

## Dica

Os dois N:N são "playlist contém música" e "usuário segue artista". Cada um vira uma tabela com as chaves dos dois lados. O relacionamento entre Usuário e Reprodução, e entre Música e Reprodução, é 1:N: a chave estrangeira vai para a Reprodução.
