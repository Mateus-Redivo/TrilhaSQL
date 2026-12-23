-- Gabarito da revisão 3 de SQL. Rode antes o pousada.sql, como root.

USE pousada;

DELIMITER //
CREATE PROCEDURE reservar(IN p_hospede INT, IN p_quarto INT, IN p_entrada DATE, IN p_saida DATE)
BEGIN
    DECLARE v_quarto INT;
    DECLARE v_conflitos INT;
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    -- Segura o quarto até o COMMIT: outra reserva do mesmo quarto espera aqui.
    SELECT numero INTO v_quarto FROM quarto WHERE numero = p_quarto FOR UPDATE;

    SELECT COUNT(*) INTO v_conflitos FROM reserva
    WHERE quarto_numero = p_quarto AND status <> 'CANCELADA'
      AND entrada < p_saida AND p_entrada < saida;

    IF v_conflitos > 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Quarto ocupado no periodo';
    END IF;

    INSERT INTO reserva (hospede_id, quarto_numero, entrada, saida)
    VALUES (p_hospede, p_quarto, p_entrada, p_saida);

    COMMIT;
END //

CREATE TRIGGER trg_reserva_cancelada
BEFORE UPDATE ON reserva
FOR EACH ROW
BEGIN
    IF OLD.status = 'CANCELADA' AND NEW.status <> 'CANCELADA' THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Reserva cancelada nao reabre';
    END IF;
END //
DELIMITER ;

DROP USER IF EXISTS 'recepcao'@'localhost';
CREATE USER 'recepcao'@'localhost' IDENTIFIED BY 'Estudo#Recepcao1';
GRANT SELECT ON pousada.* TO 'recepcao'@'localhost';
-- A recepção não tem INSERT: por padrão, o procedimento roda com os direitos de quem o criou.
GRANT EXECUTE ON PROCEDURE pousada.reservar TO 'recepcao'@'localhost';

-- Resultado esperado: erro 1644
CALL reservar(4, 201, '2026-09-22', '2026-09-25');

CALL reservar(4, 201, '2026-09-24', '2026-09-26');

-- Resultado esperado:
-- +---------------+------------+------------+
-- | quarto_numero | entrada    | saida      |
-- +---------------+------------+------------+
-- |           201 | 2026-09-24 | 2026-09-26 |
-- +---------------+------------+------------+
SELECT quarto_numero, entrada, saida FROM reserva WHERE hospede_id = 4;

-- Resultado esperado: erro 1644
UPDATE reserva SET status = 'CONFIRMADA' WHERE id = 4;
