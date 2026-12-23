# Revisão 3 — Reserva sem conflito (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 70 min | procedimento, transação, gatilho, permissão |

## Objetivo

Impedir que dois hóspedes fiquem no mesmo quarto na mesma noite.

## Requisitos

Rode o [pousada.sql](pousada.sql).

1. Crie o procedimento `reservar(hospede, quarto, entrada, saida)`, que recusa períodos que se cruzam com outra reserva não cancelada do mesmo quarto.
2. Crie um gatilho que impeça reabrir uma reserva cancelada.
3. Crie o usuário `recepcao`, que só consulta as tabelas e executa o procedimento.
4. Teste: reserve o 201 de 22 a 25/09 (conflito) e de 24 a 26/09 (permitido).

## Estrutura de pastas

```text
minhas-solucoes/
  revisoes/sql/
    ex03-reservas.sql
```

## Resultado esperado

O primeiro teste falha com o erro 1644 e o segundo grava.

## Critérios de aceitação

- [ ] Sair no dia em que o outro entra não é conflito
- [ ] `recepcao` não tem `INSERT` em nenhuma tabela
- [ ] O procedimento desfaz a transação em caso de erro

## Dica

Dois períodos se cruzam quando cada um começa antes de o outro terminar. A permissão é `GRANT EXECUTE ON PROCEDURE`. Para que duas pessoas não reservem ao mesmo tempo, bloqueie a linha do quarto com `SELECT ... FOR UPDATE`, que segura a linha até o fim da transação.

---

Gabarito: [ex03-reserva-sem-conflito](../../gabaritos/revisoes/sql/ex03-reserva-sem-conflito), depois de tentar, não antes.

Pré-requisito: [Módulo 16 — Usuários e segurança](../../modulo-16-usuarios-e-seguranca/).
