# Exercício 01 — Prevendo linhas afetadas (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | `INSERT`, `UPDATE`, `DELETE`, `WHERE`, restrições |

## Objetivo

Prever o efeito de um comando antes de rodar. É o hábito que evita o desastre do `WHERE` errado.

## Requisitos

Recrie a loja com o [banco.sql](../exemplo/banco.sql). Para cada comando, escreva **antes** quantas linhas serão afetadas, ou qual erro aparece. Depois rode, em ordem.

| # | Comando | Previsão | Real |
| --- | --- | --- | --- |
| 1 | `UPDATE produto SET estoque = 0 WHERE categoria_id = 2;` | | |
| 2 | `UPDATE produto SET estoque = 0 WHERE categoria_id = 2;` (de novo) | | |
| 3 | `DELETE FROM categoria WHERE nome = 'Cabos e adaptadores';` | | |
| 4 | `INSERT INTO categoria (nome) VALUES ('Monitores');` | | |
| 5 | `DELETE FROM pagamento WHERE forma = 'BOLETO';` | | |
| 6 | `DELETE FROM pedido WHERE status = 'ABERTO';` | | |
| 7 | `UPDATE cliente SET telefone = NULL WHERE cidade = 'Curitiba';` | | |
| 8 | `UPDATE produto SET preco = preco - 100 WHERE preco < 100;` | | |

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-08/
    ex01-previsoes.md
```

## Critérios de aceitação

- [ ] As oito previsões escritas antes de rodar
- [ ] A coluna "Real" preenchida
- [ ] Para cada erro de previsão, uma frase com a regra que você não considerou

## Dica

Antes de prever, escreva mentalmente o `SELECT COUNT(*)` com o mesmo `WHERE`. E lembre que "afetada" é a linha que **mudou**.
