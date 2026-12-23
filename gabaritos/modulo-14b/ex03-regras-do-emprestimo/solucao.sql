-- Gabarito do exercício 03 do módulo 14b.
-- Rode antes o flexempresta.sql da pasta de exercícios do módulo.

USE flexempresta;

DELIMITER //
CREATE TRIGGER trg_pagamento_so_em_aberto
BEFORE INSERT ON pagamento
FOR EACH ROW
BEGIN
    IF (SELECT status FROM emprestimo WHERE id = NEW.emprestimo_id) NOT IN ('ATIVO', 'INADIMPLENTE') THEN
        SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Este emprestimo nao recebe pagamento';
    END IF;
END //

CREATE TRIGGER trg_pagamento_quita
AFTER INSERT ON pagamento
FOR EACH ROW
BEGIN
    UPDATE emprestimo
    SET status = 'QUITADO'
    WHERE id = NEW.emprestimo_id
      AND prazo_meses = (SELECT COUNT(*) FROM pagamento WHERE emprestimo_id = NEW.emprestimo_id);
END //
DELIMITER ;

-- O CHECK não serve: ele só enxerga a linha do pagamento.

INSERT INTO emprestimo (cliente_id, data_inicio, tipo, valor, prazo_meses, status)
VALUES (6, '2026-09-25', 'PESSOAL', 1000.00, 2, 'ATIVO');
SET @emprestimo = LAST_INSERT_ID();

INSERT INTO pagamento (emprestimo_id, numero_parcela, data_pagamento, valor, status)
VALUES (@emprestimo, 1, '2026-10-25', 520.00, 'EM DIA'),
       (@emprestimo, 2, '2026-11-25', 520.00, 'EM DIA');

-- Resultado esperado:
-- +---------+
-- | status  |
-- +---------+
-- | QUITADO |
-- +---------+
SELECT status FROM emprestimo WHERE cliente_id = 6;

-- Resultado esperado: erro 1644
INSERT INTO pagamento (emprestimo_id, numero_parcela, data_pagamento, valor, status)
VALUES (@emprestimo, 3, '2026-12-25', 520.00, 'EM DIA');

-- Resultado esperado: erro 1644
INSERT INTO pagamento (emprestimo_id, numero_parcela, data_pagamento, valor, status)
VALUES (4, 1, '2026-10-20', 320.00, 'EM DIA');
