-- Gabarito do exercício 02 do módulo 10.
-- Rode antes o escola.sql da pasta de exercícios do módulo.

USE escola;

-- SUBSTRING_INDEX(nome, ' ', 1) faz o mesmo que SUBSTRING com LOCATE.
-- Resultado esperado:
-- +-------------------+------------------+------------+-------+---------------------+
-- | aluno             | identificacao    | nascimento | idade | contato             |
-- +-------------------+------------------+------------+-------+---------------------+
-- | ALICE PRADO       | 2026001-Alice    | 12/03/2009 |    17 | alice@escola.com    |
-- | BERNARDO LUZ      | 2026002-Bernardo | 30/08/2009 |    17 | bernardo@escola.com |
-- | CLARA NEVES       | 2026003-Clara    | 05/11/2008 |    17 | sem e-mail          |
-- | DAVI REIS         | 2026004-Davi     | 17/01/2009 |    17 | davi@escola.com     |
-- | ÉLIDA SANTOS      | 2026005-Élida    | 21/06/2009 |    17 | elida@escola.com    |
-- | FÁBIO MOREIRA     | 2026006-Fábio    | 02/12/2008 |    17 | sem e-mail          |
-- | GIOVANA LIMA      | 2026007-Giovana  | 14/02/2010 |    16 | giovana@escola.com  |
-- | HEITOR DIAS       | 2026008-Heitor   | 09/07/2010 |    16 | heitor@escola.com   |
-- | ISABELA ROCHA     | 2026009-Isabela  | 28/10/2009 |    16 | isabela@escola.com  |
-- | JOÃO PEDRO ALVES  | 2026010-João     | 03/05/2010 |    16 | sem e-mail          |
-- +-------------------+------------------+------------+-------+---------------------+
SELECT UPPER(nome) AS aluno,
       CONCAT(matricula, '-', SUBSTRING(nome, 1, LOCATE(' ', nome) - 1)) AS identificacao,
       DATE_FORMAT(data_nascimento, '%d/%m/%Y') AS nascimento,
       TIMESTAMPDIFF(YEAR, data_nascimento, '2026-08-31') AS idade,
       COALESCE(email, 'sem e-mail') AS contato
FROM aluno
ORDER BY nome;
