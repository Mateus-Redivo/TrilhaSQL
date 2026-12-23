# Respostas — Exercício 03 da introdução

Não existe resposta única: cada aluno escolhe a sua situação. Abaixo, um exemplo completo, para comparar a profundidade, e não o conteúdo.

## Parte 1 (exemplo: um campeonato de futebol da escola)

O campeonato tem uma lista de times, e cada linha da lista é um time. As colunas dizem o número do time, o nome, a turma que ele representa e a cor da camisa. Todos os times têm as mesmas colunas: isso é uma **tabela**.

O nome do time não serve para identificá-lo, porque duas turmas podem escolher o mesmo nome ("Galáticos") e um time pode mudar de nome no meio do campeonato. Por isso cada time recebe um número na inscrição, que não se repete e não muda: a **chave primária**.

Existe também a lista de jogadores. Cada jogador tem o número de inscrição dele, o nome, a posição e o **número do time** em que joga. Esse número do time aponta para a lista de times: é uma **chave estrangeira**. Com ela, não é preciso copiar o nome e a cor do time na linha de cada jogador.

Uma **regra** que o banco deveria recusar: um jogador inscrito num time que não existe (número de time 99). Outra: um jogador inscrito em dois times ao mesmo tempo.

## Parte 2

`time`

| numero (chave primária) | nome | turma | cor |
| --- | --- | --- | --- |
| 1 | Galáticos | 2A | azul |
| 2 | Tsunami | 2B | vermelho |
| 3 | Galáticos | 3A | preto |

`jogador`

| inscricao (chave primária) | nome | posicao | numero_do_time (chave estrangeira) |
| --- | --- | --- | --- |
| 101 | Lucas | goleiro | 1 |
| 102 | Rafael | atacante | 1 |
| 103 | Diego | zagueiro | 2 |

Repare que os dois times chamados "Galáticos" convivem sem confusão, porque o que os identifica é o número.

## Parte 3

A súmula de cada jogo. Um jogo teve dois gols e nenhum cartão; outro teve cinco gols, três cartões amarelos, uma expulsão, uma substituição por lesão e uma observação do árbitro sobre a chuva. Numa tabela, seria preciso prever colunas para tudo o que **pode** acontecer, e a maioria ficaria vazia na maior parte dos jogos. Como documento, cada súmula guarda só o que aconteceu naquele jogo.
