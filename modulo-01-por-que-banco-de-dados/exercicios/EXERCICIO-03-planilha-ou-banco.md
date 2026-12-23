# Exercício 03 — Planilha ou banco? (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 40 min | quando usar um banco, redundância, acesso simultâneo, regras, permissões |

## Objetivo

Decidir com critério. Banco de dados não é sempre a resposta certa, e planilha não é sempre a errada. Você vai analisar oito situações reais e escolher a ferramenta, justificando com os sinais do README ("Quando a planilha basta").

## As situações

1. A lista de compras do mês da sua casa, que só você edita.
2. O cadastro de clientes de uma loja virtual com 40 mil clientes e vendas o dia inteiro.
3. As notas de uma turma de 35 alunos, lançadas só pelo professor da disciplina, uma vez por bimestre.
4. As notas de uma escola com 2 mil alunos, em que cada professor lança as notas da sua disciplina e a secretaria emite boletins.
5. O orçamento de uma festa de aniversário, dividido entre três amigos.
6. O estoque de um mercado com cinco caixas, que vendem ao mesmo tempo e precisam dar baixa no estoque a cada venda.
7. O controle de horas de estágio que você mesmo preenche para entregar à coordenação.
8. O sistema de agendamento de uma clínica, em que recepcionistas marcam consultas, médicos veem a própria agenda e pacientes não podem ver as consultas de outros pacientes.

## Parte 1: a decisão

| # | Planilha ou banco? | Sinais que pesaram na decisão |
| --- | --- | --- |
| 1 | | |
| 2 | | |
| 3 | | |
| 4 | | |
| 5 | | |
| 6 | | |
| 7 | | |
| 8 | | |

Na coluna "Sinais", use os cinco sinais do README: muitos dados, várias pessoas ao mesmo tempo, dados que se repetem e precisam concordar, regras que não podem ser quebradas, perguntas frequentes. Uma situação pode ter vários sinais, ou nenhum.

## Parte 2: o que daria errado

Escolha **duas** situações em que você respondeu "banco" e, para cada uma, descreva um problema concreto que aconteceria se ela fosse controlada numa planilha. Use o tipo de problema (redundância, inconsistência, dado inválido, várias pessoas ao mesmo tempo, quem pode ver o quê) e dê um exemplo com dados inventados, como os da `vendas.csv`.

## Perguntas

**a)** As situações 3 e 4 falam de notas. Por que a resposta pode ser diferente para as duas?

**b)** Na situação 8, qual dos problemas da planilha seria o mais grave, e por quê?

**c)** Dê um exemplo seu, fora desta lista, de algo que começa bem numa planilha e, com o tempo, deveria virar um banco. O que mudaria para ele passar do ponto?

## Critérios de aceitação

- [ ] As oito situações decididas, cada uma com pelo menos um sinal ou com a justificativa de não haver nenhum
- [ ] As duas descrições da Parte 2 com o tipo de problema e um exemplo concreto
- [ ] As três perguntas respondidas

## Dica

Não existe resposta única para todas as linhas. O que vale é a justificativa: "banco, porque é grande" é fraco; "banco, porque cinco caixas dão baixa no mesmo estoque ao mesmo tempo e uma cópia do arquivo apagaria a venda da outra" é forte.
