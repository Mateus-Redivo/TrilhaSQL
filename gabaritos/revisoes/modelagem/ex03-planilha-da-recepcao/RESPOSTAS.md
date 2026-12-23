# Respostas — Revisão 3 de modelagem

## Anomalias

- **Inclusão:** não dá para cadastrar um item do frigobar que ninguém consumiu.
- **Alteração:** mudar a diária de uma categoria exige mudar várias linhas; uma esquecida vira contradição.
- **Exclusão:** apagar o único consumo de uma reserva apaga o hóspede junto.

## Passos

1. **1FN:** `telefones` tem vários valores. Vira `telefone(cpf, telefone)`.
2. **2FN:** `cpf`, `hospede`, `quarto`, `categoria` e `diaria` dependem só de `reserva`. Ficam `reserva(reserva, cpf, hospede, quarto, categoria, diaria)` e `consumo(reserva, item, quantidade, preco_item)`.
3. **3FN:** `hospede` depende de `cpf`; `categoria` depende de `quarto`; `diaria` depende de `categoria`. Ficam `hospede(cpf, nome)`, `quarto(quarto, categoria)`, `categoria(categoria, diaria)` e `reserva(reserva, cpf, quarto)`.

`preco_item` fica no consumo se for o preço cobrado naquele dia. O preço atual mora em `item(item, preco)`.
