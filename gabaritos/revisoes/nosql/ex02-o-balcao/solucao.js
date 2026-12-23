// Gabarito da revisão 2 de NoSQL. Rode antes o pousada.js.

use('pousada');

// Resultado esperado:
// { hospede: 'Marina Alves', quarto: 201 }
// { hospede: 'Marina Alves', quarto: 301 }
// { hospede: 'Paula Nunes', quarto: 201 }
db.reservas.find({ status: { $ne: 'cancelada' }, noites: { $gte: 3 } }, { _id: 0, hospede: 1, quarto: 1 });

// Resultado esperado:
// { _id: 1 }
// { _id: 5 }
db.reservas.find({ 'consumo.item': 'Chocolate' }, { _id: 1 });

db.reservas.updateOne({ _id: 5 }, { $push: { consumo: { item: 'Água', quantidade: 2, preco: 5 } } });

db.reservas.updateOne({ _id: 5 }, { $set: { status: 'encerrada' } });

// Resultado esperado:
// { status: 'encerrada', consumo: [ { item: 'Chocolate', quantidade: 3, preco: 9 }, { item: 'Água', quantidade: 2, preco: 5 } ] }
db.reservas.find({ _id: 5 }, { _id: 0, status: 1, consumo: 1 });
