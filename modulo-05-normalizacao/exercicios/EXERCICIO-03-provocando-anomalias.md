# Exercício 03 — Provocando anomalias (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 45 min | anomalias de atualização, de inserção e de exclusão |

## Objetivo

Ver as três anomalias acontecerem num banco de verdade e provar que a versão normalizada não as tem.

## Requisitos

### Antes de começar

O Workbench recusa alguns dos comandos abaixo (`Error Code: 1175`), por causa de uma proteção chamada *safe update mode*. Desligue-a como mostra o [guia do aluno](../../GUIA-DO-ALUNO.md#o-safe-update-mode-desligue-antes-de-começar-a-alterar-dados).

### Parte 1: a tabela única

Rode o [boletim_bruto.sql](boletim_bruto.sql). Antes de cada comando, escreva o que você espera; depois rode, consulte a tabela com `SELECT * FROM boletim_bruto;` e diga o que deu errado.

1. A professora de Matemática mudou de nome. Alguém corrigiu só o 1º bimestre: `UPDATE boletim_bruto SET professor = 'Márcia Alves Duarte' WHERE disciplina = 'MAT' AND bimestre = 1;`
2. A escola criou a disciplina de Física, ainda sem notas: `INSERT INTO boletim_bruto (disciplina, nome_disciplina, professor) VALUES ('FIS', 'Física', 'Márcia Alves');`
3. A nota de História foi lançada por engano e será apagada: `DELETE FROM boletim_bruto WHERE disciplina = 'HIS';`

### Parte 2: a versão normalizada

Rode o `boletim_bruto.sql` de novo e, em seguida, o [boletim_normalizado.sql](boletim_normalizado.sql). Escreva e rode os três comandos equivalentes nas tabelas `disciplina` e `nota`.

## Resultado esperado

Depois dos três comandos da Parte 2, esta consulta mostra a disciplina nova e a de História, ainda cadastrada:

```sql
SELECT * FROM disciplina ORDER BY codigo;
```

```text
+--------+-------------+----------------------+
| codigo | nome        | professor            |
+--------+-------------+----------------------+
| FIS    | Física      | Márcia Alves         |
| HIS    | História    | Renata Cruz          |
| MAT    | Matemática  | Márcia Alves Duarte  |
| POR    | Português   | João Pires           |
+--------+-------------+----------------------+
```

A professora de Física continua com o nome antigo: você só corrigiu a linha de Matemática.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-05/
    ex03-anomalias.sql
```

## Critérios de aceitação

- [ ] Cada uma das três anomalias com o nome certo e uma frase explicando o estrago
- [ ] Os três comandos da versão normalizada rodam sem erro
- [ ] Você respondeu: o resultado esperado ainda tem uma repetição. Qual é, e que separação falta?

## Dica

Para a Parte 2, pergunte de cada comando: "isto é um fato sobre quem?". O comando vai na tabela desse assunto, e em nenhuma outra.
