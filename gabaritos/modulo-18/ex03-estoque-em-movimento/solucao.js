// Gabarito do exercício 03 do módulo 18.
// Rode antes o banco.js do exemplo do módulo.

use('loja');

db.produtos.find({ nome: 'Notebook' });
db.produtos.updateOne({ nome: 'Notebook' }, { $inc: { estoque: -1 } });
db.produtos.find({ nome: 'Camiseta' });
db.produtos.updateOne({ nome: 'Camiseta' }, { $inc: { estoque: -3 } });

db.produtos.find({ categoria: 'informatica' });
db.produtos.updateMany({ categoria: 'informatica' }, { $set: { garantiaMeses: 12 } });

db.produtos.find({ estoque: 0 });
db.produtos.updateMany({ estoque: 0 }, { $set: { disponivel: false } });

db.produtos.find({ nome: 'Romance' });
db.produtos.updateOne({ nome: 'Romance' }, { $rename: { autor: 'escritor' } });

db.produtos.find({ preco: { $lt: 40 } });
db.produtos.deleteMany({ preco: { $lt: 40 } });

// Resultado esperado:
// { nome: 'Camiseta', estoque: 27 }
// { nome: 'Mouse sem fio', estoque: 40, garantiaMeses: 12 }
// { nome: 'Notebook', estoque: 3, garantiaMeses: 12 }
// { nome: 'Romance', estoque: 12 }
db.produtos.find({}, { _id: 0, nome: 1, estoque: 1, garantiaMeses: 1 }).sort({ nome: 1 });
