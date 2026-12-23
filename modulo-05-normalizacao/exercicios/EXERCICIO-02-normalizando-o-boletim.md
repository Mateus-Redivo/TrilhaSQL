# Exercício 02 — Normalizando o boletim (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 45 min | dependência funcional, decomposição até a 3FN, chaves |

## Objetivo

Partir da planilha que a secretaria da escola usa hoje e chegar, forma por forma, às mesmas tabelas que você desenhou no modelo lógico.

## A planilha

Cada linha é um aluno numa disciplina, com as notas dos bimestres em colunas.

| matricula | aluno | turma | turno | disciplina | nome_disciplina | professor_email | professor | n1 | n2 | n3 | n4 |
| --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- | --- |
| 2026001 | Alice Prado | 2A | manhã | MAT | Matemática | marcia@escola.com | Márcia Alves | 8.0 | 7.5 | | |
| 2026001 | Alice Prado | 2A | manhã | POR | Português | joao@escola.com | João Pires | 9.0 | 8.5 | | |
| 2026002 | Bernardo Luz | 2A | manhã | MAT | Matemática | marcia@escola.com | Márcia Alves | 5.5 | 6.0 | | |

Considere que a planilha é de um único ano letivo, que cada aluno está em uma turma e que cada disciplina tem um professor.

## Requisitos

1. Explique qual regra da 1FN a planilha quebra e reescreva as três linhas em 1FN. Qual passa a ser a chave primária?
2. Escreva todas as dependências funcionais.
3. Leve a tabela à 2FN, mostrando o que saiu e por qual dependência.
4. Leve o resultado à 3FN.
5. Desenhe o resultado em pé de galinha (`erDiagram` do Mermaid ou draw.io) e compare com o modelo lógico da escola do módulo 04.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-05/
    ex02-boletim.md
```

## Critérios de aceitação

- [ ] Nenhuma coluna repetida (`n1`, `n2`...) na versão em 1FN
- [ ] Cada passo diz qual dependência motivou a separação
- [ ] Todas as tabelas finais têm chave primária e as ligações necessárias
- [ ] É possível remontar a planilha original a partir das tabelas finais

## Dica

Colunas como `n1`, `n2`, `n3` são uma lista disfarçada. O número que está no nome da coluna é um dado: ele precisa virar uma coluna própria.

## Para pensar (traga para a aula)

A secretaria pede uma coluna "média" na planilha final. Onde ela ficaria, e o que aconteceria quando uma nota fosse corrigida?
