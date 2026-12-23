# Respostas — Exercício 03 do módulo 04

Os comandos, com o resultado de cada um, estão em [solucao.sql](solucao.sql).

## Parte 1

```text
cliente          (id, cpf, nome, data_nascimento, cidade, uf)
telefone_cliente (cliente_id → cliente, telefone)
conta            (numero, tipo, data_abertura, saldo)
titularidade     (cliente_id → cliente, conta → conta, tipo, desde)
emprestimo       (cliente_id → cliente, data_inicio, valor, prazo_meses, situacao)
pagamento        ((cliente_id, data_inicio) → emprestimo, numero_parcela, data_pagamento, valor)
```

O desenho em pé de galinha, sem as colunas, mostra as cinco chaves estrangeiras.

```mermaid
erDiagram
    CLIENTE ||--o{ TELEFONE_CLIENTE : "tem / pertence a"
    CLIENTE ||--|{ TITULARIDADE : "é titular em / é do cliente"
    CONTA ||--|{ TITULARIDADE : "tem / é da conta"
    CLIENTE ||--o{ EMPRESTIMO : "contrata / é contratado por"
    EMPRESTIMO ||--o{ PAGAMENTO : "é pago por / paga"
```

No `banco.sql`, o endereço foi reduzido a cidade e estado para o script ficar curto. Quem criou `id` artificial em `emprestimo` e `pagamento` também está certo, desde que anote que a combinação original continua sem poder se repetir (`UNIQUE`, módulo 07).

## Parte 4

**a)** A chave primária é o par (`cliente_id`, `data_inicio`). No comando 3 o par é novo; no 4 ele já existe.

**b)** O pagamento não saberia de qual empréstimo é: um cliente pode ter vários. Além disso, a chave estrangeira precisa apontar para uma chave da tabela mãe, e a de `emprestimo` tem duas colunas.

**c)** Não. A chave estrangeira garante que toda titularidade aponta para um cliente e uma conta que existem, mas nada obriga um cliente a ter uma linha em `titularidade`. O mínimo 1 desse lado precisa ser garantido pela aplicação, que grava o cliente e a titularidade juntos (módulo 14).
