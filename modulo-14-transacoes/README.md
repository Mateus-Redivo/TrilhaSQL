# Módulo 14 — Transações

Pagar um pedido mexe em três tabelas. Se a luz acabar depois do segundo comando, fica um pagamento registrado num pedido que continua "aberto". Uma **transação** junta vários comandos numa operação só: ou todos valem, ou nenhum.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Usar `START TRANSACTION`, `COMMIT`, `ROLLBACK` e `SAVEPOINT`
- [ ] Explicar as quatro propriedades ACID
- [ ] Dizer o que acontece quando um comando falha no meio da transação
- [ ] Observar o que uma conexão vê enquanto outra ainda não confirmou

## Pré-requisitos

[Módulo 13](../modulo-13-subconsultas-e-views/) concluído.

## Conceito

### O Pix

Transferir dinheiro é tirar de uma conta e pôr em outra. Ninguém aceita "tirei, mas não pus".

```sql
START TRANSACTION;
UPDATE conta SET saldo = saldo - 100 WHERE id = 1;
UPDATE conta SET saldo = saldo + 100 WHERE id = 2;
COMMIT;
```

Até o `COMMIT`, as mudanças são um rascunho que só a sua conexão vê. O `ROLLBACK` joga o rascunho fora. Sem `START TRANSACTION`, o MySQL está em *autocommit*: cada comando é confirmado sozinho, na hora.

### ACID

| Letra | Propriedade | Em palavras simples |
| --- | --- | --- |
| A | Atomicidade | Tudo ou nada |
| C | Consistência | As restrições valem antes e depois |
| I | Isolamento | Uma transação não vê o rascunho da outra |
| D | Durabilidade | Confirmou, está gravado, mesmo que o servidor caia |

### Erro no meio não desfaz sozinho

Se o segundo comando falha, **só ele** é desfeito; o primeiro continua pendente e a transação continua aberta. Um `COMMIT` em seguida gravaria metade da operação. Quem envia os comandos precisa perceber o erro e mandar `ROLLBACK`.

### SAVEPOINT

Um marcador dentro da transação: `ROLLBACK TO SAVEPOINT nome` volta até ele sem abandonar o resto.

### O que confirma sem avisar

`CREATE`, `ALTER`, `DROP` e `TRUNCATE` fazem um `COMMIT` implícito. Não dá para desfazer um `DROP TABLE`, e ele ainda confirma o que estava pendente.

### Duas conexões

Abra duas abas de conexão no Workbench (duas conexões, e não dois editores da mesma).

```mermaid
sequenceDiagram
    participant A as Conexão A
    participant B as Conexão B
    A->>A: START TRANSACTION
    A->>A: UPDATE produto (estoque - 1)
    B->>B: SELECT estoque
    Note over B: vê o valor antigo
    B->>A: UPDATE no mesmo produto
    Note over B: espera
    A->>A: COMMIT
    Note over B: o UPDATE de B prossegue
```

A leitura não espera; a escrita na mesma linha espera. Se esperar demais, vem o erro `1205`. Se duas transações esperam uma pela outra, o MySQL derruba uma delas (*deadlock*, erro `1213`).

**Regra de ouro: operações que só fazem sentido juntas vão na mesma transação.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja completa.
- [consultas.sql](exemplo/consultas.sql): confirmar, desistir, errar no meio, marcar um ponto e o `COMMIT` implícito.

No Workbench, este roteiro precisa do *safe update mode* desligado (o bloco 2 apaga sem `WHERE`, para o `ROLLBACK` desfazer). O [guia do aluno](../GUIA-DO-ALUNO.md) mostra como.

Roteiro de leitura:

1. Rode o `banco.sql`.
2. Rode os blocos um **comando** por vez (`Ctrl + Enter`).
3. No bloco 3, pare depois do erro e consulte o estoque antes do `ROLLBACK`.
4. No bloco 5, explique por que o `ROLLBACK` não trouxe a categoria de volta.
5. Abra uma segunda conexão e reproduza o diagrama das duas conexões.

Experimente: repita o bloco 2 e, em vez do `ROLLBACK`, feche a conexão. Abra de novo e conte os pagamentos.

## Exercícios

1. [EXERCICIO-01-o-que-sobrou.md](exercicios/EXERCICIO-01-o-que-sobrou.md) (fixação): prever o estado do banco depois de sequências com `COMMIT` e `ROLLBACK`.
2. [EXERCICIO-02-transferencia.md](exercicios/EXERCICIO-02-transferencia.md) (aplicação): transferir entre contas com segurança.
3. [EXERCICIO-03-emprestimo-completo.md](exercicios/EXERCICIO-03-emprestimo-completo.md) (desafio): conceder um empréstimo em várias tabelas, com volta parcial.

## Auto-avaliação

- [ ] Sei o que o autocommit faz
- [ ] Sei explicar as quatro letras de ACID
- [ ] Sei o que acontece com os comandos anteriores quando um falha
- [ ] Sei usar `SAVEPOINT`
- [ ] Vi uma conexão esperar pela outra

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `ROLLBACK` não desfez nada | Não havia `START TRANSACTION`, ou um `CREATE`/`ALTER` confirmou no meio |
| Metade da operação gravada | Um comando falhou e o `COMMIT` foi enviado mesmo assim |
| `Error Code: 1205. Lock wait timeout exceeded` | Outra conexão está com a linha e não confirmou nem desfez |
| `Error Code: 1213. Deadlock found when trying to get lock` | Duas transações esperando uma pela outra. Rode de novo a que foi derrubada |
| As outras conexões não veem os dados | Falta o `COMMIT` |

---

Anterior: [Módulo 13](../modulo-13-subconsultas-e-views/) | Próximo: [Módulo 14b — Gatilhos e procedimentos](../modulo-14b-gatilhos-e-procedimentos/)
