// Gabarito do exercício 01 do módulo 19.
// Rode antes o banco.js do exemplo do módulo.

use('loja');

// Resultado esperado:
// { nome: 'Notebook' }
// { nome: 'Monitor' }
// { nome: 'Atlas' }
db.produtos.find({ estoque: { $lt: 5 } }, { _id: 0, nome: 1 });

// Resultado esperado:
// { nome: 'Camiseta' }
// { nome: 'Romance' }
// { nome: 'Caneca' }
// { nome: 'Luminária' }
// { nome: 'Atlas' }
db.produtos.find({ categoria: { $ne: 'informatica' } }, { _id: 0, nome: 1 });

// Resultado esperado:
// { nome: 'Notebook' }
// { nome: 'Monitor' }
// { nome: 'Caneca' }
// { nome: 'Luminária' }
db.produtos.find({ $or: [ { categoria: 'casa' }, { preco: { $gt: 500 } } ] }, { _id: 0, nome: 1 });

// Resultado esperado:
// { nome: 'Camiseta' }
// { nome: 'Notebook' }
// { nome: 'Romance' }
// { nome: 'Mouse sem fio' }
// { nome: 'Monitor' }
// { nome: 'Caneca' }
// { nome: 'Luminária' }
db.produtos.find({ tags: { $exists: true } }, { _id: 0, nome: 1 });

// Resultado esperado:
// { nome: 'Camiseta' }
// { nome: 'Caneca' }
// { nome: 'Luminária' }
db.produtos.find({ nome: /a$/ }, { _id: 0, nome: 1 });
