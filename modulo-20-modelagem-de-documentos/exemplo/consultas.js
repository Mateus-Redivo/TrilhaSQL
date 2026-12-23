// Módulo 20: juntar com $lookup, conferir com $jsonSchema.
// Rode o banco.js antes.

use('loja');

// 1. O pedido inteiro, com os itens, numa só leitura.
// Resultado esperado:
// { _id: 100, clienteId: 1, status: 'pago', itens: [ { produtoId: 10, nome: 'Notebook', quantidade: 1, preco: 3999 }, { produtoId: 11, nome: 'Mouse sem fio', quantidade: 1, preco: 89.9 } ] }
db.pedidos.findOne({ _id: 100 });

// 2. O nome do cliente está em outra coleção: duas buscas...
// Resultado esperado:
// { nome: 'Ana Souza' }
db.clientes.findOne({ _id: 1 }, { _id: 0, nome: 1 });

// 3. ...ou um $lookup, o parente do LEFT JOIN.
// Resultado esperado:
// { _id: 100, status: 'pago', cliente: [ { nome: 'Ana Souza' } ] }
// { _id: 101, status: 'aberto', cliente: [ { nome: 'Bruno Lima' } ] }
db.pedidos.aggregate([
  { $lookup: { from: 'clientes', localField: 'clienteId', foreignField: '_id', as: 'cliente' } },
  { $project: { _id: 1, status: 1, 'cliente.nome': 1 } }
]);

// 4. O preço do catálogo muda; o do pedido fica.
db.produtos.updateOne({ _id: 10 }, { $set: { preco: 4299 } });

// Resultado esperado:
// { itens: [ { produtoId: 10, nome: 'Notebook', quantidade: 1, preco: 3999 } ] }
db.pedidos.findOne({ _id: 100, 'itens.produtoId': 10 }, { _id: 0, 'itens.$': 1 });

// 5. Nada impede uma referência para um cliente que não existe.
// Resultado esperado:
// { acknowledged: true, insertedId: 102 }
db.pedidos.insertOne({ _id: 102, clienteId: 999, status: 'aberto', itens: [] });

// Resultado esperado:
// { _id: 102, clienteId: 999, status: 'aberto', itens: [], cliente: [] }
db.pedidos.aggregate([
  { $match: { _id: 102 } },
  { $lookup: { from: 'clientes', localField: 'clienteId', foreignField: '_id', as: 'cliente' } }
]);

db.pedidos.deleteOne({ _id: 102 });

// 6. Um índice único: o CPF, o e-mail, o que não pode repetir.
db.clientes.createIndex({ email: 1 }, { unique: true });

// Resultado esperado: erro 11000
db.clientes.insertOne({ _id: 3, nome: 'Outra Ana', email: 'ana@email.com' });

// 7. Validação: as regras que o banco passa a conferir.
// Resultado esperado:
// { ok: 1 }
db.runCommand({
  collMod: 'produtos',
  validator: { $jsonSchema: {
    required: ['nome', 'preco'],
    properties: {
      nome: { bsonType: 'string' },
      preco: { bsonType: ['double', 'int'], minimum: 0 }
    }
  } }
});

// Resultado esperado: erro 121
db.produtos.insertOne({ _id: 13, nome: 'Brinde', preco: -5 });

// Resultado esperado: erro 121
db.produtos.insertOne({ _id: 14, nome: 'Sem preço' });

// Resultado esperado:
// 3
db.produtos.countDocuments();
