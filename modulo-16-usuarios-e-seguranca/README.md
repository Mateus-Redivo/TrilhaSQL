# Módulo 16 — Usuários e segurança

Até aqui você usou o `root`, que pode tudo, inclusive apagar o servidor inteiro. Num sistema de verdade, cada pessoa e cada programa entra com um **usuário** próprio, que só faz o que precisa. Este módulo também trata do ataque mais conhecido contra bancos de dados e de como ter uma cópia para quando tudo der errado.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Criar usuários e papéis e dar a eles permissões com `GRANT`
- [ ] Aplicar o princípio do menor privilégio
- [ ] Explicar a SQL injection e evitá-la com comandos preparados
- [ ] Fazer e restaurar um backup com `mysqldump`

## Pré-requisitos

[Módulo 15](../modulo-15-indices-e-desempenho/) concluído.

## Conceito

### Crachás

Num hospital, o crachá da recepção não abre a farmácia. No banco, o usuário é o crachá, e as permissões são as portas.

```sql
CREATE USER 'ana_vendas'@'localhost' IDENTIFIED BY 'uma senha forte';
GRANT SELECT, INSERT ON loja.pedido TO 'ana_vendas'@'localhost';
REVOKE INSERT ON loja.pedido FROM 'ana_vendas'@'localhost';
SHOW GRANTS FOR 'ana_vendas'@'localhost';
DROP USER 'ana_vendas'@'localhost';
```

O usuário é o par **nome e origem**: `'ana'@'localhost'` só entra da própria máquina. As permissões podem valer para uma tabela (`loja.pedido`), um banco (`loja.*`) ou tudo (`*.*`, evite).

### Menor privilégio

Dê a cada um o mínimo para fazer o seu trabalho. Um relatório precisa de `SELECT`; se a senha dele vazar, ninguém apaga nada. Quando várias pessoas têm a mesma função, crie um **papel** (`CREATE ROLE`), dê as permissões ao papel e o papel às pessoas. O papel só vale depois do `SET DEFAULT ROLE`.

### SQL injection

Um programa monta a consulta colando o que a pessoa digitou:

```text
"SELECT * FROM cliente WHERE email = '" + digitado + "'"
```

Se alguém digitar `x' OR '1'='1`, o comando vira `... WHERE email = 'x' OR '1'='1'`, que é verdadeiro para todo mundo. O texto digitado virou **código**. Escapar aspas na mão não é solução confiável. A solução é o **comando preparado**: o comando vai com um `?`, e o valor vai separado, sempre tratado como valor.

```sql
PREPARE consulta FROM 'SELECT * FROM cliente WHERE email = ?';
EXECUTE consulta USING @digitado;
```

Toda linguagem tem isso (`PreparedStatement`, parâmetros nomeados). Use sempre, sem exceção.

| Comando montado colando texto | Comando preparado |
| --- | --- |
| O valor pode mudar o sentido do comando | O valor é sempre um valor |
| Vulnerável | Seguro contra injeção |

### Backup

```powershell
mysqldump -u root -p --default-character-set=utf8mb4 --routines --databases loja --result-file=loja.sql
```

O `mysqldump` gera um script SQL que recria o banco. Para restaurar, abra o `mysql` e rode `source loja.sql`. O `--routines` leva junto os procedimentos (módulo 14b): sem ele, só tabelas, dados e gatilhos são copiados. Use `--result-file`, e não `>`, que no PowerShell antigo estraga os acentos. Backup que nunca foi restaurado é esperança, e não backup.

**Regra de ouro: menor privilégio para quem entra, parâmetro para o que se digita.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja completa.
- [consultas.sql](exemplo/consultas.sql): usuários, permissões, um papel, a injeção acontecendo e a correção.

Roteiro de leitura:

1. Rode o `banco.sql` como `root`.
2. Rode os blocos 1 a 3 e leia cada `SHOW GRANTS`.
3. Antes do bloco 7, abra uma conexão nova como `ana_vendas` e tente `DELETE FROM loja.produto;`.
4. Rode os blocos 4 a 6. Leia o comando montado antes de executá-lo.
5. Rode o bloco 7 e faça um backup da loja no terminal.

Experimente: conectado como `bi`, rode `SELECT * FROM loja.cliente;` e depois `INSERT INTO loja.categoria (nome) VALUES ('X');`.

## Exercícios

1. [EXERCICIO-01-quem-pode-o-que.md](exercicios/EXERCICIO-01-quem-pode-o-que.md) (fixação): decidir permissões e reconhecer uma injeção.
2. [EXERCICIO-02-usuarios-da-loja.md](exercicios/EXERCICIO-02-usuarios-da-loja.md) (aplicação): criar os usuários de três funções.
3. [EXERCICIO-03-fechando-a-porta.md](exercicios/EXERCICIO-03-fechando-a-porta.md) (desafio): explorar uma consulta vulnerável, corrigir e fazer backup.

## Auto-avaliação

- [ ] Sei criar um usuário e conferir o que ele pode
- [ ] Sei explicar o menor privilégio
- [ ] Sei montar um exemplo de SQL injection e corrigi-lo
- [ ] Sei por que escapar aspas não basta
- [ ] Fiz um backup e restaurei

Este módulo fecha o bloco de SQL. Antes de seguir, vale fazer a [revisão de SQL](../revisoes/README.md), que mistura tudo o que o bloco ensinou.

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1142. ... command denied to user` | Falta a permissão para aquela operação naquela tabela |
| `Error Code: 1045. Access denied for user` | Senha errada, ou o par nome e origem não existe |
| `Error Code: 1396. Operation CREATE USER failed` | O usuário já existe |
| Permissões do papel não funcionam | Faltou `SET DEFAULT ROLE`, ou reconectar |
| Backup restaurado com acentos quebrados | Arquivo gerado com `>` no PowerShell, ou sem `--default-character-set=utf8mb4` |

---

Anterior: [Módulo 15](../modulo-15-indices-e-desempenho/) | Próximo: [Módulo 17 — Por que NoSQL](../modulo-17-por-que-nosql/)
