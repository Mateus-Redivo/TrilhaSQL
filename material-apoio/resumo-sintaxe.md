# Resumo de sintaxe

Cola rápida para consultar durante os exercícios. Ela não substitui o README de cada módulo: aqui está só a forma, sem a explicação de por que as coisas são assim.

## Mapa rápido

### As peças

| Peça | O que é | Exemplo na trilha |
| --- | --- | --- |
| Servidor (SGBD) | O programa que guarda os dados | MySQL 8.4, serviço `MySQL84`, porta `3306` |
| Cliente | O programa onde você escreve e lê | MySQL Workbench, ou `mysql` no terminal |
| Banco de dados | Um conjunto de tabelas | `loja`, `biblioteca` |
| Tabela | Linhas com as mesmas colunas | `produto`, `cliente` |
| Script | Arquivo `.sql` com vários comandos | `banco.sql`, `consultas.sql` |

### Lendo a resposta do banco

| No terminal | No Workbench (painel Output) | Quer dizer |
| --- | --- | --- |
| `2 rows in set` | `2 row(s) returned` | Consulta com 2 linhas de resultado |
| `Empty set` | `0 row(s) returned` | Consulta válida, sem nenhuma linha. Não é erro |
| `Query OK, 1 row affected` | `1 row(s) affected` | Um comando alterou 1 linha |
| `Query OK, 0 rows affected` | `0 row(s) affected` | Rodou, mas não encontrou nada para alterar |
| `ERROR 1146 (42S02): ...` | `Error Code: 1146. ...` | Erro: o comando foi recusado inteiro |

### Códigos de erro mais comuns

| Código | Mensagem (trecho) | Causa mais comum |
| --- | --- | --- |
| `1007` | `Can't create database 'loja'; database exists` | `CREATE DATABASE` de um banco que já existe |
| `1045` | `Access denied for user 'root'@'localhost'` | Senha errada |
| `1046` | `No database selected` | Faltou o `USE nome_do_banco;` |
| `1048` | `Column 'nome' cannot be null` | Valor vazio numa coluna obrigatória |
| `1049` | `Unknown database 'lojas'` | Nome do banco errado |
| `1050` | `Table '...' already exists` | `CREATE TABLE` repetido |
| `1051` | `Unknown table` | `DROP TABLE` de tabela que não existe |
| `1052` | `Column 'id' in field list is ambiguous` | Faltou o apelido da tabela numa junção |
| `1054` | `Unknown column 'precos' in 'field list'` | Nome de coluna errado |
| `1062` | `Duplicate entry '...' for key '...'` | Valor repetido numa coluna que não aceita repetição |
| `1064` | `You have an error in your SQL syntax ... near '...'` | Erro de digitação no comando; o problema está no começo do trecho depois de `near`, ou logo antes |
| `1111` | `Invalid use of group function` | Agregação no `WHERE`; use `HAVING` |
| `1142` | `command denied to user` | Falta permissão na tabela |
| `1143` | `command denied ... for column` | Falta permissão na coluna |
| `1146` | `Table 'loja.produtos' doesn't exist` | Nome da tabela errado, ou o `banco.sql` não foi rodado |
| `1242` | `Subquery returns more than 1 row` | Subconsulta que deveria devolver um valor devolveu vários |
| `1248` | `Every derived table must have its own alias` | Subconsulta no `FROM` sem apelido |
| `1292` | `Incorrect date value: '2026-02-31'` | Data que não existe |
| `1366` | `Incorrect decimal value: 'cento e vinte'` | Texto numa coluna de número |
| `1406` | `Data too long for column` | Texto maior que a coluna |
| `1451` | `Cannot delete or update a parent row` | Ainda há filhos apontando para a linha |
| `1452` | `Cannot add or update a child row: a foreign key constraint fails` | A linha aponta para algo que não existe em outra tabela |
| `2003` | `Can't connect to MySQL server on 'localhost:3306'` | O servidor está parado |
| `3819` | `Check constraint '...' is violated.` | O valor quebra uma regra `CHECK` da tabela |

## Sintaxe, módulo a módulo

### O Workbench (módulo 00)

| Ação | Atalho |
| --- | --- |
| Abrir um script | **File > Open SQL Script...** |
| Rodar o arquivo inteiro (ou o trecho selecionado) | `Ctrl + Shift + Enter` |
| Rodar só o comando onde está o cursor | `Ctrl + Enter` |
| Ver um banco novo no painel Schemas | Ícone de atualizar do painel |

### O terminal (módulo 00, opcional)

```bash
mysql --default-character-set=utf8mb4 -u root -p
```

```text
mysql> source C:/caminho/com/barras/normais/banco.sql
mysql> USE loja;
mysql> SELECT * FROM produto;
mysql> exit
```

### O começo de todo script de banco (módulo 00)

