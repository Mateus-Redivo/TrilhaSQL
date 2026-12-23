# Exercício 03 — O banco físico (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 60 min | tipos, chave composta, `ALTER TABLE` |

## Objetivo

Fechar o caminho dos três níveis: o banco que você modelou no módulo 03 e mapeou no 04 agora é criado com as suas próprias mãos, e depois muda.

## Requisitos

### Parte 1: criar

Escreva `financeira.sql`, que apaga e recria o banco `financeira` a partir do modelo lógico do exercício 03 do módulo 04:

```text
cliente          (id, cpf, nome, data_nascimento, cidade, uf)
telefone_cliente (cliente_id, telefone)
conta            (numero, tipo, data_abertura, saldo)
titularidade     (cliente_id, conta, tipo, desde)
emprestimo       (cliente_id, data_inicio, valor, prazo_meses, situacao)
pagamento        (cliente_id, data_inicio, numero_parcela, data_pagamento, valor)
```

Escolha os tipos sem olhar o `banco.sql` daquele módulo. Só chaves primárias como restrição.

### Parte 2: evoluir

A financeira pediu quatro mudanças. Faça cada uma com um `ALTER TABLE`, sem recriar nada:

1. Guardar o e-mail do cliente.
2. A coluna `situacao` do empréstimo passa a se chamar `status`.
3. O número da conta pode chegar a 15 caracteres. Repare que ele aparece em mais de uma tabela.
4. A cidade sai do cliente, porque vai para um cadastro de endereços separado.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-06/
    ex03-financeira.sql
```

## Resultado esperado

Depois das duas partes, `DESCRIBE cliente;` mostra estas colunas (os seus tipos podem diferir):

```text
+-----------------+--------------+------+-----+---------+----------------+
| Field           | Type         | Null | Key | Default | Extra          |
+-----------------+--------------+------+-----+---------+----------------+
| id              | int          | NO   | PRI | NULL    | auto_increment |
| cpf             | char(11)     | YES  |     | NULL    |                |
| nome            | varchar(100) | YES  |     | NULL    |                |
| data_nascimento | date         | YES  |     | NULL    |                |
| uf              | char(2)      | YES  |     | NULL    |                |
| email           | varchar(100) | YES  |     | NULL    |                |
+-----------------+--------------+------+-----+---------+----------------+
```

## Critérios de aceitação

- [ ] O script roda inteiro sem erro
- [ ] Nenhuma tabela é apagada ou recriada na Parte 2
- [ ] O tamanho do número da conta mudou em todas as colunas que o guardam
- [ ] Nenhuma coluna de dinheiro é `FLOAT` ou `DOUBLE`

## Dica

Depois de cada `ALTER`, rode o `DESCRIBE` da tabela. Para o item 3, procure no modelo quem aponta para a conta.
