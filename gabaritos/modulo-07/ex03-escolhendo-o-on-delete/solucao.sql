-- Gabarito do exercício 03 do módulo 07.
-- Rode antes o cinema.sql da pasta de exercícios do módulo.

USE cinema;

-- A sessão vale por si: filme e sala ficam protegidos (RESTRICT, o padrão).
ALTER TABLE sessao
    ADD CONSTRAINT fk_sessao_filme FOREIGN KEY (filme_id) REFERENCES filme (id),
    ADD CONSTRAINT fk_sessao_sala FOREIGN KEY (sala_numero) REFERENCES sala (numero);

-- O ingresso é parte da sessão (CASCADE) e sobrevive ao cliente (SET NULL).
ALTER TABLE ingresso
    ADD CONSTRAINT uq_ingresso_poltrona UNIQUE (sessao_id, poltrona),
    ADD CONSTRAINT fk_ingresso_sessao
        FOREIGN KEY (sessao_id) REFERENCES sessao (id) ON DELETE CASCADE,
    ADD CONSTRAINT fk_ingresso_cliente
        FOREIGN KEY (cliente_id) REFERENCES cliente (id) ON DELETE SET NULL;

-- Resultado esperado: erro 1451
DELETE FROM sala WHERE numero = 1;

-- Resultado esperado: erro 1062
INSERT INTO ingresso (sessao_id, poltrona, preco) VALUES (1, 'A01', 30.00);

-- Resultado esperado: 1 linha afetada
DELETE FROM cliente WHERE id = 1;

-- Resultado esperado: 1 linha afetada
DELETE FROM sessao WHERE id = 2;

-- Resultado esperado:
-- +----+-----------+----------+------------+
-- | id | sessao_id | poltrona | cliente_id |
-- +----+-----------+----------+------------+
-- |  1 |         1 | A01      |       NULL |
-- |  2 |         1 | A02      |          2 |
-- +----+-----------+----------+------------+
SELECT id, sessao_id, poltrona, cliente_id FROM ingresso ORDER BY id;
