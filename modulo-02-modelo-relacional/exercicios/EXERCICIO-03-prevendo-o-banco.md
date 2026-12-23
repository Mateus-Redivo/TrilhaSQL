# Exercício 03 — Prevendo o banco (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 40 min | `DESCRIBE`, chave primária simples e composta, `AUTO_INCREMENT`, `NULL` |

## Objetivo

Prever o que o banco vai responder **antes** de rodar, e depois conferir. Quem prevê certo entendeu as regras; quem erra descobre exatamente qual regra ainda não estava clara.

## Requisitos

### Parte 1: leia o banco

Abra o [veterinaria.sql](veterinaria.sql) e leia com calma, sem rodar. Ele cria duas tabelas:

- `animal`, com chave primária artificial (`id`) e um `peso` que pode ficar vazio;
- `vacina_aplicada`, com chave primária **composta** por três colunas: `animal_id`, `vacina` e `data_aplicacao`.

### Parte 2: preveja

Para cada comando, escreva a sua previsão **antes de rodar**: vai dar erro (qual código?), vai afetar linhas (quantas?) ou vai devolver um resultado (qual?).

| # | Comando | Sua previsão | O que aconteceu |
| --- | --- | --- | --- |
| 1 | `DESCRIBE vacina_aplicada;` (o que aparece na coluna `Key`?) | | |
| 2 | `INSERT INTO animal (id, nome, especie) VALUES (3, 'Bidu', 'cachorro');` | | |
| 3 | `INSERT INTO animal (nome, especie) VALUES ('Bidu', 'cachorro');` | | |
| 4 | `INSERT INTO vacina_aplicada (animal_id, vacina, data_aplicacao) VALUES (1, 'V10', '2026-03-10');` | | |
| 5 | `INSERT INTO vacina_aplicada (animal_id, vacina, data_aplicacao) VALUES (1, 'V10', '2027-03-10');` | | |
| 6 | `SELECT nome FROM animal WHERE peso = NULL;` | | |
| 7 | `SELECT nome FROM animal WHERE peso IS NULL;` | | |
| 8 | `SELECT COUNT(*) FROM vacina_aplicada WHERE animal_id = 1;` | | |

### Parte 3: confira

Rode o `veterinaria.sql` inteiro e depois os oito comandos, **em ordem**, um de cada vez. Preencha a última coluna.

## Resultado esperado

Três destes comandos terminam em erro. As consultas 7 e 8, na ordem, devolvem:

```text
+------+
| nome |
+------+
| Mia  |
| Bidu |
+------+

+----------+
| COUNT(*) |
+----------+
|        3 |
+----------+
```

## Critérios de aceitação

- [ ] A coluna "Sua previsão" preenchida **antes** de rodar (seja honesto: vale mais uma previsão errada do que uma copiada do resultado)
- [ ] A coluna "O que aconteceu" preenchida com o código do erro ou o resultado real
- [ ] Para cada previsão errada, uma frase explicando qual regra você não tinha considerado

## Dica

A ordem importa: o comando 3 muda o que os comandos 7 e 8 encontram, e o 5 muda o que o 8 conta. E, na chave composta, a pergunta certa não é "esse valor já existe?", mas "essa **combinação** já existe?".
