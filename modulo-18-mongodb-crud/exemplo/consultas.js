// Módulo 18: inserir, buscar, alterar e apagar documentos.
// Rode o banco.js antes. Depois, cole uma instrução de cada vez no mongosh.

use('loja');

// 1. Quantos documentos há na coleção.
// Resultado esperado:
// 5
db.produtos.countDocuments();

// 2. Um documento. O _id foi criado pelo banco.
// Resultado esperado:
// { _id: ObjectId('...'), nome: 'Notebook', categoria: 'informatica', preco: 3999, estoque: 4, memoriaGb: 16, processador: 'Ryzen 5' }
db.produtos.findOne({ nome: 'Notebook' });

// 3. find com filtro: o objeto diz o que o documento precisa ter.
// Resultado esperado:
// { nome: 'Notebook', preco: 3999 }
// { nome: 'Mouse sem fio', preco: 89.9 }
db.produtos.find({ categoria: 'informatica' }, { _id: 0, nome: 1, preco: 1 });

// 4. Duas condições no mesmo objeto valem como AND.
// Resultado esperado:
// { nome: 'Mouse sem fio' }
db.produtos.find({ categoria: 'informatica', estoque: 40 }, { _id: 0, nome: 1 });

// 5. Inserir um documento, com campos que nenhum outro tem.
// Resultado esperado:
// { acknowledged: true, insertedId: ObjectId('...') }
db.produtos.insertOne({ nome: 'Fone', categoria: 'informatica', preco: 149.9, estoque: 8, semFio: true });

// 6. updateOne com $set: muda ou cria campos.
// Resultado esperado:
// { acknowledged: true, insertedId: null, matchedCount: 1, modifiedCount: 1, upsertedCount: 0 }
db.produtos.updateOne({ nome: 'Fone' }, { $set: { preco: 139.9, cor: 'preto' } });

// 7. $inc soma (ou subtrai) um valor.
// Resultado esperado:
// { acknowledged: true, insertedId: null, matchedCount: 1, modifiedCount: 1, upsertedCount: 0 }
db.produtos.updateOne({ nome: 'Camiseta' }, { $inc: { estoque: -2 } });

// Resultado esperado:
// { nome: 'Camiseta', estoque: 28 }
db.produtos.find({ nome: 'Camiseta' }, { _id: 0, nome: 1, estoque: 1 });

// 8. updateMany altera todos os que passam no filtro.
// Resultado esperado:
// { acknowledged: true, insertedId: null, matchedCount: 3, modifiedCount: 3, upsertedCount: 0 }
db.produtos.updateMany({ categoria: 'informatica' }, { $set: { garantiaMeses: 12 } });

// 9. $unset remove um campo.
// Resultado esperado:
// { acknowledged: true, insertedId: null, matchedCount: 1, modifiedCount: 1, upsertedCount: 0 }
db.produtos.updateOne({ nome: 'Fone' }, { $unset: { cor: '' } });

// 10. Um erro de digitação no nome do campo não é erro: cria um campo novo.
// Resultado esperado:
// { acknowledged: true, insertedId: null, matchedCount: 1, modifiedCount: 1, upsertedCount: 0 }
db.produtos.updateOne({ nome: 'Caneca' }, { $set: { estoqeu: 10 } });

// Resultado esperado:
// { nome: 'Caneca', categoria: 'casa', preco: 35, estoque: 0, cor: 'branca', estoqeu: 10 }
db.produtos.findOne({ nome: 'Caneca' }, { _id: 0 });

// 11. Apagar um e apagar vários.
// Resultado esperado:
// { acknowledged: true, deletedCount: 1 }
db.produtos.deleteOne({ nome: 'Caneca' });

// Resultado esperado:
// { acknowledged: true, deletedCount: 1 }
db.produtos.deleteMany({ preco: { $lt: 50 } });

// Resultado esperado:
// 4
db.produtos.countDocuments();

// 12. O _id não se repete: é a chave primária do documento.
db.produtos.insertOne({ _id: 1, nome: 'Teste' });

// Resultado esperado: erro 11000
db.produtos.insertOne({ _id: 1, nome: 'Outro' });
