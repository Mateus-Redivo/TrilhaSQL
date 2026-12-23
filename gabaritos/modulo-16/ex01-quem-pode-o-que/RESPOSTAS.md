# Respostas — Exercício 01 do módulo 16

## Parte 1

| Usuário | Permissões |
| --- | --- |
| Professor | `SELECT` em `aluno`, `turma`, `disciplina`; `SELECT`, `INSERT`, `UPDATE` em `nota` |
| Secretaria | `SELECT`, `INSERT`, `UPDATE` em `aluno` e `telefone_aluno`; `SELECT` em `turma` |
| Painel | `SELECT` em `turma`, `aluno` e `nota`, ou só numa view com as médias |

A melhor opção para o painel é a view: ele não precisa ver a nota de ninguém.

As permissões acima não impedem um professor de mudar nota de outra disciplina: permissão é por tabela e coluna, não por linha. Essa regra fica na aplicação.

## Parte 2

a) `1 OR 1=1`, que monta `DELETE FROM nota WHERE aluno_id = 1 OR 1=1`.

b) Não. Por isso "tratar as aspas" não protege.

c)

```sql
PREPARE apaga FROM 'DELETE FROM nota WHERE aluno_id = ?';
EXECUTE apaga USING @digitado;
```

O valor `1 OR 1=1` é tratado como um valor só, e não como condição. Como ele não é um número, o MySQL 8.4, no modo estrito padrão, recusa o comando com o erro `1292` e nada é apagado. O programa também deve recusar, antes, o que não for número.
