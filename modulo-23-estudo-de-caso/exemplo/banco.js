// Módulo 23: o mesmo sistema de entregas em documentos.
// Recria o banco "entregas". No mongosh: load('C:/caminho/banco.js')

use('entregas');

db.dropDatabase();

// O cardápio é lido junto do restaurante e é pequeno: embutido.
db.restaurantes.insertMany([
  { _id: 1, nome: 'Cantina Bela', cidade: 'Maringá', pratos: [
    { nome: 'Lasanha', preco: 42 }, { nome: 'Nhoque', preco: 36 }, { nome: 'Tiramisu', preco: 18 } ] },
  { _id: 2, nome: 'Sushi Norte', cidade: 'Maringá', pratos: [
    { nome: 'Combinado 20', preco: 79.9 }, { nome: 'Temaki', preco: 28 } ] },
  { _id: 3, nome: 'Burger do Zé', cidade: 'Londrina', pratos: [
    { nome: 'X-Salada', preco: 25 }, { nome: 'Batata', preco: 14 } ] }
]);

db.clientes.insertMany([
  { _id: 1, nome: 'Ana Souza', email: 'ana@email.com' },
  { _id: 2, nome: 'Bruno Lima', email: 'bruno@email.com' },
  { _id: 3, nome: 'Carla Mendes', email: 'carla@email.com' }
]);

db.clientes.createIndex({ email: 1 }, { unique: true });

// O pedido guarda os itens, o endereço e a avaliação: o que nasce e vive com ele.
db.pedidos.insertMany([
  { _id: 1, clienteId: 1, restaurante: { id: 1, nome: 'Cantina Bela' }, dataHora: ISODate('2026-09-01T19:30:00Z'),
    endereco: 'Rua das Flores, 10', status: 'ENTREGUE',
    itens: [ { prato: 'Lasanha', quantidade: 2, preco: 42 }, { prato: 'Tiramisu', quantidade: 1, preco: 18 } ],
    avaliacao: { nota: 5, comentario: 'Chegou quente' } },
  { _id: 2, clienteId: 2, restaurante: { id: 2, nome: 'Sushi Norte' }, dataHora: ISODate('2026-09-02T20:10:00Z'),
    endereco: 'Av. Brasil, 500', status: 'ENTREGUE',
    itens: [ { prato: 'Combinado 20', quantidade: 1, preco: 79.9 } ],
    avaliacao: { nota: 3, comentario: 'Demorou' } },
  { _id: 3, clienteId: 1, restaurante: { id: 2, nome: 'Sushi Norte' }, dataHora: ISODate('2026-09-05T12:15:00Z'),
    endereco: 'Rua das Flores, 10', status: 'ENTREGUE',
    itens: [ { prato: 'Temaki', quantidade: 3, preco: 28 } ],
    avaliacao: { nota: 4 } },
  { _id: 4, clienteId: 3, restaurante: { id: 1, nome: 'Cantina Bela' }, dataHora: ISODate('2026-09-06T21:00:00Z'),
    endereco: 'Rua Ipê, 77', status: 'CANCELADO',
    itens: [ { prato: 'Nhoque', quantidade: 1, preco: 36 } ] },
  { _id: 5, clienteId: 2, restaurante: { id: 1, nome: 'Cantina Bela' }, dataHora: ISODate('2026-09-07T19:45:00Z'),
    endereco: 'Av. Brasil, 500', status: 'A CAMINHO',
    itens: [ { prato: 'Lasanha', quantidade: 1, preco: 42 }, { prato: 'Nhoque', quantidade: 1, preco: 36 } ] }
]);
