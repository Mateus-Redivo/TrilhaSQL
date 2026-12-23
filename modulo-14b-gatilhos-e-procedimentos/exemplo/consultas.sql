-- Módulo 14b: procedimentos e gatilhos.
-- Rode o banco.sql antes. No Workbench, para criar um procedimento ou gatilho,
-- selecione do primeiro DELIMITER até o DELIMITER ; e rode a seleção.

USE loja;

-- ---------------------------------------------------------------------------
-- 1. Um procedimento simples: um nome para uma consulta com parâmetro.
-- ---------------------------------------------------------------------------

DELIMITER //
CREATE PROCEDURE produtos_da_categoria(IN p_categoria INT)
BEGIN
    SELECT nome, estoque FROM produto WHERE categoria_id = p_categoria ORDER BY nome;
END //
DELIMITER ;

-- 2. Parâmetro de saída: o resultado volta numa variável.
DELIMITER //
CREATE PROCEDURE total_do_pedido(IN p_pedido INT, OUT p_total DECIMAL(10, 2))
BEGIN
    SELECT COALESCE(SUM(quantidade * preco_unitario), 0)
    INTO p_total
    FROM item_pedido
    WHERE pedido_id = p_pedido;
END //
DELIMITER ;

CALL total_do_pedido(13, @total);

-- Resultado esperado:
-- +--------+
-- | @total |
-- +--------+
-- | 250.00 |
-- +--------+
SELECT @total;

-- ---------------------------------------------------------------------------
-- 3. Pagar um pedido: várias escritas, numa transação, com tratamento de erro.
-- ---------------------------------------------------------------------------

DELIMITER //
CREATE PROCEDURE pagar_pedido(IN p_pedido INT, IN p_codigo VARCHAR(40), IN p_forma VARCHAR(20))
BEGIN
    DECLARE v_total DECIMAL(10, 2);

    -- Qualquer erro daqui para baixo desfaz tudo e é repassado a quem chamou.
    DECLARE EXIT HANDLER FOR SQLEXCEPTION
    BEGIN
        ROLLBACK;
        RESIGNAL;
    END;

    START TRANSACTION;

    CALL total_do_pedido(p_pedido, v_total);

    UPDATE pedido SET status = 'PAGO' WHERE id = p_pedido AND status = 'ABERTO';

    IF ROW_COUNT() = 0 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Pedido inexistente ou que nao esta aberto';
    END IF;

    INSERT INTO pagamento (pedido_id, codigo_transacao, forma, valor, data_pagamento)
    VALUES (p_pedido, p_codigo, p_forma, v_total, CURDATE());

    COMMIT;
END //
DELIMITER ;

CALL pagar_pedido(13, 'PIX-13', 'PIX');

-- Resultado esperado:
-- +--------+-------+--------+
-- | status | forma | valor  |
-- +--------+-------+--------+
-- | PAGO   | PIX   | 250.00 |
-- +--------+-------+--------+
SELECT p.status, g.forma, g.valor
FROM pedido AS p
JOIN pagamento AS g ON g.pedido_id = p.id
WHERE p.id = 13;

-- Pagar de novo é recusado pela própria regra do procedimento.
-- Resultado esperado: erro 1644
CALL pagar_pedido(13, 'PIX-13B', 'PIX');

-- ---------------------------------------------------------------------------
-- 4. Gatilho que grava o histórico de preços sozinho.
-- ---------------------------------------------------------------------------

CREATE TABLE historico_preco (
    id           INT PRIMARY KEY AUTO_INCREMENT,
    produto_id   INT NOT NULL,
    preco_antigo DECIMAL(10, 2) NOT NULL,
    preco_novo   DECIMAL(10, 2) NOT NULL,
    alterado_em  DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_historico_produto FOREIGN KEY (produto_id) REFERENCES produto (id)
);

DELIMITER //
CREATE TRIGGER trg_produto_historico
AFTER UPDATE ON produto
FOR EACH ROW
BEGIN
    IF NEW.preco <> OLD.preco THEN
        INSERT INTO historico_preco (produto_id, preco_antigo, preco_novo)
        VALUES (OLD.id, OLD.preco, NEW.preco);
    END IF;
END //
DELIMITER ;

UPDATE produto SET preco = 279.90 WHERE id = 1;
-- Mudar só o estoque não gera histórico.
UPDATE produto SET estoque = estoque + 1 WHERE id = 1;

-- Resultado esperado:
-- +------------+--------------+------------+
-- | produto_id | preco_antigo | preco_novo |
-- +------------+--------------+------------+
-- |          1 |       250.00 |     279.90 |
-- +------------+--------------+------------+
SELECT produto_id, preco_antigo, preco_novo FROM historico_preco;

-- ---------------------------------------------------------------------------
-- 5. Gatilho que recusa: uma regra que o CHECK não consegue escrever,
--    porque compara o valor novo com o antigo.
-- ---------------------------------------------------------------------------

DELIMITER //
CREATE TRIGGER trg_produto_limite_de_reajuste
BEFORE UPDATE ON produto
FOR EACH ROW
BEGIN
    IF NEW.preco > OLD.preco * 2 THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Reajuste acima de 100% recusado';
    END IF;
END //
DELIMITER ;

-- Resultado esperado: erro 1644
UPDATE produto SET preco = 900.00 WHERE id = 1;

-- Resultado esperado:
-- +--------+
-- | preco  |
-- +--------+
-- | 279.90 |
-- +--------+
SELECT preco FROM produto WHERE id = 1;

-- ---------------------------------------------------------------------------
-- 6. O que existe no banco, e como remover.
-- ---------------------------------------------------------------------------

SHOW PROCEDURE STATUS WHERE Db = 'loja';
SHOW TRIGGERS;
DROP TRIGGER trg_produto_limite_de_reajuste;
DROP PROCEDURE produtos_da_categoria;
