-- Gabarito da revisão 2 de SQL. Rode antes o pousada.sql.

USE pousada;

-- Resultado esperado:
-- +-------------+---------------+-----------+
-- | nome        | quarto_numero | categoria |
-- +-------------+---------------+-----------+
-- | Paula Nunes |           201 | Casal     |
-- +-------------+---------------+-----------+
SELECT h.nome, r.quarto_numero, c.nome AS categoria
FROM reserva AS r
JOIN hospede AS h ON h.id = r.hospede_id
JOIN quarto AS q ON q.numero = r.quarto_numero
JOIN categoria AS c ON c.id = q.categoria_id
WHERE r.status = 'CONFIRMADA';

CREATE VIEW estadia AS
SELECT r.id, r.hospede_id, DATEDIFF(r.saida, r.entrada) AS noites,
       DATEDIFF(r.saida, r.entrada) * c.diaria AS total
FROM reserva AS r
JOIN quarto AS q ON q.numero = r.quarto_numero
JOIN categoria AS c ON c.id = q.categoria_id
WHERE r.status <> 'CANCELADA';

-- Resultado esperado:
-- +--------------+---------+
-- | nome         | total   |
-- +--------------+---------+
-- | Marina Alves | 3040.00 |
-- | Paula Nunes  |  880.00 |
-- | Otávio Reis  |  150.00 |
-- | Rui Barros   |    0.00 |
-- +--------------+---------+
SELECT h.nome, COALESCE(SUM(e.total), 0) AS total
FROM hospede AS h
LEFT JOIN estadia AS e ON e.hospede_id = h.id
GROUP BY h.id, h.nome
ORDER BY total DESC, h.nome;

-- Resultado esperado:
-- +--------+
-- | numero |
-- +--------+
-- |    102 |
-- |    202 |
-- +--------+
SELECT numero FROM quarto
WHERE numero NOT IN (SELECT quarto_numero FROM reserva WHERE status <> 'CANCELADA')
ORDER BY numero;
