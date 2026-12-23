# Módulo 12 — JOINs

A normalização separou os assuntos: o pedido guarda só o número do cliente, o item só o número do produto. Na hora de mostrar, ninguém quer ler números. O **JOIN** remonta a informação, juntando linhas de tabelas diferentes pela chave.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Juntar duas ou mais tabelas com `INNER JOIN`
- [ ] Usar `LEFT JOIN` para manter linhas sem par e encontrar o que falta
- [ ] Juntar uma tabela com ela mesma
- [ ] Reconhecer um produto cartesiano

## Pré-requisitos

[Módulo 11](../modulo-11-agregacao/) concluído. Do [módulo 04](../modulo-04-modelo-logico/), as chaves estrangeiras.

## Conceito

### Ligar duas listas

Você tem a lista de alunos com o número da turma e a lista de turmas com o nome de cada número. Juntar é percorrer a primeira e, para cada aluno, buscar na segunda a linha com o mesmo número.

```sql
SELECT p.nome, c.nome
FROM produto AS p
JOIN categoria AS c ON c.id = p.categoria_id;
```

O `ON` diz **como as linhas se encontram**, quase sempre chave estrangeira igual a chave primária. Os apelidos (`p`, `c`) evitam repetir nomes e desfazem a ambiguidade entre `p.nome` e `c.nome`.

### INNER e LEFT

O diagrama compara o que cada junção devolve.

```mermaid
flowchart LR
    subgraph I ["INNER JOIN"]
        direction LR
        I1["Só as linhas<br>que têm par"]
    end
    subgraph L ["LEFT JOIN"]
        direction LR
        L1["Todas da esquerda;<br>sem par, NULL à direita"]
    end
```

| | `INNER JOIN` | `LEFT JOIN` |
| --- | --- | --- |
| Categoria sem produtos | Não aparece | Aparece, com `NULL` no produto |
| Pergunta típica | "Os produtos e suas categorias" | "Todas as categorias, com os produtos que houver" |

`JOIN` sozinho é `INNER JOIN`. O `RIGHT JOIN` é o espelho do `LEFT`, e na prática se prefere trocar a ordem das tabelas.

### Contar depois de um LEFT JOIN

A categoria sem produtos gera **uma** linha cheia de `NULL`. `COUNT(*)` conta 1; `COUNT(p.id)` conta 0, que é o certo.

### Anti-junção: encontrar o que falta

```sql
SELECT cl.nome
FROM cliente AS cl
LEFT JOIN pedido AS pe ON pe.cliente_id = cl.id
WHERE pe.id IS NULL;        -- clientes que nunca compraram
```

### ON ou WHERE

Num `LEFT JOIN`, uma condição sobre a tabela da direita no `WHERE` elimina as linhas com `NULL` e transforma a junção em `INNER`. Se a intenção é "manter todos e trazer só alguns pares", a condição vai no `ON`.

### Auto-junção e produto cartesiano

A mesma tabela pode aparecer duas vezes, com apelidos diferentes, para comparar linhas entre si. E um `JOIN` sem a condição certa combina cada linha com todas: 11 produtos e 5 categorias viram 55 linhas. Resultado enorme e repetido é o sintoma.

**Regra de ouro: cada tabela a mais no `FROM` precisa de uma condição que a ligue às outras.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): a loja completa.
- [consultas.sql](exemplo/consultas.sql): nove blocos, do `INNER JOIN` à auto-junção.

Roteiro de leitura:

1. Rode o `banco.sql` e tenha o diagrama da loja (módulo 04) à vista.
2. Rode as consultas 1 a 3, seguindo com o dedo as chaves no diagrama.
3. Compare a 4 com a 5: qual categoria sumiu?
4. Rode a 6 e a 8: as duas encontram linhas sem par.
5. Compare as duas versões da 7, linha a linha.

Experimente: na consulta 3, apague a linha `ON pr.id = i.produto_id` e troque por `ON 1 = 1`. Quantas linhas vieram, e por quê?

## Exercícios

1. [EXERCICIO-01-que-join-e-esse.md](exercicios/EXERCICIO-01-que-join-e-esse.md) (fixação): prever quantas linhas cada junção devolve.
2. [EXERCICIO-02-juntando-o-streaming.md](exercicios/EXERCICIO-02-juntando-o-streaming.md) (aplicação): consultas com várias tabelas.
3. [EXERCICIO-03-quem-ficou-de-fora.md](exercicios/EXERCICIO-03-quem-ficou-de-fora.md) (desafio): encontrar o que falta e contar com zeros.

## Auto-avaliação

- [ ] Sei escrever o `ON` a partir das chaves do diagrama
- [ ] Sei quando preciso de `LEFT JOIN`
- [ ] Sei encontrar as linhas sem par
- [ ] Sei por que `COUNT(*)` erra depois de um `LEFT JOIN`
- [ ] Sei reconhecer um produto cartesiano

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1052. Column 'nome' in field list is ambiguous` | Duas tabelas têm a coluna. Prefixe com o apelido |
| Muitas linhas repetidas | Faltou uma condição de junção, ou há um 1:N a mais no caminho |
| `LEFT JOIN` se comporta como `INNER` | Condição sobre a tabela da direita no `WHERE` |
| Grupo vazio conta 1 | `COUNT(*)` no lugar de `COUNT(coluna da direita)` |
| Totais dobrados | Dois `JOIN` 1:N independentes multiplicam as linhas. Agregue separado |

---

Anterior: [Módulo 11](../modulo-11-agregacao/) | Próximo: [Módulo 13 — Subconsultas e views](../modulo-13-subconsultas-e-views/)
