# Revisão 3 — A planilha da recepção (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 45 min | anomalias, 1FN, 2FN, 3FN |

## Objetivo

Normalizar uma tabela que mistura tudo.

## A tabela

A recepção anota numa planilha `consumo(reserva, cpf, hospede, telefones, quarto, categoria, diaria, item, preco_item, quantidade)`, com a chave (`reserva`, `item`).

## Requisitos

1. Dê um exemplo de anomalia de inclusão, de alteração e de exclusão.
2. Leve a tabela até a 3FN, mostrando o resultado de cada forma normal.

## Estrutura de pastas

```text
minhas-solucoes/
  revisoes/modelagem/
    ex03-normalizacao.md
```

## Critérios de aceitação

- [ ] Três anomalias com exemplo concreto
- [ ] Cada passo diz qual regra estava quebrada
- [ ] Nenhuma tabela final guarda o mesmo fato duas vezes

## Dica

Pergunte de cada coluna: ela depende de quê?

---

Gabarito: [ex03-planilha-da-recepcao](../../gabaritos/revisoes/modelagem/ex03-planilha-da-recepcao), depois de tentar, não antes.

Pré-requisito: [Módulo 05 — Normalização](../../modulo-05-normalizacao/).
