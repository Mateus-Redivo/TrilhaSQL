// Gabarito do exercício 02 do módulo 21.
// Rode antes o banco.js do exemplo do módulo.

use('loja');

// Resultado esperado:
// { _id: 'casa', media: 82 }
// { _id: 'informatica', media: 1662.63 }
// { _id: 'livros', media: 77.5 }
// { _id: 'vestuario', media: 59.9 }
db.produtos.aggregate([
  { $group: { _id: '$categoria', media: { $avg: '$preco' } } },
  { $sort: { _id: 1 } },
  { $project: { media: { $round: ['$media', 2] } } }
]);

// Resultado esperado:
// { valor: 23682 }
db.produtos.aggregate([
  { $group: { _id: null, valor: { $sum: { $multiply: ['$preco', '$estoque'] } } } },
  { $project: { _id: 0, valor: { $round: ['$valor', 2] } } }
]);

// Resultado esperado:
// { _id: 'pago', pedidos: 2 }
// { _id: 'aberto', pedidos: 1 }
// { _id: 'cancelado', pedidos: 1 }
db.pedidos.aggregate([
  { $group: { _id: '$status', pedidos: { $sum: 1 } } },
  { $sort: { pedidos: -1, _id: 1 } }
]);

// Resultado esperado:
// { _id: 'Caneca', unidades: 4 }
// { _id: 'Romance', unidades: 2 }
// { _id: 'Luminária', unidades: 1 }
// { _id: 'Mouse sem fio', unidades: 1 }
// { _id: 'Notebook', unidades: 1 }
db.pedidos.aggregate([
  { $match: { status: { $ne: 'cancelado' } } },
  { $unwind: '$itens' },
  { $group: { _id: '$itens.produto', unidades: { $sum: '$itens.quantidade' } } },
  { $sort: { unidades: -1, _id: 1 } }
]);
