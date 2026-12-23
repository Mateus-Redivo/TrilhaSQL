# Revisão 2 — Lógico da pousada (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 40 min | mapeamento, chaves, tabela associativa |

## Objetivo

Transformar o conceitual em tabelas.

## O texto

> Uma pousada tem quartos, identificados pelo número, cada um com um andar e uma categoria. A categoria tem nome e valor da diária. Hóspedes têm CPF, nome e um ou mais telefones. Um hóspede faz reservas; cada reserva é de um quarto, com data de entrada e data de saída. Durante a reserva o hóspede pode consumir itens do frigobar; anotam-se o item, a quantidade e o preço cobrado. Cada item tem nome e preço atual.

## Requisitos

A partir do seu conceitual (ou do texto acima), desenhe o modelo lógico em pé de galinha, com as colunas, as chaves primárias, as estrangeiras e as únicas.

## Estrutura de pastas

```text
minhas-solucoes/
  revisoes/modelagem/
    ex02-logico.md
```

## Critérios de aceitação

- [ ] O atributo multivalorado virou tabela
- [ ] A relação N:N virou tabela associativa
- [ ] O preço cobrado está separado do preço atual

## Dica

Conte as tabelas: entidades, mais as que nascem de um multivalorado e de um N:N.

---

Gabarito: [ex02-logico-da-pousada](../../gabaritos/revisoes/modelagem/ex02-logico-da-pousada), depois de tentar, não antes.

Pré-requisito: [Módulo 05 — Normalização](../../modulo-05-normalizacao/).
