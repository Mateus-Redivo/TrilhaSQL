# Exercício 01 — Lendo um DER (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | entidade, relacionamento, cardinalidade (mín,máx), 1:1, 1:N, N:N, atributo de relacionamento |

## Objetivo

Ler um diagrama entidade-relacionamento que outra pessoa desenhou e transformar cada linha dele em frases. Antes de desenhar os seus, é preciso ler os dos outros sem errar o sentido das cardinalidades.

## O diagrama

O campeonato de futebol da escola foi modelado assim:

```mermaid
flowchart LR
    TEC[Técnico] ---|"(1,1)"| TREINA{"treina /<br>é treinado por"}
    TREINA ---|"(0,1)"| TIME[Time]
    TIME ---|"(0,1)"| JOGA{"tem no elenco /<br>joga por"}
    JOGA ---|"(11,n)"| JOG[Jogador]
    TIME ---|"(1,1)"| MAND{"é mandante em /<br>tem como mandante"}
    MAND ---|"(0,n)"| PART[Partida]
    TIME ---|"(1,1)"| VISI{"é visitante em /<br>tem como visitante"}
    VISI ---|"(0,n)"| PART
    EST[Estádio] ---|"(1,1)"| ACONT{"recebe /<br>acontece em"}
    ACONT ---|"(0,n)"| PART
    JOG ---|"(0,n)"| PARTIC{"participa de /<br>tem a participação de"}
    PARTIC ---|"(0,n)"| PART
    PARTIC --- MIN(["○ minutos jogados"])
```

Cada losango traz os dois nomes do relacionamento, um para cada sentido de leitura. Lembre: o número junto a uma entidade diz quantas ocorrências **dela** se ligam a **uma** ocorrência do outro lado.

## Parte 1: as frases

Para cada relacionamento, escreva as duas frases, uma em cada sentido, e diga o tipo (1:1, 1:N ou N:N).

| Relacionamento | Frase 1 | Frase 2 | Tipo |
| --- | --- | --- | --- |
| Técnico treina Time | Um técnico treina ... | Um time é treinado por ... | |
| Time joga por / Jogador | | | |
| Time é mandante em Partida | | | |
| Estádio acontece em / Partida | | | |
| Jogador participa de Partida | | | |

## Parte 2: perguntas

**a)** Pelo diagrama, pode existir um jogador sem time? E um técnico sem time? Aponte a cardinalidade que responde cada pergunta.

**b)** O que quer dizer o `(11,n)` do lado do Jogador? Por que o mínimo não é 0 nem 1?

**c)** Por que existem **dois** relacionamentos entre Time e Partida? O que se perderia se houvesse um só, chamado "joga"?

**d)** O atributo "minutos jogados" está pendurado no losango "participa de". Por que ele não poderia ficar na entidade Jogador? E na Partida?

**e)** Uma partida pode acontecer sem estádio definido? E um estádio pode existir sem nenhuma partida marcada?

## Critérios de aceitação

- [ ] As cinco linhas da Parte 1 com as duas frases e o tipo
- [ ] As cinco perguntas respondidas, cada uma apontando a cardinalidade usada

## Dica

Para escrever uma frase, comece pela entidade de um lado, pule o losango e leia o número que está **do outro lado**: "Um time (lado esquerdo) é mandante em (0,n) partidas (o número junto da Partida)".
