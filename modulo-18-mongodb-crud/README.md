# Módulo 18 — MongoDB: documentos e CRUD

O **MongoDB** é um banco de documentos: em vez de linhas em tabelas, ele guarda fichas, cada uma com os campos que precisar. Este módulo instala o banco e faz com ele o que você já sabe fazer em SQL: inserir, buscar, alterar e apagar.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Instalar o MongoDB e conectar com o `mongosh`
- [ ] Relacionar banco, coleção e documento com banco, tabela e linha
- [ ] Inserir e buscar documentos
- [ ] Alterar com `$set`, `$inc` e `$unset` e apagar documentos

## Pré-requisitos

[Módulo 17](../modulo-17-por-que-nosql/) concluído. Nenhum conhecimento de JavaScript é necessário.

## Conceito

### Instalação no Windows

1. Baixe o **MongoDB Community Server** (MSI) em `mongodb.com/try/download/community`. Na instalação, escolha *Complete* e mantenha "Install MongoDB as a Service". O **Compass**, a interface gráfica, pode ser instalado junto.
2. Baixe o **MongoDB Shell** (`mongosh`) em `mongodb.com/try/download/shell`. Ele é um programa separado.
3. Abra um terminal e rode `mongosh`. Se o prompt virar `test>`, está conectado.

A trilha foi conferida no MongoDB 8.0. Na lista de versões da página de download, escolha a **8.0**.

### Como ler os resultados da trilha

Para trocar de banco, os arquivos usam `use('loja');`, que funciona colado no `mongosh` e dentro de um `load`. Digitando à mão, `use loja` também serve.

Nos arquivos `.js`, o resultado esperado vem em comentário, com um documento por linha e sem os colchetes. No `mongosh`, o mesmo resultado aparece entre colchetes e quebrado em várias linhas. `vazio` quer dizer que nada voltou, `erro 121` é o código de um erro (o `mongosh` mostra a mensagem) e `ObjectId('...')` é um identificador, diferente a cada carga.

### Coleção e documento

| Relacional | MongoDB |
| --- | --- |
| Banco | Banco (`use loja`) |
| Tabela | Coleção (`db.produtos`) |
| Linha | Documento |
| Coluna | Campo |
| Chave primária | `_id`, criado sozinho como um `ObjectId` |
| `CREATE TABLE` | Não precisa: a coleção nasce no primeiro documento |

Um documento se parece com um objeto:

```javascript
{ nome: 'Camiseta', preco: 59.9, tamanho: 'M', cor: 'azul' }
```

### CRUD

| Em SQL | No mongosh |
| --- | --- |
| `INSERT` | `insertOne`, `insertMany` |
| `SELECT` | `find`, `findOne` |
| `SELECT COUNT(*)` | `countDocuments` |
| `UPDATE` | `updateOne`, `updateMany` |
| `DELETE` | `deleteOne`, `deleteMany` |

```javascript
db.produtos.find({ categoria: 'informatica' }, { _id: 0, nome: 1 });
db.produtos.updateOne({ nome: 'Fone' }, { $set: { preco: 139.9 } });
db.produtos.deleteOne({ nome: 'Caneca' });
```

O primeiro argumento do `find` é o **filtro** (o `WHERE`), e o segundo, a **projeção** (as colunas): `1` mostra, `0` esconde. O `update` sempre diz **o que fazer**: `$set` grava, `$inc` soma, `$unset` remove.

### Cuidados novos

O banco não sabe quais campos deveriam existir. Um nome digitado errado cria um campo novo, sem reclamar. E os nomes diferenciam maiúsculas: `cor` e `Cor` são campos distintos. A trilha usa coleções no plural e campos em `camelCase`, sem acento.

O hábito do módulo 08 continua: antes de `updateMany` ou `deleteMany`, rode o `find` com o mesmo filtro. `deleteMany({})` apaga tudo.

**Regra de ouro: o filtro decide o alcance. Confira-o com `find` antes de alterar.**

## Exemplo guiado

- [banco.js](exemplo/banco.js): recria o banco `loja` com cinco produtos diferentes.
- [consultas.js](exemplo/consultas.js): o CRUD completo, instrução por instrução.

No `mongosh`, carregue o banco com `load('C:/caminho/com/barras/normais/banco.js')`. As instruções do `consultas.js` são para colar uma de cada vez: o `load` não mostra os resultados.

Roteiro de leitura:

1. Carregue o `banco.js`.
2. Rode os blocos 1 a 4 e compare os documentos entre si.
3. Rode os blocos 5 a 9 e confira cada mudança com `findOne`.
4. No 10, encontre o campo criado por engano.
5. Rode 11 e 12 e leia a mensagem de chave repetida.

Experimente: no Compass, conecte em `localhost:27017`, abra o banco `loja` e edite um documento pela tela.

## Exercícios

1. [EXERCICIO-01-traduzindo.md](exercicios/EXERCICIO-01-traduzindo.md) (fixação): traduzir comandos SQL para o `mongosh`.
2. [EXERCICIO-02-acervo-da-biblioteca.md](exercicios/EXERCICIO-02-acervo-da-biblioteca.md) (aplicação): criar e consultar um acervo com itens diferentes.
3. [EXERCICIO-03-estoque-em-movimento.md](exercicios/EXERCICIO-03-estoque-em-movimento.md) (desafio): aplicar mudanças no catálogo sem atingir o que não devia.

## Auto-avaliação

- [ ] Conectei com o `mongosh`
- [ ] Sei o que são coleção, documento e `_id`
- [ ] Sei filtrar e escolher campos no `find`
- [ ] Sei a diferença entre `updateOne` e `updateMany`
- [ ] Sei por que um erro de digitação passa sem aviso

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `MongoNetworkError: connect ECONNREFUSED` | O serviço MongoDB está parado |
| `'mongosh' não é reconhecido como um comando` | O shell não foi instalado ou não está no `PATH` |
| `MongoInvalidArgumentError: Update document requires atomic operators` | Faltou o `$set` no `update` |
| `E11000 duplicate key error` | `_id` (ou campo de índice único) repetido |
| `find` volta vazio | Nome do campo ou do banco errado. Confira `db` e um `findOne()` |

---

Anterior: [Módulo 17](../modulo-17-por-que-nosql/) | Próximo: [Módulo 19 — Consultas no MongoDB](../modulo-19-consultas-mongodb/)
