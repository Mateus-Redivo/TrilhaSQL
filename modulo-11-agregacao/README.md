# Módulo 11 — Agregação

"Quantos pedidos houve em maio?" e "qual foi o total por cliente?" não pedem linhas, pedem resumos. A **agregação** junta muitas linhas e devolve um número por grupo. É o coração de todo relatório.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Usar `COUNT`, `SUM`, `AVG`, `MIN` e `MAX`
- [ ] Agrupar linhas com `GROUP BY`
- [ ] Filtrar grupos com `HAVING` e diferenciar do `WHERE`
- [ ] Dizer em que ordem as cláusulas de um `SELECT` são avaliadas

## Pré-requisitos

[Módulo 10](../modulo-10-funcoes-e-expressoes/) concluído.

## Conceito

### Contar moedas

Imagine um pote de moedas. Perguntar "quanto tem?" é uma agregação sobre o pote todo. Perguntar "quanto tem de cada valor?" é separar em montinhos antes de somar: os montinhos são os **grupos**.

```sql
SELECT uf, COUNT(*) AS clientes
FROM cliente
GROUP BY uf;
```

### As funções

| Função | Devolve | Com `NULL` |
| --- | --- | --- |
| `COUNT(*)` | Quantas linhas | Conta todas |
| `COUNT(coluna)` | Quantos valores | Ignora os nulos |
| `COUNT(DISTINCT coluna)` | Quantos valores diferentes | Ignora os nulos |
| `SUM`, `AVG` | Soma e média | Ignoram; sem nenhuma linha, devolvem `NULL` |
| `MIN`, `MAX` | Menor e maior | Ignoram |

### GROUP BY

Cada combinação de valores das colunas do `GROUP BY` vira uma linha do resultado. No `SELECT` só podem aparecer **as colunas do grupo e as funções de agregação**. Pedir `nome` num grupo por `uf` é perguntar "qual é o nome do Paraná?": o MySQL recusa com o erro `1055`.

### WHERE ou HAVING

| | `WHERE` | `HAVING` |
| --- | --- | --- |
| Filtra | Linhas | Grupos |
| Quando | Antes de agrupar | Depois de agrupar |
| Pode usar `COUNT`, `SUM` | Não (erro `1111`) | Sim |

### A ordem em que o banco pensa

Você escreve o `SELECT` primeiro, mas o banco avalia assim:

```mermaid
flowchart LR
    F["FROM"] --> W["WHERE"] --> G["GROUP BY"] --> H["HAVING"] --> S["SELECT"] --> O["ORDER BY"] --> L["LIMIT"]
```

É por isso que o `WHERE` não conhece o alias criado no `SELECT`, e o `ORDER BY` conhece.

**Regra de ouro: tudo o que está no `SELECT` ou está no `GROUP BY` ou está dentro de uma agregação.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja completa.
- [consultas.sql](exemplo/consultas.sql): nove consultas, da tabela inteira aos grupos filtrados.

Roteiro de leitura:

1. Rode o `banco.sql`.
2. Rode as consultas 1 e 2 e explique os três números da 2.
3. Na 3 e na 4, diga o que cada linha do resultado representa.
4. Rode a 6 e leia a mensagem inteira.
5. Na 8, mova a condição do `status` para o `HAVING` e veja o que acontece.

Experimente: na consulta 4, troque `COUNT(*)` por `SUM(quantidade)`. A coluna `itens` mudou de sentido: qual é o novo?

## Exercícios

1. [EXERCICIO-01-lendo-grupos.md](exercicios/EXERCICIO-01-lendo-grupos.md) (fixação): calcular na mão o resultado de agrupamentos.
2. [EXERCICIO-02-numeros-do-streaming.md](exercicios/EXERCICIO-02-numeros-do-streaming.md) (aplicação): resumos sobre o serviço de música.
3. [EXERCICIO-03-relatorios-com-filtro.md](exercicios/EXERCICIO-03-relatorios-com-filtro.md) (desafio): combinar `WHERE`, `GROUP BY` e `HAVING`.

## Auto-avaliação

- [ ] Sei a diferença entre `COUNT(*)` e `COUNT(coluna)`
- [ ] Sei explicar o erro 1055
- [ ] Sei quando usar `WHERE` e quando usar `HAVING`
- [ ] Sei o que `SUM` devolve quando não há linhas
- [ ] Sei a ordem de avaliação das cláusulas

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1055. ... isn't in GROUP BY` | Há uma coluna solta no `SELECT`. Agrupe por ela ou agregue |
| `Error Code: 1111. Invalid use of group function` | `SUM` ou `COUNT` dentro do `WHERE`. Use `HAVING` |
| Total maior do que o esperado | Faltou um filtro antes de agrupar, como os pedidos cancelados |
| Grupo com zero não aparece | `GROUP BY` só cria grupos que existem nas linhas (o módulo 12 resolve) |
| Média "errada" | `AVG` ignora `NULL`: a média é só dos valores existentes |

---

Anterior: [Módulo 10](../modulo-10-funcoes-e-expressoes/) | Próximo: [Módulo 12 — JOINs](../modulo-12-joins/)
