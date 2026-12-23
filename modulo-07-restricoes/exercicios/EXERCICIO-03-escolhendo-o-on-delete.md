# Exercício 03 — Escolhendo o ON DELETE (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 45 min | `FOREIGN KEY`, `RESTRICT`, `CASCADE`, `SET NULL`, `UNIQUE` composto |

## Objetivo

Decidir, a partir das regras do negócio, o que o banco faz com os filhos.

## Requisitos

Rode o [cinema.sql](cinema.sql) e acrescente com `ALTER TABLE` as chaves estrangeiras e uma regra de unicidade:

1. Um filme ou uma sala que já tem sessão marcada não pode ser apagado.
2. Cancelar uma sessão (apagá-la) cancela os ingressos dela.
3. Um cliente pode pedir para ser apagado; os ingressos continuam contando na bilheteria, sem o nome.
4. A mesma poltrona não é vendida duas vezes na mesma sessão.

Depois rode, em ordem, e anote o que acontece:

```sql
DELETE FROM sala WHERE numero = 1;
INSERT INTO ingresso (sessao_id, poltrona, preco) VALUES (1, 'A01', 30.00);
DELETE FROM cliente WHERE id = 1;
DELETE FROM sessao WHERE id = 2;
```

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-07/
    ex03-cinema.sql
```

## Resultado esperado

```sql
SELECT id, sessao_id, poltrona, cliente_id FROM ingresso ORDER BY id;
```

```text
+----+-----------+----------+------------+
| id | sessao_id | poltrona | cliente_id |
+----+-----------+----------+------------+
|  1 |         1 | A01      |       NULL |
|  2 |         1 | A02      |          2 |
+----+-----------+----------+------------+
```

## Critérios de aceitação

- [ ] As quatro regras escritas como restrições com nome
- [ ] Cada `ON DELETE` justificado em um comentário
- [ ] A consulta final devolve a tabela esperada

## Dica

Em cada chave estrangeira, pergunte: "sem a mãe, o filho ainda significa alguma coisa?". E repare que uma das regras exige uma coluna que aceite `NULL`.
