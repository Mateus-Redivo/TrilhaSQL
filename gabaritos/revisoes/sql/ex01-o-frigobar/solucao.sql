-- Gabarito da revisão 1 de SQL. Rode antes o pousada.sql.

USE pousada;

CREATE TABLE item (
    id    INT PRIMARY KEY AUTO_INCREMENT,
    nome  VARCHAR(50) NOT NULL,
    preco DECIMAL(6, 2) NOT NULL,
    CONSTRAINT uq_item_nome UNIQUE (nome),
    CONSTRAINT ck_item_preco CHECK (preco > 0)
);

CREATE TABLE consumo (
    reserva_id    INT NOT NULL,
    item_id       INT NOT NULL,
    quantidade    INT NOT NULL,
    preco_cobrado DECIMAL(6, 2) NOT NULL,
    PRIMARY KEY (reserva_id, item_id),
    CONSTRAINT ck_consumo_quantidade CHECK (quantidade > 0),
    CONSTRAINT fk_consumo_reserva FOREIGN KEY (reserva_id) REFERENCES reserva (id),
    CONSTRAINT fk_consumo_item FOREIGN KEY (item_id) REFERENCES item (id)
);

INSERT INTO item (nome, preco) VALUES ('Água', 5.00), ('Chocolate', 9.00);

INSERT INTO consumo
SELECT 1, id, IF(nome = 'Água', 2, 1), preco FROM item;

-- Resultado esperado: erro 1062
INSERT INTO consumo VALUES (1, 1, 1, 5.00);
