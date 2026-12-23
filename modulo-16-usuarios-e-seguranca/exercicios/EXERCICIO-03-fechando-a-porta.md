# Exercício 03 — Fechando a porta (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 60 min | SQL injection, `PREPARE`, `mysqldump` |

## Objetivo

Atacar uma consulta no seu próprio banco, consertá-la e garantir uma cópia dos dados.

## Requisitos

Recrie a loja com o [banco.sql](../exemplo/banco.sql). Uma tela de busca de produtos monta o comando assim:

```sql
SET @sql = CONCAT('SELECT nome, preco FROM produto WHERE nome LIKE ''%', @busca, '%''');
PREPARE busca FROM @sql;
EXECUTE busca;
```

1. Teste com `SET @busca = 'Monitor';`.
2. Encontre um valor de `@busca` que faça a tela mostrar o **nome e o e-mail dos clientes**. Use `UNION SELECT`, que junta o resultado de duas consultas com o mesmo número de colunas.
3. Corrija com um comando preparado que use `?`.
4. Faça um backup do banco `loja`, apague o banco e restaure.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-16/
    ex03-injecao.sql
```

## Resultado esperado

Com a correção, o mesmo valor malicioso não devolve linha nenhuma:

```text
Empty set
```

## Critérios de aceitação

- [ ] O ataque mostra os e-mails
- [ ] A correção mantém a busca por parte do nome
- [ ] Depois da restauração, a loja tem os 11 produtos

## Dica

O `--` seguido de espaço comenta o resto da linha, e serve para engolir a aspa que sobra. Na correção, monte o padrão com `CONCAT('%', ?, '%')`.

## Para pensar (traga para a aula)

Se o usuário do sistema só tivesse `SELECT` em `produto`, o que o ataque conseguiria?
