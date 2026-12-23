# Exercício 02 — Três jeitos no MySQL (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 45 min | colunas esparsas, EAV, `JSON`, `->>` |

## Objetivo

Sentir o custo de cada modelo fazendo a mesma pergunta nos três.

## Requisitos

Rode o [banco.sql do exemplo](../exemplo/banco.sql).

1. Cadastre um fone de ouvido (id 5, 149.90) com `cor` preto e `sem_fio` sim, nos três modelos.
2. Em cada modelo, liste o nome de todos os produtos de cor azul **ou** preto.
3. Escreva quantos comandos cada cadastro pediu e qual consulta foi a mais simples.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-17/
    ex02-tres-jeitos.sql
```

## Resultado esperado

Nos três modelos, a consulta do item 2 devolve:

```text
+----------------+
| nome           |
+----------------+
| Camiseta       |
| Fone de ouvido |
+----------------+
```

## Critérios de aceitação

- [ ] O atributo `sem_fio` foi acrescentado nos três
- [ ] As três consultas devolvem os mesmos dois produtos
- [ ] A comparação escrita

## Dica

No modelo de colunas, o atributo novo precisa primeiro de uma coluna.
