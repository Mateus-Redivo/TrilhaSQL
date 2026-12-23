# Exercício 02 — Usuários da loja (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 50 min | `CREATE USER`, `CREATE ROLE`, `GRANT`, `SHOW GRANTS`, view |

## Objetivo

Configurar o acesso de três funções e provar que os limites funcionam.

## Requisitos

Recrie a loja com o [banco.sql](../exemplo/banco.sql) e, como `root`:

1. Crie o papel `estoquista`, que consulta produtos e categorias e altera **somente** a coluna `estoque`.
2. Crie o usuário `joao_estoque` com esse papel.
3. Crie a view `vendas_por_dia` (dia e total vendido, sem pedidos cancelados) e o usuário `painel`, que só enxerga essa view.
4. Conecte com cada usuário e tente uma operação permitida e uma proibida.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-16/
    ex02-usuarios.sql
```

## Resultado esperado

```text
joao_estoque: UPDATE produto SET estoque = 30 WHERE id = 1;  funciona
joao_estoque: UPDATE produto SET preco = 1 WHERE id = 1;     erro 1143
painel:       SELECT * FROM vendas_por_dia;                  funciona
painel:       SELECT * FROM pedido;                          erro 1142
```

## Critérios de aceitação

- [ ] Nenhuma permissão em `*.*`
- [ ] A permissão de alteração é por coluna
- [ ] Os quatro testes feitos, com os resultados anotados

## Dica

A permissão de coluna se escreve `UPDATE (coluna) ON banco.tabela`.
