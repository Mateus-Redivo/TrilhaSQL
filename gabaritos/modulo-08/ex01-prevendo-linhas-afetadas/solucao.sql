-- Gabarito do exercício 01 do módulo 08.
-- Rode antes o banco.sql do exemplo do módulo.

USE loja;

-- 1. A categoria 2 tem dois monitores, os dois com estoque.
-- Resultado esperado: 2 linhas afetadas
UPDATE produto SET estoque = 0 WHERE categoria_id = 2;

-- 2. Nada muda: já estava 0.
-- Resultado esperado: 0 linhas afetadas
UPDATE produto SET estoque = 0 WHERE categoria_id = 2;

-- 3. A categoria não tem produtos, então pode sair.
-- Resultado esperado: 1 linha afetada
DELETE FROM categoria WHERE nome = 'Cabos e adaptadores';

-- 4. O nome é único.
-- Resultado esperado: erro 1062
INSERT INTO categoria (nome) VALUES ('Monitores');

-- 5. Nada aponta para pagamento.
-- Resultado esperado: 2 linhas afetadas
DELETE FROM pagamento WHERE forma = 'BOLETO';

-- 6. Dois pedidos abertos, sem pagamento. Os itens saem por CASCADE e não
--    entram na contagem.
-- Resultado esperado: 2 linhas afetadas
DELETE FROM pedido WHERE status = 'ABERTO';

-- 7. Dois clientes são de Curitiba, mas um já estava sem telefone.
-- Resultado esperado: 1 linha afetada
UPDATE cliente SET telefone = NULL WHERE cidade = 'Curitiba';

-- 8. Há produtos abaixo de 100 que ficariam com preço negativo: o CHECK
--    recusa o comando inteiro, e nenhuma linha muda.
-- Resultado esperado: erro 3819
UPDATE produto SET preco = preco - 100 WHERE preco < 100;
