// Módulo 23: as mesmas perguntas em documentos. Rode o banco.js antes.

use('entregas');

// 1. O cardápio: um documento, sem junção.
// Resultado esperado:
// { pratos: [ { nome: 'Lasanha', preco: 42 }, { nome: 'Nhoque', preco: 36 }, { nome: 'Tiramisu', preco: 18 } ] }
db.restaurantes.findOne({ _id: 1 }, { _id: 0, pratos: 1 });

// 2. A tela de acompanhamento: tudo já está no pedido.
// Resultado esperado:
// { restaurante: { nome: 'Cantina Bela' }, status: 'A CAMINHO', itens: [ { prato: 'Lasanha', quantidade: 1, preco: 42 }, { prato: 'Nhoque', quantidade: 1, preco: 36 } ] }
db.pedidos.findOne({ _id: 5 }, { _id: 0, 'restaurante.nome': 1, status: 1, itens: 1 });

// 3. O histórico de um cliente, com o total de cada pedido.
// Resultado esperado:
// { _id: 1, status: 'ENTREGUE', total: 102 }
// { _id: 3, status: 'ENTREGUE', total: 84 }
db.pedidos.aggregate([
  { $match: { clienteId: 1 } },
  { $sort: { _id: 1 } },
  { $project: { status: 1, total: { $sum: { $map: {
    input: '$itens', as: 'i', in: { $multiply: ['$$i.quantidade', '$$i.preco'] } } } } } }
]);

// 4. Faturamento e nota média por restaurante, só entregues.
//    Quem não vendeu nada não aparece: o pipeline parte dos pedidos.
// Resultado esperado:
// { _id: 'Sushi Norte', faturamento: 163.9, notaMedia: 3.5 }
// { _id: 'Cantina Bela', faturamento: 102, notaMedia: 5 }
db.pedidos.aggregate([
  { $match: { status: 'ENTREGUE' } },
  { $project: { restaurante: 1, nota: '$avaliacao.nota', total: { $sum: { $map: {
    input: '$itens', as: 'i', in: { $multiply: ['$$i.quantidade', '$$i.preco'] } } } } } },
  { $group: { _id: '$restaurante.nome', faturamento: { $sum: '$total' }, notaMedia: { $avg: '$nota' } } },
  { $sort: { faturamento: -1 } }
]);

// 5. "Uma avaliação por pedido" vem do formato: há um só campo avaliacao.
//    Já "nota de 1 a 5" precisaria de validação. Sem ela, isto passa:
// Resultado esperado:
// { acknowledged: true, insertedId: null, matchedCount: 1, modifiedCount: 1, upsertedCount: 0 }
db.pedidos.updateOne({ _id: 1 }, { $set: { 'avaliacao.nota': 50 } });
