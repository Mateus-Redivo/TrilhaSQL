// Gabarito do exercício 02 do módulo 19.
// Rode antes o banco.js do exemplo do módulo.

use('loja');

// Resultado esperado:
// { nome: 'Luminária' }
// { nome: 'Monitor' }
// { nome: 'Mouse sem fio' }
db.produtos.find({}, { _id: 0, nome: 1 }).sort({ nome: 1 }).skip(3).limit(3);

// Resultado esperado:
// { nome: 'Camiseta', medidas: { peso: 0.2, largura: 30 } }
// { nome: 'Mouse sem fio', medidas: { peso: 0.1, largura: 6 } }
db.produtos.find({ 'medidas.largura': { $lte: 30 } }, { _id: 0, nome: 1, medidas: 1 });

// Resultado esperado:
// { nome: 'Luminária' }
db.produtos.find({ tags: { $all: ['escritorio', 'presente'] } }, { _id: 0, nome: 1 });

// Item 1 (no fim para o enunciado mostrar este resultado).
// Resultado esperado:
// { nome: 'Caneca', preco: 35 }
// { nome: 'Romance', preco: 45 }
// { nome: 'Camiseta', preco: 59.9 }
db.produtos.find({ estoque: { $gt: 0 } }, { _id: 0, nome: 1, preco: 1 }).sort({ preco: 1 }).limit(3);
