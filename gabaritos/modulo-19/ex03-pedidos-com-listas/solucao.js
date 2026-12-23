// Gabarito do exercício 03 do módulo 19.
// Rode antes o banco.js do exemplo do módulo.

use('loja');

// Resultado esperado:
// { numero: 1 }
// { numero: 3 }
db.pedidos.find({ 'cliente.cidade': 'Maringá', status: { $ne: 'cancelado' } }, { _id: 0, numero: 1 });

// Resultado esperado:
// { numero: 2 }
// { numero: 3 }
db.pedidos.find({ 'itens.quantidade': { $gte: 2 } }, { _id: 0, numero: 1 });

// Resultado esperado:
// { numero: 1 }
// { numero: 3 }
// { numero: 4 }
db.pedidos.find({ itens: { $elemMatch: { preco: { $gt: 100 }, quantidade: 1 } } }, { _id: 0, numero: 1 });

// Resultado esperado:
// { numero: 3 }
// { numero: 4 }
db.pedidos.find({ data: { $gte: ISODate('2026-08-01'), $lt: ISODate('2026-09-01') } }, { _id: 0, numero: 1 });

db.pedidos.updateOne({ numero: 2 }, { $push: { itens: { produto: 'Romance', quantidade: 1, preco: 45 } } });

db.pedidos.updateOne({ numero: 2, 'itens.produto': 'Caneca' }, { $set: { 'itens.$.quantidade': 6 } });

// Resultado esperado:
// { itens: [ { produto: 'Caneca', quantidade: 6, preco: 35 }, { produto: 'Romance', quantidade: 1, preco: 45 } ] }
db.pedidos.find({ numero: 2 }, { _id: 0, itens: 1 });
