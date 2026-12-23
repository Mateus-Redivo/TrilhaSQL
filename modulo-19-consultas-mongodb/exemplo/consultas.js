// Módulo 19: operadores, ordenação, listas, subdocumentos e índices.
// Rode o banco.js antes. Depois, uma instrução de cada vez.

use('loja');

// 1. Comparações: $gt, $gte, $lt, $lte, $ne.
// Resultado esperado:
// { nome: 'Monitor', preco: 899 }
// { nome: 'Luminária', preco: 129 }
// { nome: 'Atlas', preco: 110 }
db.produtos.find({ preco: { $gte: 100, $lt: 1000 } }, { _id: 0, nome: 1, preco: 1 });

// 2. $in: um valor entre vários.
// Resultado esperado:
// { nome: 'Romance' }
// { nome: 'Caneca' }
// { nome: 'Luminária' }
// { nome: 'Atlas' }
db.produtos.find({ categoria: { $in: ['casa', 'livros'] } }, { _id: 0, nome: 1 });

// 3. $or: qualquer uma das condições.
// Resultado esperado:
// { nome: 'Monitor' }
// { nome: 'Caneca' }
db.produtos.find({ $or: [ { estoque: 0 }, { preco: { $lt: 40 } } ] }, { _id: 0, nome: 1 });

// 4. $exists: quem tem, ou não tem, o campo.
// Resultado esperado:
// { nome: 'Romance' }
// { nome: 'Caneca' }
// { nome: 'Luminária' }
// { nome: 'Atlas' }
db.produtos.find({ medidas: { $exists: false } }, { _id: 0, nome: 1 });

// 5. Ordenar, pular e limitar: os dois mais caros, e os dois seguintes.
// Resultado esperado:
// { nome: 'Notebook', preco: 3999 }
// { nome: 'Monitor', preco: 899 }
db.produtos.find({}, { _id: 0, nome: 1, preco: 1 }).sort({ preco: -1 }).limit(2);

// Resultado esperado:
// { nome: 'Luminária', preco: 129 }
// { nome: 'Atlas', preco: 110 }
db.produtos.find({}, { _id: 0, nome: 1, preco: 1 }).sort({ preco: -1 }).skip(2).limit(2);

// 6. Expressão regular: o LIKE do MongoDB. O i ignora maiúsculas.
// Resultado esperado:
// { nome: 'Mouse sem fio' }
// { nome: 'Monitor' }
db.produtos.find({ nome: /^m/i }, { _id: 0, nome: 1 });

// 7. Subdocumento: o caminho vai entre aspas, com ponto.
// Resultado esperado:
// { nome: 'Notebook', medidas: { peso: 1.8 } }
// { nome: 'Monitor', medidas: { peso: 3.5 } }
db.produtos.find({ 'medidas.peso': { $gt: 1 } }, { _id: 0, nome: 1, 'medidas.peso': 1 });

// 8. Lista: a igualdade procura um elemento.
// Resultado esperado:
// { nome: 'Caneca' }
// { nome: 'Luminária' }
db.produtos.find({ tags: 'presente' }, { _id: 0, nome: 1 });

// 9. $all: todos os valores. $size: tamanho exato da lista.
// Resultado esperado:
// { nome: 'Mouse sem fio' }
db.produtos.find({ tags: { $all: ['escritorio', 'basico'] } }, { _id: 0, nome: 1 });

// Resultado esperado:
// { nome: 'Romance' }
// { nome: 'Monitor' }
db.produtos.find({ tags: { $size: 1 } }, { _id: 0, nome: 1 });

// 10. Alterar listas: $push acrescenta, $addToSet só se não existir, $pull tira.
db.produtos.updateOne({ nome: 'Atlas' }, { $push: { tags: 'referencia' } });
db.produtos.updateOne({ nome: 'Atlas' }, { $addToSet: { tags: 'referencia' } });
db.produtos.updateOne({ nome: 'Caneca' }, { $pull: { tags: 'basico' } });

// Resultado esperado:
// { nome: 'Caneca', tags: [ 'presente' ] }
// { nome: 'Atlas', tags: [ 'referencia' ] }
db.produtos.find({ nome: { $in: ['Atlas', 'Caneca'] } }, { _id: 0, nome: 1, tags: 1 });

// 11. $elemMatch: as condições valem no MESMO elemento da lista.
//     Sem ele, um item pode satisfazer uma condição e outro item a outra.
// Resultado esperado:
// { numero: 1 }
db.pedidos.find({ 'itens.produto': 'Notebook', 'itens.preco': { $lt: 100 } }, { _id: 0, numero: 1 });

// Resultado esperado: vazio
db.pedidos.find({ itens: { $elemMatch: { produto: 'Notebook', preco: { $lt: 100 } } } }, { _id: 0, numero: 1 });

// 12. distinct: os valores diferentes de um campo.
// Resultado esperado:
// 'Ana Souza'
// 'Bruno Lima'
// 'Carla Mendes'
db.pedidos.distinct('cliente.nome');

// 13. Índice e explain: COLLSCAN lê tudo, IXSCAN usa o índice.
// Resultado esperado:
// 'COLLSCAN'
db.produtos.find({ categoria: 'casa' }).explain().queryPlanner.winningPlan.stage;

db.produtos.createIndex({ categoria: 1 });

// Resultado esperado:
// 'IXSCAN'
db.produtos.find({ categoria: 'casa' }).explain().queryPlanner.winningPlan.inputStage.stage;
