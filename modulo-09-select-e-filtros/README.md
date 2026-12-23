# Módulo 09 — SELECT e filtros

Guardar dados só vale a pena se der para perguntar coisas sobre eles. O `SELECT` é a pergunta: quais colunas você quer ver, de qual tabela, com quais linhas e em que ordem. Ele nunca altera nada, então pode experimentar sem medo.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Escolher colunas, criar colunas calculadas e renomeá-las
- [ ] Filtrar linhas com comparações, `AND`, `OR`, `NOT`, `BETWEEN`, `IN` e `LIKE`
- [ ] Tratar `NULL` corretamente
- [ ] Ordenar o resultado e trazer só uma parte dele

## Pré-requisitos

[Módulo 08](../modulo-08-insert-update-delete/) concluído: você já usou `SELECT` com `WHERE` para conferir o que ia alterar.

## Conceito

### A forma da pergunta

```sql
SELECT   nome, preco              -- o que mostrar
FROM     produto                  -- de onde
WHERE    preco < 100              -- quais linhas
ORDER BY preco DESC               -- em que ordem
LIMIT    3;                       -- quantas
```

A ordem das cláusulas é fixa. O `SELECT *` traz todas as colunas e serve para explorar; numa consulta que alguém vai usar, liste as colunas. `AS` dá um nome à coluna do resultado, e `DISTINCT` elimina linhas repetidas.

### Filtros

| Filtro | Traz a linha quando | Exemplo |
| --- | --- | --- |
| `=`, `<>`, `<`, `<=`, `>`, `>=` | A comparação é verdadeira | `estoque > 0` |
| `BETWEEN a AND b` | Está no intervalo, **com as pontas** | `preco BETWEEN 50 AND 100` |
| `IN (...)` | É um dos valores da lista | `uf IN ('PR', 'SC')` |
| `LIKE` | O texto segue o padrão (`%` qualquer sequência, `_` um caractere) | `nome LIKE 'Mo%'` |
| `IS NULL`, `IS NOT NULL` | A coluna está (ou não) vazia | `telefone IS NULL` |

`NOT` inverte: `NOT IN`, `NOT LIKE`, `NOT BETWEEN`.

### AND antes de OR

Como na matemática, em que a multiplicação vem antes da soma, o `AND` é avaliado antes do `OR`. `a OR b AND c` significa `a OR (b AND c)`. Na dúvida, use parênteses.

### NULL: a terceira resposta

Uma comparação com `NULL` não é verdadeira nem falsa: é "não sei", e o `WHERE` só deixa passar o que é verdadeiro. Por isso `telefone = NULL` não traz nada, e `telefone <> '123'` **também não traz** quem não tem telefone.

### Ordem e quantidade

Sem `ORDER BY`, a ordem das linhas não é garantida. `ORDER BY uf, nome` ordena por estado e, dentro do mesmo estado, por nome. `DESC` inverte só a coluna em que está. `LIMIT 3 OFFSET 3` pula três linhas e traz as três seguintes.

**Regra de ouro: se a ordem importa, escreva `ORDER BY`.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja completa.
- [consultas.sql](exemplo/consultas.sql): dezesseis consultas, das colunas à paginação.

Roteiro de leitura:

1. Rode o `banco.sql`.
2. Antes de rodar cada consulta, diga em voz alta a pergunta que ela faz.
3. Compare as consultas 5 e 6 linha a linha.
4. Na 11, explique por que a primeira versão volta vazia.
5. Na 14, mude o `OFFSET` para 0 e para 6 e veja as outras páginas.

Experimente: peça os clientes cujo telefone **não** começa com `(44)` usando `telefone NOT LIKE '(44)%'`. Quantos vieram? Onde foram parar os que não têm telefone?

## Exercícios

1. [EXERCICIO-01-lendo-consultas.md](exercicios/EXERCICIO-01-lendo-consultas.md) (fixação): prever o resultado de consultas.
2. [EXERCICIO-02-consultando-a-escola.md](exercicios/EXERCICIO-02-consultando-a-escola.md) (aplicação): escrever consultas a partir de perguntas.
3. [EXERCICIO-03-perguntas-da-secretaria.md](exercicios/EXERCICIO-03-perguntas-da-secretaria.md) (desafio): perguntas com armadilhas de `NULL`, datas e precedência.

## Auto-avaliação

- [ ] Sei criar uma coluna calculada com alias
- [ ] Sei quando os parênteses mudam o resultado de um filtro
- [ ] Sei por que `= NULL` não funciona
- [ ] Sei filtrar um mês inteiro numa coluna `DATETIME`
- [ ] Sei ordenar por duas colunas e paginar o resultado

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1054. Unknown column 'Maringá' in 'where clause'` | Texto sem aspas simples é lido como nome de coluna |
| `Error Code: 1054` usando o alias no `WHERE` | O `WHERE` é avaliado antes do `SELECT`, e o nome ainda não existe. Repita a expressão |
| `WHERE coluna = NULL` volta vazio | Use `IS NULL` |
| `WHERE uf = 'PR' OR 'SC'` traz resultado estranho | Cada lado do `OR` precisa de uma comparação completa, ou use `IN` |
| `BETWEEN '2026-04-01' AND '2026-04-30'` perde o último dia | Num `DATETIME`, `'2026-04-30'` é meia-noite do começo do dia |

---

Anterior: [Módulo 08](../modulo-08-insert-update-delete/) | Próximo: [Módulo 10 — Funções e expressões](../modulo-10-funcoes-e-expressoes/)
