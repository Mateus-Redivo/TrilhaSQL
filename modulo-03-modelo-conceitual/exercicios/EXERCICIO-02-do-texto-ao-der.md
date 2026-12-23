# Exercício 02 — Do texto ao DER (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 60 min | minimundo, entidade, atributos (identificador, composto, multivalorado, derivado), cardinalidade, DER de Chen |

## Objetivo

Fazer o caminho completo: do texto de requisitos até o diagrama. A escola deste exercício volta nos próximos módulos: você vai transformá-la em tabelas no 04, normalizar no 05 e criar no MySQL no 06. Capriche.

## O minimundo

> A escola quer um sistema para o boletim. Cada **turma** tem um nome (como "2A"), o ano letivo e o turno (manhã, tarde ou noite). O nome se repete todo ano: existe um 2A em 2025 e outro em 2026. Cada **aluno** tem uma matrícula, que nunca se repete, além de nome, e-mail, data de nascimento e um ou mais telefones de contato. Um aluno está em uma única turma, e uma turma tem de 1 a 40 alunos.
>
> Cada **disciplina** tem um código, nome e carga horária. Cada disciplina é dada por um único **professor**, que tem um código funcional, nome e e-mail. Um professor pode dar várias disciplinas, ou nenhuma, se trabalhar só na coordenação.
>
> Os alunos recebem **notas** nas disciplinas, uma por bimestre (do 1º ao 4º), de 0 a 10. O boletim mostra a idade do aluno e a média de cada disciplina.

## Requisitos

### Parte 1: a lista

1. Liste as entidades e, para cada uma, os atributos. Marque o identificador e o tipo de cada atributo que não for simples (composto, multivalorado ou derivado).
2. Liste os relacionamentos, com um nome para cada sentido, as duas frases (como na tabela do README) e a cardinalidade dos dois lados.
3. Liste as palavras do texto que você decidiu **não** transformar em nada, e por quê.

### Parte 2: o diagrama

Desenhe o DER na notação de Chen, com todas as entidades, atributos, relacionamentos e cardinalidades. Use Mermaid, num arquivo `escola-conceitual.md`, ou o draw.io (`escola-conceitual.drawio`). O passo a passo e a cola dos símbolos estão em [como-modelar.md](../../material-apoio/como-modelar.md).

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-03/
    ex02-lista.md
    escola-conceitual.md
```

## Critérios de aceitação

- [ ] Todas as entidades do texto estão no modelo, cada uma com um identificador
- [ ] A turma tem um identificador que funciona mesmo com o nome repetindo todo ano
- [ ] O atributo multivalorado e os dois derivados estão marcados como tal
- [ ] Todo relacionamento tem cardinalidade (mín,máx) dos dois lados, coerente com o texto
- [ ] A nota aparece como entidade associativa, com identificador parcial
- [ ] O diagrama aparece desenhado (pré-visualização do Markdown, ou o draw.io) e usa as formas de Chen

## Dica

Cuidado com as notas. "Aluno recebe nota em disciplina" parece um relacionamento N:N entre Aluno e Disciplina, com o valor como atributo. Mas o mesmo aluno, na mesma disciplina, tem **quatro** notas, uma por bimestre, e um relacionamento simples guarda cada par uma vez só. Releia no README a parte sobre entidade associativa: o que precisa entrar, junto com o par, para identificar cada nota?

## Para pensar (traga para a aula)

O texto diz "um aluno está em uma única turma". E no ano que vem, quando ele passar para o 3A? O modelo guarda o histórico de turmas do aluno, ou só a atual? O que mudaria no diagrama se a escola quisesse o histórico?
