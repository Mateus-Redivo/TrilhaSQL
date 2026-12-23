-- Gabarito do exercício 01 do módulo 14b.
-- Rode antes o flexempresta.sql da pasta de exercícios do módulo.

USE flexempresta;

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

-- A. Uma linha alterada, uma linha no extrato.
UPDATE conta SET saldo = saldo + 100 WHERE id = 1;
-- Resultado esperado:
-- +--------+
-- | linhas |
-- +--------+
-- |      1 |
-- +--------+
SELECT COUNT(*) AS linhas FROM extrato;

-- B. O saldo não mudou: o IF barra.
UPDATE conta SET tipo = tipo WHERE id = 1;
-- Resultado esperado:
-- +--------+
-- | linhas |
-- +--------+
-- |      1 |
-- +--------+
SELECT COUNT(*) AS linhas FROM extrato;

-- C. Um comando, duas linhas alteradas: o gatilho roda duas vezes.
UPDATE conta SET saldo = saldo + 10 WHERE id IN (2, 3);
-- Resultado esperado:
-- +--------+
-- | linhas |
-- +--------+
-- |      3 |
-- +--------+
SELECT COUNT(*) AS linhas FROM extrato;

-- D. O ROLLBACK desfaz o UPDATE e também o que o gatilho gravou.
START TRANSACTION;
UPDATE conta SET saldo = saldo - 50 WHERE id = 1;
ROLLBACK;
-- Resultado esperado:
-- +--------+
-- | linhas |
-- +--------+
-- |      3 |
-- +--------+
SELECT COUNT(*) AS linhas FROM extrato;
