# Módulo 10 — Funções e expressões

O banco guarda `2026-03-05 10:15:00`, mas o relatório quer `05/03/2026`. Guarda o telefone vazio, mas a tela quer "sem telefone". As **funções** transformam os valores na hora da consulta, sem mexer no que está gravado.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Juntar, recortar e transformar textos
- [ ] Arredondar números e calcular divisão inteira e resto
- [ ] Extrair partes de datas, somar intervalos e formatar para exibição
- [ ] Criar categorias com `CASE` e substituir `NULL` com `COALESCE`

## Pré-requisitos

[Módulo 09](../modulo-09-select-e-filtros/) concluído.

## Conceito

### O que é uma função

É uma máquina com entrada e saída: entra `'ana'`, sai `'ANA'`. Ela age sobre **cada linha**, uma de cada vez, e pode ir no `SELECT`, no `WHERE` e no `ORDER BY`.

```sql
SELECT UPPER(nome), ROUND(preco * 0.9, 2) AS com_desconto FROM produto;
```

### As funções do dia a dia

| Grupo | Funções | Exemplo |
| --- | --- | --- |
| Texto | `CONCAT`, `UPPER`, `LOWER`, `CHAR_LENGTH`, `SUBSTRING`, `LOCATE`, `REPLACE`, `TRIM` | `CONCAT(cidade, '/', uf)` |
| Número | `ROUND`, `TRUNCATE`, `CEIL`, `FLOOR`, `DIV`, `%` | `ROUND(preco / 3, 2)` |
| Data | `CURDATE`, `NOW`, `YEAR`, `MONTH`, `DAY`, `DATEDIFF`, `DATE_ADD`, `TIMESTAMPDIFF`, `DATE_FORMAT` | `DATE_FORMAT(data_pedido, '%d/%m/%Y')` |
| Nulos | `COALESCE`, `IFNULL` | `COALESCE(telefone, '-')` |

`LENGTH` conta **bytes**, e `CHAR_LENGTH` conta **letras**: numa palavra com acento os dois discordam. Para a idade, use `TIMESTAMPDIFF(YEAR, nascimento, CURDATE())`, que só conta o ano depois do aniversário.

### CASE: o "se" do SQL

```sql
CASE
    WHEN estoque = 0 THEN 'esgotado'
    WHEN estoque < 10 THEN 'baixo'
    ELSE 'ok'
END AS situacao
```

As condições são testadas de cima para baixo, e a **primeira** verdadeira vence. Sem `ELSE`, quem não se encaixa fica `NULL`.

### NULL contamina

Qualquer conta ou junção com `NULL` dá `NULL`: `10 + NULL`, `CONCAT('Ana: ', NULL)`. `COALESCE(a, b, c)` devolve o primeiro que não for nulo.

### Função no WHERE tem preço

`WHERE MONTH(data_pedido) = 5` funciona, mas obriga o banco a calcular a função em todas as linhas e impede o uso de índice (módulo 15). Além disso, pega maio de todos os anos. Para um período, compare a coluna pura: `data_pedido >= '2026-05-01' AND data_pedido < '2026-06-01'`.

**Regra de ouro: guarde o dado puro e formate só na saída.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja completa.
- [consultas.sql](exemplo/consultas.sql): texto, números, datas e condições.

Roteiro de leitura:

1. Rode o `banco.sql`.
2. Rode os blocos 1 a 4. Na 2, encontre o `NULL` e explique.
3. Nas 5 e 6, compare arredondar com cortar.
4. Nas 7 e 8, mude o formato para `'%d/%m'` e o intervalo para `INTERVAL 30 DAY`.
5. Na 10, inverta a ordem das duas condições e veja o que acontece com os esgotados.

Experimente: corrija a consulta 2 para que quem não tem telefone apareça como `Bruno Lima: não informado`.

## Exercícios

1. [EXERCICIO-01-prevendo-funcoes.md](exercicios/EXERCICIO-01-prevendo-funcoes.md) (fixação): prever o que cada expressão devolve.
2. [EXERCICIO-02-relatorio-de-alunos.md](exercicios/EXERCICIO-02-relatorio-de-alunos.md) (aplicação): montar um relatório com nomes, datas formatadas e idade.
3. [EXERCICIO-03-boletim-formatado.md](exercicios/EXERCICIO-03-boletim-formatado.md) (desafio): conceitos e situação a partir das notas, com `CASE`.

## Auto-avaliação

- [ ] Sei juntar textos sem perder linhas por causa de `NULL`
- [ ] Sei a diferença entre `LENGTH` e `CHAR_LENGTH`
- [ ] Sei formatar uma data como dia/mês/ano
- [ ] Sei calcular uma idade corretamente
- [ ] Sei por que a ordem das condições do `CASE` importa

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| Linha inteira do `CONCAT` vira `NULL` | Uma das partes é nula. Use `COALESCE` |
| `Error Code: 1305. FUNCTION loja.ROUD does not exist` | Nome da função digitado errado |
| `CASE` devolve sempre a mesma categoria | Uma condição ampla veio antes da específica |
| `Error Code: 1064` num `CASE` | Faltou o `END` |
| Ordenação por data formatada sai errada | `'%d/%m/%Y'` é texto. Ordene pela coluna original |

---

Anterior: [Módulo 09](../modulo-09-select-e-filtros/) | Próximo: [Módulo 11 — Agregação](../modulo-11-agregacao/)
