# Módulo 07 — Restrições

Uma tabela só com tipos aceita um produto sem nome, com preço negativo, numa categoria que não existe. O tipo diz o formato do dado, mas não diz se ele faz sentido. As **restrições** são as regras do negócio escritas dentro do banco: elas valem para qualquer programa, script ou pessoa que tente gravar.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Aplicar `NOT NULL`, `UNIQUE`, `DEFAULT` e `CHECK` a colunas
- [ ] Declarar chaves primárias compostas e chaves estrangeiras com nome
- [ ] Escolher entre `RESTRICT`, `CASCADE` e `SET NULL` no `ON DELETE`
- [ ] Acrescentar e remover restrições com `ALTER TABLE`
- [ ] Ler uma mensagem de erro e apontar qual regra foi quebrada

## Pré-requisitos

[Módulo 06](../modulo-06-modelo-fisico/) concluído: você cria e altera tabelas. Do [módulo 04](../modulo-04-modelo-logico/), a chave estrangeira.

## Conceito

### O porteiro

A restrição é o porteiro de um prédio com uma lista de regras: não importa quem está chegando nem com que pressa, quem não cumpre a regra não entra. Se a regra ficasse só no programa, um segundo programa, ou um `INSERT` digitado à mão, passaria por fora.

### As restrições

```sql
CREATE TABLE produto (
    id           INT PRIMARY KEY AUTO_INCREMENT,
    nome         VARCHAR(100) NOT NULL,
    preco        DECIMAL(10, 2) NOT NULL,
    estoque      INT NOT NULL DEFAULT 0,
    categoria_id INT NOT NULL,
    CONSTRAINT ck_produto_preco CHECK (preco > 0),
    CONSTRAINT ck_produto_estoque CHECK (estoque >= 0),
    CONSTRAINT fk_produto_categoria
        FOREIGN KEY (categoria_id) REFERENCES categoria (id)
);
```

| Restrição | Protege contra | Erro |
| --- | --- | --- |
| `NOT NULL` | Campo obrigatório vazio | `1048` (ou `1364`, se a coluna foi esquecida) |
| `UNIQUE` | Valor repetido | `1062` |
| `PRIMARY KEY` | Linha sem identificação ou repetida (`NOT NULL` mais `UNIQUE`) | `1062` |
| `CHECK` | Valor fora da regra | `3819` |
| `FOREIGN KEY` | Apontar para o que não existe, ou deixar órfãos | `1452`, `1451` |
| `DEFAULT` | Não recusa nada: preenche o que não foi informado | |

O `CHECK` aceita faixas e listas: `CHECK (prazo BETWEEN 1 AND 420)`, `CHECK (forma IN ('PIX', 'CARTAO'))`. Um detalhe que engana: se a coluna for `NULL`, o `CHECK` **deixa passar**, porque o resultado é "não sei", e não "falso". Para obrigar, combine com `NOT NULL`.

### Dar nome às restrições

`CONSTRAINT nome` é opcional, mas o nome aparece na mensagem de erro e é por ele que se remove a regra. Compare `Check constraint 'produto_chk_1' is violated` com `'ck_produto_preco'`. A trilha usa `uq_` para únicos, `ck_` para checagens e `fk_` para chaves estrangeiras. A chave primária não precisa: no MySQL ela sempre se chama `PRIMARY`.

### ON DELETE: o que fazer com os filhos

Quando a linha apontada vai ser apagada, quem decide o destino dos filhos é a chave estrangeira.

| Opção | O que acontece ao apagar a mãe | Use quando |
| --- | --- | --- |
| `RESTRICT` (padrão) | O banco recusa | O filho vale por si: não se apaga categoria com produtos |
| `CASCADE` | Os filhos são apagados junto | O filho é parte da mãe: itens de um pedido |
| `SET NULL` | A chave do filho vira `NULL` | O filho continua, sem o vínculo: o atendente que saiu |

```sql
FOREIGN KEY (pedido_id) REFERENCES pedido (id) ON DELETE CASCADE
```

`SET NULL` exige uma coluna que aceite `NULL`. O `ON UPDATE` funciona igual, para quando a chave da mãe muda.

### Restrições em tabelas que já existem

```sql
ALTER TABLE aluno ADD CONSTRAINT uq_aluno_matricula UNIQUE (matricula);
ALTER TABLE aluno MODIFY COLUMN nome VARCHAR(100) NOT NULL;
ALTER TABLE aluno DROP CONSTRAINT uq_aluno_matricula;
```

O banco confere os dados que já estão lá: se algum quebra a regra nova, o `ALTER` é recusado e nada muda.

**Regra de ouro: regra que o banco consegue conferir fica no banco.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja com todas as restrições. É o banco dos módulos seguintes.
- [consultas.sql](exemplo/consultas.sql): uma tentativa de violação para cada restrição, o `ON DELETE` e o `ALTER TABLE`.

Roteiro de leitura:

1. No `banco.sql`, encontre uma restrição de cada tipo e diga qual frase do negócio ela escreve.
2. Rode o `banco.sql` inteiro.
3. Rode os blocos 1 a 8. Para cada erro, ache na mensagem o nome da coluna ou da restrição.
4. Rode os blocos 9 a 12 e explique por que o pedido 14 saiu e o pedido 1 não.
5. Rode os blocos 13 a 15.

Experimente: troque, no `banco.sql`, o `ON DELETE CASCADE` dos itens por nada (o padrão), rode de novo e repita o bloco 11. Depois desfaça.

## Exercícios

1. [EXERCICIO-01-qual-restricao.md](exercicios/EXERCICIO-01-qual-restricao.md) (fixação): escolher a restrição de cada regra de negócio.
2. [EXERCICIO-02-blindando-a-escola.md](exercicios/EXERCICIO-02-blindando-a-escola.md) (aplicação): acrescentar as restrições da escola com `ALTER TABLE`.
3. [EXERCICIO-03-escolhendo-o-on-delete.md](exercicios/EXERCICIO-03-escolhendo-o-on-delete.md) (desafio): decidir o destino dos filhos num sistema de cinema.

## Auto-avaliação

- [ ] Sei dizer qual restrição escreve cada regra de negócio
- [ ] Sei por que um `CHECK` não barra `NULL`
- [ ] Sei escrever uma chave estrangeira com nome e `ON DELETE`
- [ ] Sei explicar quando `CASCADE` é perigoso
- [ ] Acrescentei uma restrição a uma tabela com dados

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1062. Duplicate entry '...' for key 'uq_...'` | O valor, ou a combinação de colunas, já existe |
| `Error Code: 3819. Check constraint 'ck_...' is violated` | O valor quebra a regra. O nome diz qual |
| `Error Code: 1364. Field 'preco' doesn't have a default value` | A coluna é obrigatória, não tem `DEFAULT` e ficou fora do `INSERT` |
| `Error Code: 1451` ao apagar | Há filhos apontando, e a chave estrangeira é `RESTRICT` |
| `Error Code: 1830. Column '...' cannot be NOT NULL: needed in a foreign key constraint ... SET NULL` | `ON DELETE SET NULL` numa coluna obrigatória |

---

Anterior: [Módulo 06](../modulo-06-modelo-fisico/) | Próximo: [Módulo 08 — INSERT, UPDATE e DELETE](../modulo-08-insert-update-delete/)
