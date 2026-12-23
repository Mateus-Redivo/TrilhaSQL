-- Material de apoio: consultas e testes de regras no banco da FlexEmpresta.
-- Rode o flexempresta.sql antes. Os blocos podem ser rodados em qualquer
-- ordem: nenhum deles muda os dados (os comandos da Parte 2 são recusados).

USE flexempresta;

-- ---------------------------------------------------------------------------
-- Parte 1: lendo o banco
-- ---------------------------------------------------------------------------

-- 1. Cada departamento com o seu gerente.
-- Resultado esperado:
-- +--------+--------------+---------------+
-- | numero | departamento | gerente       |
-- +--------+--------------+---------------+
-- |    101 | Crédito      | Marina Castro |
-- |    102 | Atendimento  | Juliana Prado |
-- |    103 | Cobrança     | Otávio Ramos  |
-- +--------+--------------+---------------+
SELECT d.numero, d.nome AS departamento, c.nome AS gerente
FROM departamento d
JOIN colaborador c ON c.id = d.gerente_id
ORDER BY d.numero;

-- 2. As contas e os seus titulares. A conta 10004-2 aparece duas vezes:
--    é conjunta, e a entidade associativa guarda um par para cada cliente.
-- Resultado esperado:
-- +---------+----------+------------------+--------------+
-- | conta   | tipo     | cliente          | titularidade |
-- +---------+----------+------------------+--------------+
-- | 10001-1 | CORRENTE | Carla Souza      | TITULAR      |
-- | 10002-8 | POUPANCA | Carla Souza      | TITULAR      |
-- | 10003-4 | CORRENTE | Eduardo Nogueira | TITULAR      |
-- | 10004-2 | CORRENTE | Fernanda Lopes   | TITULAR      |
-- | 10004-2 | CORRENTE | Gustavo Lopes    | COTITULAR    |
-- | 10005-9 | CORRENTE | Helena Barros    | TITULAR      |
-- | 10006-7 | CORRENTE | Igor Martins     | TITULAR      |
-- | 10007-3 | POUPANCA | Gustavo Lopes    | TITULAR      |
-- +---------+----------+------------------+--------------+
SELECT co.numero AS conta, co.tipo, cl.nome AS cliente, t.tipo AS titularidade
FROM titularidade t
JOIN conta co ON co.id = t.conta_id
JOIN cliente cl ON cl.id = t.cliente_id
ORDER BY co.numero, t.tipo DESC;

-- 3. Quantos telefones cada cliente tem. O Igor não informou nenhum, e o
--    multivalorado permite isso.
-- Resultado esperado:
-- +------------------+-----------+
-- | nome             | telefones |
-- +------------------+-----------+
-- | Carla Souza      |         2 |
-- | Eduardo Nogueira |         1 |
-- | Fernanda Lopes   |         1 |
-- | Gustavo Lopes    |         2 |
-- | Helena Barros    |         1 |
-- | Igor Martins     |         0 |
-- +------------------+-----------+
SELECT cl.nome, COUNT(tc.telefone) AS telefones
FROM cliente cl
LEFT JOIN telefone_cliente tc ON tc.cliente_id = cl.id
GROUP BY cl.id, cl.nome
ORDER BY cl.id;

-- 4. Os empréstimos, com as parcelas pagas até agora.
-- Resultado esperado:
-- +------------------+-------------+-------------+-----------+-------------+----------+----------------+
-- | cliente          | data_inicio | tipo        | valor     | prazo_meses | status   | parcelas_pagas |
-- +------------------+-------------+-------------+-----------+-------------+----------+----------------+
-- | Carla Souza      | 2026-05-04  | PESSOAL     |  12000.00 |          24 | ATIVO    |              4 |
-- | Eduardo Nogueira | 2026-06-15  | IMOBILIARIO | 250000.00 |         360 | ATIVO    |              3 |
-- | Eduardo Nogueira | 2025-10-01  | PESSOAL     |   3600.00 |           6 | QUITADO  |              6 |
-- | Helena Barros    | 2026-09-20  | PESSOAL     |   3000.00 |          10 | PENDENTE |              0 |
-- | Gustavo Lopes    | 2026-06-10  | CONSIGNADO  |   8000.00 |          18 | ATIVO    |              3 |
-- +------------------+-------------+-------------+-----------+-------------+----------+----------------+
SELECT cl.nome AS cliente, e.data_inicio, e.tipo, e.valor, e.prazo_meses,
       e.status, COUNT(p.id) AS parcelas_pagas
FROM emprestimo e
JOIN cliente cl ON cl.id = e.cliente_id
LEFT JOIN pagamento p ON p.emprestimo_id = e.id
GROUP BY e.id, cl.nome, e.data_inicio, e.tipo, e.valor, e.prazo_meses, e.status
ORDER BY e.id;

-- ---------------------------------------------------------------------------
-- Parte 2: as regras do modelo, garantidas pelo banco
-- ---------------------------------------------------------------------------

-- 5. Empréstimo para um cliente que não existe: a chave estrangeira recusa.
-- Resultado esperado: erro 1452
INSERT INTO emprestimo (cliente_id, data_inicio, tipo, valor, prazo_meses, status)
VALUES (999, '2026-09-26', 'IMOBILIARIO', 200000.00, 360, 'PENDENTE');

-- 6. Entidade fraca: o mesmo cliente não pode ter dois empréstimos com a mesma
--    data de início, porque cliente e data juntos identificam o empréstimo.
-- Resultado esperado: erro 1062
INSERT INTO emprestimo (cliente_id, data_inicio, tipo, valor, prazo_meses, status)
VALUES (1, '2026-05-04', 'VEICULO', 30000.00, 48, 'PENDENTE');

-- 7. Entidade fraca: a parcela 2 do empréstimo 1 já foi paga.
-- Resultado esperado: erro 1062
INSERT INTO pagamento (emprestimo_id, numero_parcela, data_pagamento, valor, status)
VALUES (1, 2, '2026-09-26', 640.00, 'EM DIA');

-- 8. A conta 10005-9 tem 320,50. Um saque de 500,00 deixaria o saldo negativo.
-- Resultado esperado: erro 3819
UPDATE conta SET saldo = saldo - 500.00 WHERE numero = '10005-9';

-- 9. A Juliana gerencia o departamento de Atendimento: apagá-la deixaria o
--    departamento apontando para ninguém.
-- Resultado esperado: erro 1451
DELETE FROM colaborador WHERE nome = 'Juliana Prado';

-- 10. A Marina já gerencia o Crédito. O UNIQUE do gerente_id impede que ela
--     gerencie também a Cobrança: o relacionamento é 1:1.
-- Resultado esperado: erro 1062
UPDATE departamento SET gerente_id = 1 WHERE numero = 103;
