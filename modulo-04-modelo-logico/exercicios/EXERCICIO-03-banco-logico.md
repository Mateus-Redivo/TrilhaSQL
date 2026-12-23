# Exercício 03 — O banco lógico (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 60 min | mapeamento de entidade fraca e associativa, chave composta, erros 1062, 1451 e 1452 |

## Objetivo

Mapear para tabelas o banco que você modelou no exercício 03 do módulo 03 e provar, no MySQL, que as chaves garantem o que o modelo conceitual pediu.

## Requisitos

### Parte 1: o mapeamento

Antes de abrir o script, escreva o modelo lógico em texto, uma linha por tabela, com as chaves estrangeiras apontadas por setas, e desenhe o pé de galinha. Se precisar do ponto de partida, o conceitual está no minimundo do [exercício 03 do módulo 03](../../modulo-03-modelo-conceitual/exercicios/EXERCICIO-03-banco-conceitual.md).

### Parte 2: compare

Abra o [banco.sql](banco.sql) e compare com o seu. Anote cada diferença e diga se é outro caminho válido ou um erro.

### Parte 3: preveja e confira

Rode o `banco.sql`. Para cada comando, **escreva a previsão antes de rodar**: erro (qual código?) ou quantas linhas afetadas. Rode em ordem.

| # | Comando | Previsão | Real |
| --- | --- | --- | --- |
| 1 | `INSERT INTO titularidade VALUES (2, '10004-2', 'COTITULAR', '2026-09-01');` | | |
| 2 | `INSERT INTO titularidade VALUES (2, '10004-2', 'TITULAR', '2026-09-02');` | | |
| 3 | `INSERT INTO emprestimo VALUES (3, '2026-05-04', 3000.00, 10, 'PENDENTE');` | | |
| 4 | `INSERT INTO emprestimo VALUES (1, '2026-05-04', 500.00, 5, 'PENDENTE');` | | |
| 5 | `INSERT INTO pagamento VALUES (1, '2026-05-04', 2, '2026-08-04', 640.00);` | | |
| 6 | `INSERT INTO pagamento VALUES (1, '2026-09-09', 1, '2026-10-09', 100.00);` | | |
| 7 | `DELETE FROM emprestimo WHERE cliente_id = 1;` | | |
| 8 | `DELETE FROM emprestimo WHERE cliente_id = 3;` | | |

## Resultado esperado

Depois dos oito comandos, esta consulta devolve:

```sql
SELECT COUNT(*) AS titulares_da_10004_2 FROM titularidade WHERE conta = '10004-2';
```

```text
+----------------------+
| titulares_da_10004_2 |
+----------------------+
|                    2 |
+----------------------+
```

### Parte 4: as perguntas

**a)** Os comandos 3 e 4 usam a mesma data. Por que um passa e o outro não?

**b)** A chave estrangeira de `pagamento` tem duas colunas. O que aconteceria se ela fosse só `cliente_id`?

**c)** O minimundo diz que todo cliente tem pelo menos uma conta. Alguma coisa no `banco.sql` garante isso?

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-04/
    ex03-banco-logico.md
```

## Critérios de aceitação

- [ ] O modelo lógico escrito e desenhado antes de abrir o script
- [ ] As previsões escritas antes de rodar, e a coluna "Real" preenchida
- [ ] A consulta do resultado esperado devolve 2
- [ ] As três perguntas respondidas

## Dica

Para cada comando, pergunte: "esta linha aponta para alguma coisa?" (se o alvo não existir, 1452), "alguém aponta para esta linha?" (se sim, apagar dá 1451) e "esta chave, ou esta combinação, já existe?" (1062).
