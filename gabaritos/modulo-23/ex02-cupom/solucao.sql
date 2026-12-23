-- Gabarito do exercício 02 do módulo 23 (relacional).
-- Rode antes o banco.sql do exemplo do módulo.

USE entregas;

CREATE TABLE cupom (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    codigo     VARCHAR(20) NOT NULL,
    percentual TINYINT NOT NULL,
    validade   DATE NOT NULL,
    CONSTRAINT uq_cupom_codigo UNIQUE (codigo),
    CONSTRAINT ck_cupom_percentual CHECK (percentual BETWEEN 1 AND 50)
);

ALTER TABLE pedido
    ADD COLUMN cupom_id INT,
    ADD COLUMN desconto_percentual TINYINT NOT NULL DEFAULT 0,
    ADD CONSTRAINT fk_pedido_cupom FOREIGN KEY (cupom_id) REFERENCES cupom (id);

INSERT INTO cupom (codigo, percentual, validade) VALUES ('BEMVINDO10', 10, '2026-12-31');

UPDATE pedido
SET cupom_id = LAST_INSERT_ID(), desconto_percentual = 10
WHERE id = 5;

-- Resultado esperado:
-- +----+-------+
-- | id | total |
-- +----+-------+
-- |  5 | 70.20 |
-- +----+-------+
SELECT p.id, ROUND(SUM(i.quantidade * i.preco_unitario) * (100 - p.desconto_percentual) / 100, 2) AS total
FROM pedido AS p
JOIN item_pedido AS i ON i.pedido_id = p.id
WHERE p.id = 5
GROUP BY p.id, p.desconto_percentual;
