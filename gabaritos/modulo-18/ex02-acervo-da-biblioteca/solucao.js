// Gabarito do exercício 02 do módulo 18.

use('biblioteca');

db.dropDatabase();

db.itens.insertMany([
  { tipo: 'livro', titulo: 'Vidas Secas', ano: 1938, autor: 'Graciliano Ramos', paginas: 176, disponivel: true },
  { tipo: 'livro', titulo: 'Dom Casmurro', ano: 1899, autor: 'Machado de Assis', paginas: 256, disponivel: true },
  { tipo: 'revista', titulo: 'Ciência Hoje', ano: 2025, edicao: 412, disponivel: true },
  { tipo: 'dvd', titulo: 'Central do Brasil', ano: 1998, minutos: 113, disponivel: true },
  { tipo: 'dvd', titulo: 'Cidade de Deus', ano: 2002, minutos: 130, disponivel: true }
]);

// Resultado esperado:
// { titulo: 'Vidas Secas', ano: 1938 }
// { titulo: 'Dom Casmurro', ano: 1899 }
db.itens.find({ tipo: 'livro' }, { _id: 0, titulo: 1, ano: 1 });

// Resultado esperado:
// { titulo: 'Central do Brasil' }
// { titulo: 'Cidade de Deus' }
db.itens.find({ tipo: 'dvd' }, { _id: 0, titulo: 1 });

// Resultado esperado:
// { acknowledged: true, insertedId: null, matchedCount: 1, modifiedCount: 1, upsertedCount: 0 }
db.itens.updateOne({ titulo: 'Dom Casmurro' }, { $set: { disponivel: false } });

// Resultado esperado:
// 4
db.itens.countDocuments({ disponivel: true });