```sql
SET NAMES utf8mb4;           -- o arquivo está em UTF-8: acentos gravados certo

DROP DATABASE IF EXISTS loja;  -- apaga o banco, se existir (rodar de novo = recomeçar)
CREATE DATABASE loja;          -- cria o banco vazio
USE loja;                      -- os próximos comandos são para este banco
```

### Comentários (módulo 00)

```sql
-- Comentário de uma linha: o banco ignora tudo depois dos dois traços.
SELECT * FROM produto;  -- também pode vir no fim da linha
```

### A primeira consulta (módulo 00)

```sql
SELECT * FROM produto;                              -- todas as colunas, todas as linhas
SELECT nome, preco FROM produto;                    -- só algumas colunas
SELECT nome, preco FROM produto WHERE preco < 100;  -- só as linhas que passam no filtro
SELECT COUNT(*) FROM produto;                       -- quantas linhas existem
```

### Datas (módulo 01)

```sql
-- O SQL escreve datas como ano-mês-dia, entre aspas simples.
'2026-03-05'   -- 5 de março de 2026, sem a dúvida entre 05/03 e 03/05
```

### Estrutura e conteúdo (módulo 02)

```sql
DESCRIBE produto;       -- a estrutura: uma linha por coluna (Field, Type, Null, Key...)
SELECT * FROM produto;  -- o conteúdo: uma linha por registro
```

### Chave primária (módulo 02)

```sql
id INT PRIMARY KEY AUTO_INCREMENT      -- artificial: o banco numera sozinho
uf CHAR(2) PRIMARY KEY                 -- natural: a informação já é única
PRIMARY KEY (animal_id, vacina, data)  -- composta: só a combinação é única
```

### NULL (módulo 02)

```sql
WHERE telefone = NULL    -- nunca encontra nada: comparar com NULL dá "não sei"
WHERE telefone IS NULL   -- o jeito certo (detalhes no módulo 09)
```

### Os três níveis de modelo (módulo 03)

| Nível | Pergunta | Notação na trilha | Módulo |
| --- | --- | --- | --- |
| Conceitual | O que guardar e como as coisas se ligam? | Chen | 03 |
| Lógico | Quais tabelas, colunas e chaves? | Pé de galinha | 04 |
| Físico | Com que tipos e com qual SQL? | `CREATE TABLE` | 06 |

### Notação de Chen (módulo 03)

| Símbolo | Significa |
| --- | --- |
| Retângulo | Entidade |
| Losango | Relacionamento |
| Elipse (sublinhada ou com ●) | Atributo (identificador) |
| Elipse ligada a elipses | Atributo composto |
| Elipse dupla | Atributo multivalorado |
| Elipse tracejada | Atributo derivado |
| `(mín,máx)` na linha | Quantas ocorrências daquela entidade se ligam a uma do outro lado |

```text
Cliente --(1,1)-- < faz > --(0,n)-- Pedido
"um cliente faz (0,n) pedidos"  /  "um pedido é feito por (1,1) cliente"
```

| Também se escreve | Significa |
| --- | --- |
| `0..1`, `1..*`, `0..*` | O mesmo que `(0,1)`, `(1,n)`, `(0,n)` |
| `1:1`, `1:N`, `N:N` | Só os máximos |

### Do conceitual ao lógico (módulo 04)

| Conceitual | Lógico |
| --- | --- |
| Entidade | Tabela |
| Identificador | Chave primária (natural ou `id`) |
| Atributo composto | Uma coluna por parte |
| Atributo multivalorado | Tabela nova |
| Atributo derivado | Nenhuma coluna |
| 1:N | Chave estrangeira no lado N |
| 1:1 | Chave estrangeira única no lado opcional |
| N:N | Tabela associativa com as duas chaves |

### Chave estrangeira (módulo 04)

```sql
CREATE TABLE item_pedido (
    pedido_id  INT NOT NULL,
    produto_id INT NOT NULL,
    quantidade INT NOT NULL,
    PRIMARY KEY (pedido_id, produto_id),                  -- o par não se repete
    FOREIGN KEY (pedido_id)  REFERENCES pedido (id),      -- aponta para a mãe
    FOREIGN KEY (produto_id) REFERENCES produto (id)
);
-- 1452: a linha aponta para algo que não existe
-- 1451: ainda existem filhos apontando para a linha que você quer apagar
```

### Pé de galinha (módulo 04)

| Ponta | Leitura |
| --- | --- |
| `\|\|` | Exatamente um |
| `o\|` | Zero ou um |
| `\|{` | Um ou muitos |
| `o{` | Zero ou muitos |

### Normalização (módulo 05)

| Forma | Exige |
| --- | --- |
| 1FN | Um valor por célula, sem grupos repetidos |
| 2FN | Nada depende só de parte de uma chave composta |
| 3FN | Nada depende de outra coluna que não seja a chave |

