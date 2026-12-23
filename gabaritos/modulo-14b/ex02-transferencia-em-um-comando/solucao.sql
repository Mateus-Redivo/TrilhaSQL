-- Gabarito do exercício 02 do módulo 14b.
-- Rode antes o flexempresta.sql da pasta de exercícios do módulo.

USE flexempresta;

DELIMITER //
CREATE PROCEDURE transferir(IN p_origem INT, IN p_destino INT, IN p_valor DECIMAL(12, 2))
BEGIN
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    IF p_valor <= 0 OR p_origem = p_destino THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Valor ou contas invalidos';
    END IF;

    START TRANSACTION;

    UPDATE conta SET saldo = saldo - p_valor WHERE id = p_origem;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Conta de origem inexistente';
    END IF;

    UPDATE conta SET saldo = saldo + p_valor WHERE id = p_destino;
    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Conta de destino inexistente';
    END IF;

    COMMIT;
END //
DELIMITER ;

CALL transferir(3, 1, 1000.00);

-- Saldo insuficiente: o CHECK da conta recusa.
-- Resultado esperado: erro 3819
CALL transferir(5, 1, 500.00);

-- Resultado esperado: erro 1644
CALL transferir(3, 99, 100.00);

-- Resultado esperado: erro 1644
CALL transferir(3, 1, -10.00);

-- Resultado esperado:
-- +----+----------+
-- | id | saldo    |
-- +----+----------+
-- |  1 |  3350.00 |
-- |  3 | 14420.75 |
-- |  5 |   320.50 |
-- +----+----------+
SELECT id, saldo FROM conta WHERE id IN (1, 3, 5) ORDER BY id;
