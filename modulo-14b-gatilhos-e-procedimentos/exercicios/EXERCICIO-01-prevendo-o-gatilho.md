# Exercício 01 — Prevendo o gatilho (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | `AFTER UPDATE`, `OLD`, `NEW`, transação |

## Objetivo

Saber o que um gatilho grava antes de rodar.

## Requisitos

Rode o [flexempresta.sql](flexempresta.sql) e crie:

```sql
CREATE TABLE extrato (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    conta_id   INT NOT NULL,
    diferenca  DECIMAL(12, 2) NOT NULL
);

DELIMITER //
CREATE TRIGGER trg_conta_extrato
AFTER UPDATE ON conta
FOR EACH ROW
BEGIN
    IF NEW.saldo <> OLD.saldo THEN
        INSERT INTO extrato (conta_id, diferenca) VALUES (NEW.id, NEW.saldo - OLD.saldo);
    END IF;
END //
DELIMITER ;
```

Antes de rodar, escreva quantas linhas o `extrato` terá depois de cada comando, em sequência:

```sql
-- A
UPDATE conta SET saldo = saldo + 100 WHERE id = 1;
-- B
UPDATE conta SET tipo = tipo WHERE id = 1;
-- C
UPDATE conta SET saldo = saldo + 10 WHERE id IN (2, 3);
-- D
START TRANSACTION;
UPDATE conta SET saldo = saldo - 50 WHERE id = 1;
ROLLBACK;
```

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-14b/
    ex01-previsoes.md
```

## Critérios de aceitação

- [ ] As quatro contagens previstas antes de rodar
- [ ] A explicação de C e de D

## Dica

`FOR EACH ROW` é para cada linha alterada. E o que o gatilho grava faz parte da mesma transação.
