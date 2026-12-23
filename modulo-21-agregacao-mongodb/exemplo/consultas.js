// Módulo 21: o pipeline de agregação.
// Rode o banco.js antes. Cada estágio recebe o que o anterior produziu.

use('loja');

// 1. $group: o GROUP BY. _id é o critério do grupo.
// Resultado esperado:
// { _id: 'casa', produtos: 2, unidades: 25 }
// { _id: 'informatica', produtos: 3, unidades: 44 }
// { _id: 'livros', produtos: 2, unidades: 14 }
// { _id: 'vestuario', produtos: 1, unidades: 30 }
db.produtos.aggregate([
  { $group: { _id: '$categoria', produtos: { $sum: 1 }, unidades: { $sum: '$estoque' } } },
  { $sort: { _id: 1 } }
]);

// 2. $match antes do $group é o WHERE; depois, é o HAVING.
// Resultado esperado:
// { _id: 'informatica', maisCaro: 3999 }
// { _id: 'casa', maisCaro: 129 }
// { _id: 'livros', maisCaro: 110 }
db.produtos.aggregate([
  { $match: { estoque: { $gt: 0 } } },
  { $group: { _id: '$categoria', maisCaro: { $max: '$preco' } } },
  { $match: { maisCaro: { $gt: 100 } } },
  { $sort: { maisCaro: -1 } }
]);

// 3. _id: null é um grupo só, com tudo.
// Resultado esperado:
// { total: 8, media: 670.85 }
db.produtos.aggregate([
  { $group: { _id: null, media: { $avg: '$preco' }, total: { $sum: 1 } } },
  { $project: { _id: 0, total: 1, media: { $round: ['$media', 2] } } }
]);

// 4. $unwind: um documento por elemento da lista.
// Resultado esperado:
// { numero: 1, itens: { produto: 'Notebook' } }
// { numero: 1, itens: { produto: 'Mouse sem fio' } }
db.pedidos.aggregate([
  { $match: { numero: 1 } },
  { $unwind: '$itens' },
  { $project: { _id: 0, numero: 1, 'itens.produto': 1 } }
]);

// 5. Total de cada pedido: $multiply dentro do $sum.
// Resultado esperado:
// { _id: 1, total: 4088.9 }
// { _id: 2, total: 140 }
// { _id: 3, total: 219 }
// { _id: 4, total: 899 }
db.pedidos.aggregate([
  { $unwind: '$itens' },
  { $group: { _id: '$numero', total: { $sum: { $multiply: ['$itens.quantidade', '$itens.preco'] } } } },
  { $sort: { _id: 1 } }
]);

// 6. Quanto cada cliente comprou, sem os cancelados.
// Resultado esperado:
// { cliente: 'Ana Souza', total: 4088.9 }
// { cliente: 'Carla Mendes', total: 219 }
// { cliente: 'Bruno Lima', total: 140 }
db.pedidos.aggregate([
  { $match: { status: { $ne: 'cancelado' } } },
  { $unwind: '$itens' },
  { $group: { _id: '$cliente.nome', total: { $sum: { $multiply: ['$itens.quantidade', '$itens.preco'] } } } },
  { $sort: { total: -1 } },
  { $project: { _id: 0, cliente: '$_id', total: { $round: ['$total', 2] } } }
]);

// 7. $lookup dentro do pipeline: a categoria de cada item vendido.
// Resultado esperado:
// { _id: 'casa', unidades: 5 }
// { _id: 'informatica', unidades: 3 }
// { _id: 'livros', unidades: 2 }
db.pedidos.aggregate([
  { $unwind: '$itens' },
  { $lookup: { from: 'produtos', localField: 'itens.produto', foreignField: 'nome', as: 'produto' } },
  { $unwind: '$produto' },
  { $group: { _id: '$produto.categoria', unidades: { $sum: '$itens.quantidade' } } },
  { $sort: { unidades: -1, _id: 1 } }
]);

// 8. Agrupar por mês a partir de uma data.
// Resultado esperado:
// { _id: '2026-07', pedidos: 2 }
// { _id: '2026-08', pedidos: 2 }
db.pedidos.aggregate([
  { $group: { _id: { $dateToString: { format: '%Y-%m', date: '$data' } }, pedidos: { $sum: 1 } } },
  { $sort: { _id: 1 } }
]);
