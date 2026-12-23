// Gabarito do exercício 01 do módulo 18.
// Rode antes o banco.js do exemplo do módulo.

use('loja');

// Resultado esperado:
// { _id: ObjectId('...'), nome: 'Romance', categoria: 'livros', preco: 45, estoque: 12, paginas: 320, autor: 'M. Ribeiro' }
db.produtos.find({ categoria: 'livros' });

// Resultado esperado:
// { nome: 'Caneca', estoque: 0 }
db.produtos.find({ estoque: 0 }, { _id: 0, nome: 1, estoque: 1 });

// Resultado esperado:
// { acknowledged: true, insertedId: ObjectId('...') }
db.produtos.insertOne({ nome: 'Agenda', categoria: 'papelaria', preco: 25, estoque: 50 });

// Resultado esperado:
// { acknowledged: true, insertedId: null, matchedCount: 2, modifiedCount: 2, upsertedCount: 0 }
db.produtos.updateMany({ categoria: 'informatica' }, { $inc: { estoque: 10 } });

// Resultado esperado:
// { acknowledged: true, deletedCount: 1 }
db.produtos.deleteOne({ nome: 'Romance' });

// Resultado esperado:
// 2
db.produtos.countDocuments({ categoria: 'informatica' });
