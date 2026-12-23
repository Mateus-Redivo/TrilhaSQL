// Gabarito da revisão 3 de NoSQL. Rode antes o pousada.js.

use('pousada');

// Item 2.
// Resultado esperado:
// { _id: 'Água', unidades: 8 }
// { _id: 'Chocolate', unidades: 4 }
db.reservas.aggregate([
  { $match: { status: { $ne: 'cancelada' } } },
  { $unwind: '$consumo' },
  { $group: { _id: '$consumo.item', unidades: { $sum: '$consumo.quantidade' } } },
  { $sort: { unidades: -1, _id: 1 } }
]);

// Item 3.
db.runCommand({ collMod: 'reservas', validator: { $jsonSchema: {
  required: ['noites', 'status'],
  properties: {
    noites: { bsonType: 'int', minimum: 1 },
    status: { enum: ['confirmada', 'encerrada', 'cancelada'] }
  }
} } });

// Resultado esperado: erro 121
db.reservas.insertOne({ _id: 6, noites: 0, status: 'confirmada' });

// Item 1 (no fim para o enunciado mostrar este resultado).
// Resultado esperado:
// { _id: 'Marina Alves', total: 3089 }
// { _id: 'Paula Nunes', total: 907 }
// { _id: 'Otávio Reis', total: 150 }
db.reservas.aggregate([
  { $match: { status: { $ne: 'cancelada' } } },
  { $project: { hospede: 1, valor: { $add: [
    { $multiply: ['$noites', '$diaria'] },
    { $sum: { $map: { input: '$consumo', as: 'c', in: { $multiply: ['$$c.quantidade', '$$c.preco'] } } } }
  ] } } },
  { $group: { _id: '$hospede', total: { $sum: '$valor' } } },
  { $sort: { total: -1 } }
]);
