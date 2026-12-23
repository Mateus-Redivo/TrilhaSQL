# Módulo 14b — Gatilhos e procedimentos

Até aqui, quem decide a ordem dos comandos é você ou o programa. Mas o banco também guarda **código**: um **procedimento** é um roteiro que alguém manda executar, e um **gatilho** (*trigger*) é um roteiro que o banco executa sozinho quando uma tabela muda.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Criar e chamar um procedimento com parâmetros de entrada e de saída
- [ ] Tratar erros num procedimento, desfazendo a transação
- [ ] Criar gatilhos `BEFORE` e `AFTER` usando `OLD` e `NEW`
- [ ] Recusar uma operação com `SIGNAL`
- [ ] Decidir quando uma regra **não** deve virar código no banco

## Pré-requisitos

[Módulo 14](../modulo-14-transacoes/) concluído.

## Conceito

### A receita e o alarme

O procedimento é uma receita guardada na cozinha: tem nome, ingredientes (os parâmetros) e passos, e só acontece quando alguém pede. O gatilho é o alarme da porta: ninguém o chama, ele dispara porque a porta abriu.

| | Procedimento | Gatilho |
| --- | --- | --- |
| Quem dispara | Um `CALL` | Um `INSERT`, `UPDATE` ou `DELETE` na tabela |
| Recebe parâmetros | Sim | Não: enxerga a linha em `OLD` e `NEW` |
| Controla transação | Pode | Não: faz parte do comando que o disparou |
| Uso típico | Uma operação de negócio em vários passos | Histórico, auditoria, regra que compara antigo e novo |

### DELIMITER

O corpo tem vários comandos terminados em `;`, e o cliente acharia que o primeiro `;` já encerra tudo. Por isso se troca o delimitador enquanto se cria:

```sql
DELIMITER //
CREATE PROCEDURE total_do_pedido(IN p_pedido INT, OUT p_total DECIMAL(10, 2))
BEGIN
    SELECT COALESCE(SUM(quantidade * preco_unitario), 0) INTO p_total
    FROM item_pedido WHERE pedido_id = p_pedido;
END //
DELIMITER ;

CALL total_do_pedido(13, @total);
SELECT @total;
```

`DELIMITER` é um comando do cliente (Workbench e `mysql`), e não do SQL.

### Erros dentro do procedimento

Você viu no módulo 14 que um erro não desfaz a transação sozinho. No procedimento, um **manipulador** cuida disso:

```sql
DECLARE EXIT HANDLER FOR SQLEXCEPTION
BEGIN
    ROLLBACK;
    RESIGNAL;   -- repassa o erro a quem chamou
END;
```

Para recusar algo por uma regra sua, use `SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = '...'`. O código do erro é `1644`.

### OLD e NEW

| Evento | `OLD` | `NEW` |
| --- | --- | --- |
| `INSERT` | não existe | a linha que entra |
| `UPDATE` | como era | como vai ficar |
| `DELETE` | a linha que sai | não existe |

`BEFORE` roda antes de gravar (serve para recusar ou ajustar). `AFTER` roda depois (serve para registrar).

### Quando não usar

Um gatilho é invisível para quem escreve o `UPDATE`: o comando parece simples e faz coisas a mais. Antes de criar um, veja se `CHECK`, `UNIQUE`, `DEFAULT` ou chave estrangeira resolvem. Regra declarada é melhor que regra programada. E documente o que criar: `SHOW TRIGGERS` e `SHOW PROCEDURE STATUS` listam o que existe.

**Regra de ouro: use restrição quando ela der conta, procedimento para operações e gatilho só para o que precisa acontecer sempre, sem ninguém lembrar.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja completa.
- [consultas.sql](exemplo/consultas.sql): consulta com parâmetro, parâmetro de saída, pagamento de pedido com transação, histórico de preço e um gatilho que recusa.

No Workbench, para criar cada procedimento ou gatilho, selecione do `DELIMITER //` até o `DELIMITER ;` e rode a seleção (`Ctrl + Shift + Enter`). Os demais comandos rodam um a um.

Roteiro de leitura:

1. Rode o `banco.sql`.
2. Crie os dois primeiros procedimentos e chame-os.
3. No bloco 3, leia o procedimento inteiro antes de chamar, e explique o `ROW_COUNT()`.
4. No bloco 4, confira por que a mudança de estoque não gerou histórico.
5. No bloco 5, tente o reajuste e confirme que o preço não mudou.

Experimente: chame `pagar_pedido` com um pedido aberto e um código de transação repetido. O pedido ficou pago?

## Exercícios

1. [EXERCICIO-01-prevendo-o-gatilho.md](exercicios/EXERCICIO-01-prevendo-o-gatilho.md) (fixação): prever o que um gatilho faz.
2. [EXERCICIO-02-transferencia-em-um-comando.md](exercicios/EXERCICIO-02-transferencia-em-um-comando.md) (aplicação): transformar a transferência num procedimento seguro.
3. [EXERCICIO-03-regras-do-emprestimo.md](exercicios/EXERCICIO-03-regras-do-emprestimo.md) (desafio): proteger e automatizar o pagamento de parcelas.

## Auto-avaliação

- [ ] Sei para que serve o `DELIMITER`
- [ ] Sei a diferença entre procedimento e gatilho
- [ ] Sei o que há em `OLD` e em `NEW` em cada evento
- [ ] Sei desfazer a transação quando algo falha no procedimento
- [ ] Sei citar um caso em que um gatilho seria a escolha errada

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1064` logo no `BEGIN` | Faltou o `DELIMITER`, ou só parte do bloco foi executada |
| `Error Code: 1304. PROCEDURE ... already exists` | Já foi criado. Rode `DROP PROCEDURE` antes |
| `Error Code: 1644` | É o seu `SIGNAL`: leia a mensagem |
| Variável sempre `NULL` | A variável tem o mesmo nome de uma coluna. Use prefixos como `p_` e `v_` |
| Um comando simples faz coisas inesperadas | Há um gatilho na tabela. Veja com `SHOW TRIGGERS` |

---

Anterior: [Módulo 14](../modulo-14-transacoes/) | Próximo: [Módulo 15 — Índices e desempenho](../modulo-15-indices-e-desempenho/)
