// Gabarito do exercício 02 do módulo 23 (documentos).
// Rode antes o banco.js do exemplo do módulo.

use('entregas');

db.cupons.createIndex({ codigo: 1 }, { unique: true });
db.cupons.insertOne({ codigo: 'BEMVINDO10', percentual: 10, validade: ISODate('2026-12-31') });

db.pedidos.updateOne({ _id: 5 }, { $set: { cupom: { codigo: 'BEMVINDO10', percentual: 10 } } });

// Resultado esperado:
// { _id: 5, total: 70.2 }
db.pedidos.aggregate([
  { $match: { _id: 5 } },
  { $project: { total: { $round: [ { $multiply: [
    { $sum: { $map: { input: '$itens', as: 'i', in: { $multiply: ['$$i.quantidade', '$$i.preco'] } } } },
    { $divide: [ { $subtract: [100, { $ifNull: ['$cupom.percentual', 0] }] }, 100 ] }
  ] }, 2 ] } } }
]);
