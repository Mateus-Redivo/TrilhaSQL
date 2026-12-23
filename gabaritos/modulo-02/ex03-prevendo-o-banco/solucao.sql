-- Gabarito do exercício 03 do módulo 02.
-- Rode antes o veterinaria.sql da pasta de exercícios do módulo.
-- Cada comando traz, acima dele, o que o banco responde e o porquê.

USE veterinaria;

-- 1. Três colunas marcadas com PRI: juntas, elas formam UMA chave primária.
-- Resultado esperado:
-- +----------------+-------------+------+-----+---------+-------+
-- | Field          | Type        | Null | Key | Default | Extra |
-- +----------------+-------------+------+-----+---------+-------+
-- | animal_id      | int         | NO   | PRI | NULL    |       |
-- | vacina         | varchar(50) | NO   | PRI | NULL    |       |
-- | data_aplicacao | date        | NO   | PRI | NULL    |       |
-- +----------------+-------------+------+-----+---------+-------+
DESCRIBE vacina_aplicada;

-- 2. O id 3 já é da Pipoca: a chave primária não se repete.
-- Resultado esperado: erro 1062
INSERT INTO animal (id, nome, especie) VALUES (3, 'Bidu', 'cachorro');

-- 3. Sem o id, o banco usa o próximo número (5). O peso não foi informado: fica NULL.
-- Resultado esperado: 1 linha afetada
INSERT INTO animal (nome, especie) VALUES ('Bidu', 'cachorro');

-- 4. A mesma vacina, no mesmo animal, na mesma data: a combinação já existe.
-- Resultado esperado: erro 1062
INSERT INTO vacina_aplicada (animal_id, vacina, data_aplicacao) VALUES (1, 'V10', '2026-03-10');

-- 5. A mesma vacina, no mesmo animal, em outra data (o reforço anual):
--    basta uma das três colunas mudar para a combinação ser nova.
-- Resultado esperado: 1 linha afetada
INSERT INTO vacina_aplicada (animal_id, vacina, data_aplicacao) VALUES (1, 'V10', '2027-03-10');

-- 6. Comparar com NULL usando = nunca é verdadeiro.
-- Resultado esperado: vazio
SELECT nome FROM animal WHERE peso = NULL;

-- 7. IS NULL encontra quem não tem peso: a Mia e o Bidu, que acabou de entrar.
-- Resultado esperado:
-- +------+
-- | nome |
-- +------+
-- | Mia  |
-- | Bidu |
-- +------+
SELECT nome FROM animal WHERE peso IS NULL;

-- 8. O Thor tem três aplicações: as duas do script e o reforço do comando 5.
-- Resultado esperado:
-- +----------+
-- | COUNT(*) |
-- +----------+
-- |        3 |
-- +----------+
SELECT COUNT(*) FROM vacina_aplicada WHERE animal_id = 1;
