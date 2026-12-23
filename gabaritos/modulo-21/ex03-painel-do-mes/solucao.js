// Gabarito do exercício 03 do módulo 21.
// Rode antes o banco.js do exemplo do módulo.

use('loja');

// Item 2.
// Resultado esperado:
// { _id: 'Londrina', pedidos: 1, clientes: [ 'Bruno Lima' ] }
// { _id: 'Maringá', pedidos: 2, clientes: [ 'Ana Souza', 'Carla Mendes' ] }
db.pedidos.aggregate([
  { $match: { status: { $ne: 'cancelado' } } },
  { $group: { _id: '$cliente.cidade', pedidos: { $sum: 1 }, clientes: { $addToSet: '$cliente.nome' } } },
  { $sort: { _id: 1 } },
  // a ordem de um $addToSet não é garantida
  { $project: { pedidos: 1, clientes: { $sortArray: { input: '$clientes', sortBy: 1 } } } }
]);

// Item 1 (no fim para o enunciado mostrar este resultado).
// Resultado esperado:
// { faturamento: 3999, nome: 'Notebook', categoria: 'informatica' }
// { faturamento: 140, nome: 'Caneca', categoria: 'casa' }
// { faturamento: 129, nome: 'Luminária', categoria: 'casa' }
db.pedidos.aggregate([
  { $match: { status: { $ne: 'cancelado' } } },
  { $unwind: '$itens' },
  { $group: { _id: '$itens.produto', faturamento: { $sum: { $multiply: ['$itens.quantidade', '$itens.preco'] } } } },
  { $sort: { faturamento: -1 } },
  { $limit: 3 },
  { $lookup: { from: 'produtos', localField: '_id', foreignField: 'nome', as: 'produto' } },
  { $unwind: '$produto' },
  { $project: { _id: 0, nome: '$_id', faturamento: 1, categoria: '$produto.categoria' } }
]);
