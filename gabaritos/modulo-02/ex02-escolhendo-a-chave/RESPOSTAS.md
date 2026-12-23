# Respostas — Exercício 02 do módulo 02

As escolhas abaixo são as mais comuns. Outra escolha bem justificada também vale, desde que resista às perguntas da Parte 2.

## Parte 1

| # | Chave primária escolhida | Tipo | Outras chaves candidatas | Por que não a coluna mais "óbvia" |
| --- | --- | --- | --- | --- |
| 1 | `id` (novo) | Artificial | `placa` | A placa pode mudar (a troca para o padrão Mercosul mudou a de muitos carros) e pode ser digitada errada na entrada |
| 2 | `id` (novo) | Artificial | `cpf`, `email` | Nem todo aluno tem CPF cadastrado na matrícula, o CPF é dado pessoal sensível, e o e-mail muda |
| 3 | (`aluno`, `disciplina`, `bimestre`) | Composta | nenhuma | Nenhuma coluna sozinha é única: o mesmo aluno tem várias notas |
| 4 | `sigla` | Natural | `nome` | A sigla já é única, curta e estável; o nome pode mudar de grafia ou de idioma |
| 5 | `id` (novo) | Artificial | (`sala`, `data`, `horario`) | A combinação sala, data e horário é única, mas uma sessão remarcada mudaria de chave |
| 6 | `id` (novo) | Artificial | nenhuma confiável | Duas mensagens iguais podem sair no mesmo segundo |

## Parte 2

**a)** A placa muda quando o carro troca de padrão (a conversão para o padrão Mercosul, por exemplo), e pode ser registrada errada por um funcionário. Com a placa como chave, corrigir um erro de digitação é mudar a chave primária, e todo registro que aponta para aquele veículo teria de mudar junto. Com um `id` artificial, a placa vira uma informação comum, que pode ser corrigida à vontade.

**b)** Primeiro, nem todo aluno tem o CPF disponível na hora da matrícula (e um estrangeiro pode não ter). Segundo, o CPF é um dado pessoal sensível: usá-lo como chave espalha o CPF por todas as tabelas que apontam para o aluno. Também vale: um CPF digitado errado vira uma chave errada para sempre.

**c)** O mesmo aluno tem várias notas; a mesma disciplina aparece para muitos alunos; o mesmo bimestre, para todo mundo. Só a combinação aluno + disciplina + bimestre identifica uma nota. Nenhuma dupla basta: aluno + disciplina se repete a cada bimestre, aluno + bimestre se repete a cada disciplina, e disciplina + bimestre se repete a cada aluno.

**d)** Podem: alguém pode mandar "oi" duas vezes seguidas, no mesmo segundo, para a mesma pessoa. Uma chave composta com essas três colunas recusaria a segunda mensagem com o erro 1062, e o aplicativo perderia uma mensagem de verdade. Quando nenhuma combinação é garantidamente única, a chave artificial é a saída.