### Criar e alterar tabelas (módulos 06 e 07)

```sql
CREATE TABLE produto (
    id        INT PRIMARY KEY AUTO_INCREMENT,
    categoria_id INT NOT NULL,
    nome      VARCHAR(100) NOT NULL,
    preco     DECIMAL(10, 2) NOT NULL,
    ativo     BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT uq_produto_nome UNIQUE (nome),
    CONSTRAINT ck_produto_preco CHECK (preco > 0),
    CONSTRAINT fk_produto_categoria FOREIGN KEY (categoria_id) REFERENCES categoria (id)
);
ALTER TABLE produto ADD COLUMN estoque INT NOT NULL DEFAULT 0;
ALTER TABLE produto MODIFY COLUMN nome VARCHAR(150) NOT NULL;
ALTER TABLE produto DROP COLUMN estoque;
DROP TABLE produto;
```

### Inserir, alterar e apagar (módulo 08)

```sql
INSERT INTO categoria (nome) VALUES ('Redes'), ('Energia');
UPDATE produto SET preco = preco * 1.1 WHERE categoria_id = 1;
DELETE FROM produto WHERE id = 7;   -- confira antes com SELECT e o mesmo WHERE
```

### Consultar (módulos 09 a 11)

```sql
SELECT categoria_id, COUNT(*) AS produtos, ROUND(AVG(preco), 2) AS media
FROM produto
WHERE nome LIKE 'M%' AND preco BETWEEN 10 AND 500 AND categoria_id IN (1, 2)
GROUP BY categoria_id
HAVING COUNT(*) > 1
ORDER BY media DESC
LIMIT 5 OFFSET 0;
-- CONCAT, UPPER, CHAR_LENGTH, ROUND, CURDATE, DATE_FORMAT, DATEDIFF, COALESCE,
-- CASE WHEN ... THEN ... ELSE ... END
```

### Junções, subconsultas e views (módulos 12 e 13)

```sql
SELECT c.nome, p.nome FROM categoria AS c LEFT JOIN produto AS p ON p.categoria_id = c.id;
SELECT nome FROM produto WHERE preco > (SELECT AVG(preco) FROM produto);
WITH caros AS (SELECT * FROM produto WHERE preco > 500) SELECT COUNT(*) FROM caros;
CREATE VIEW catalogo AS SELECT nome, preco FROM produto;
```

### Transações, índices e usuários (módulos 14 a 16)

```sql
START TRANSACTION; SAVEPOINT ponto; ROLLBACK TO SAVEPOINT ponto; COMMIT; ROLLBACK;
EXPLAIN SELECT * FROM produto WHERE nome = 'x';
CREATE INDEX idx_produto_nome ON produto (nome);
CREATE USER 'ana'@'localhost' IDENTIFIED BY 'senha forte';
GRANT SELECT ON loja.* TO 'ana'@'localhost';
PREPARE q FROM 'SELECT * FROM produto WHERE nome = ?'; EXECUTE q USING @nome;
```

### Procedimentos e gatilhos (módulo 14b)

```sql
DELIMITER //
CREATE PROCEDURE nome(IN p_id INT, OUT p_total DECIMAL(10, 2))
BEGIN
    SELECT SUM(valor) INTO p_total FROM pagamento WHERE pedido_id = p_id;
END //
CREATE TRIGGER trg BEFORE UPDATE ON produto FOR EACH ROW
BEGIN
    IF NEW.preco < 0 THEN SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'motivo'; END IF;
END //
DELIMITER ;
CALL nome(1, @total);
SHOW TRIGGERS;
```

 (módulos 17 e 22)

```sql
SELECT atributos->>'$.cor' FROM produto_json WHERE JSON_CONTAINS_PATH(atributos, 'one', '$.cor');
UPDATE produto SET atributos = JSON_SET(atributos, '$.ano', 2024) WHERE id = 1;
```

### MongoDB (módulos 18 a 21)

```javascript
use('loja');
db.produtos.insertOne({ nome: 'Caneca', preco: 35, tags: ['casa'] });
db.produtos.find({ preco: { $gte: 10 }, tags: 'casa' }, { _id: 0, nome: 1 }).sort({ preco: -1 }).limit(3);
db.produtos.updateOne({ nome: 'Caneca' }, { $inc: { estoque: 1 }, $push: { tags: 'presente' } });
db.produtos.deleteOne({ nome: 'Caneca' });
db.produtos.createIndex({ nome: 1 }, { unique: true });
db.pedidos.aggregate([
  { $unwind: '$itens' },
  { $group: { _id: '$itens.produto', unidades: { $sum: '$itens.quantidade' } } },
  { $sort: { unidades: -1 } }
]);
```
