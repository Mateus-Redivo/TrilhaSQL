# Respostas — Exercício 01 do módulo 03

## Parte 1

| Relacionamento | Frase 1 | Frase 2 | Tipo |
| --- | --- | --- | --- |
| Técnico treina Time | Um técnico treina 0 ou 1 time | Um time é treinado por exatamente 1 técnico | 1:1 |
| Time joga por / Jogador | Um time tem de 11 a n jogadores | Um jogador joga por 0 ou 1 time | 1:N |
| Time é mandante em Partida | Um time é mandante em 0 a n partidas | Uma partida tem exatamente 1 time mandante | 1:N |
| Estádio acontece em / Partida | Num estádio acontecem de 0 a n partidas | Uma partida acontece em exatamente 1 estádio | 1:N |
| Jogador participa de Partida | Um jogador participa de 0 a n partidas | Numa partida participam de 0 a n jogadores | N:N |

## Parte 2

**a)** Pode existir jogador sem time: o `(0,1)` junto do Time, no "joga por", diz que um jogador joga por no mínimo 0 times (um jogador sem contrato). Técnico sem time também pode: o `(0,1)` junto do Time, no "treina", diz que um técnico treina no mínimo 0 times.

**b)** Que todo time tem no mínimo 11 jogadores e não tem limite máximo. O mínimo é 11 porque é uma regra do campeonato: sem 11 jogadores, o time não pode ser inscrito. O mínimo de uma cardinalidade não precisa ser 0 ou 1; ele é o que a regra do negócio disser.

**c)** Porque o time tem dois papéis diferentes numa partida, e cada partida tem um time em cada papel. Com um relacionamento só, "joga", o modelo saberia que dois times jogaram, mas não saberia quem jogou em casa, e o placar "2 a 1" não diria quem fez os 2.

**d)** No Jogador não dá, porque ele joga muitas partidas, cada uma com uma quantidade de minutos diferente. Na Partida também não, porque cada jogador daquela partida jogou um tempo diferente. Os minutos são do par "este jogador nesta partida", ou seja, do relacionamento "participa de".

**e)** Não: o `(1,1)` junto do Estádio diz que toda partida acontece em exatamente um estádio, e ele precisa estar definido. Já um estádio pode existir sem partidas: o `(0,n)` junto da Partida permite zero.
