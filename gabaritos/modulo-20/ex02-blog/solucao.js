// Gabarito do exercício 02 do módulo 20.
// Comentários e tags embutidos: são poucos e aparecem junto do artigo.
// Autor referenciado: é compartilhado por vários artigos e pode mudar.

use('blog');

db.dropDatabase();

db.autores.insertMany([
  { _id: 1, nome: 'Marina' },
  { _id: 2, nome: 'Rafael' }
]);

db.artigos.insertMany([
  { _id: 1, titulo: 'Começando em SQL', texto: '...', autorId: 1, tags: ['sql', 'iniciante'],
    comentarios: [ { nome: 'Léo', texto: 'Ótimo' } ] },
  { _id: 2, titulo: 'Documentos na prática', texto: '...', autorId: 2, tags: ['mongodb'],
    comentarios: [] },
  { _id: 3, titulo: 'Índices sem mistério', texto: '...', autorId: 1, tags: ['sql', 'desempenho'],
    comentarios: [ { nome: 'Bia', texto: 'Ajudou muito' } ] }
]);

// Resultado esperado:
// { titulo: 'Começando em SQL', autor: [ { nome: 'Marina' } ] }
// { titulo: 'Documentos na prática', autor: [ { nome: 'Rafael' } ] }
// { titulo: 'Índices sem mistério', autor: [ { nome: 'Marina' } ] }
db.artigos.aggregate([
  { $lookup: { from: 'autores', localField: 'autorId', foreignField: '_id', as: 'autor' } },
  { $project: { _id: 0, titulo: 1, 'autor.nome': 1 } }
]);

db.artigos.updateOne({ _id: 2 }, { $push: { comentarios: { nome: 'Téo', texto: 'Quero a parte 2' } } });

// Resultado esperado:
// { titulo: 'Começando em SQL' }
// { titulo: 'Índices sem mistério' }
db.artigos.find({ tags: 'sql' }, { _id: 0, titulo: 1 });
