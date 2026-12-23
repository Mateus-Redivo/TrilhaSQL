// Módulo 20: embutir e referenciar.
// Recria o banco "loja" do zero. No mongosh: load('C:/caminho/banco.js')

use('loja');

db.dropDatabase();

// Referência: o cliente vive na própria coleção.
db.clientes.insertMany([
  { _id: 1, nome: 'Ana Souza', email: 'ana@email.com', enderecos: [ { rua: 'Rua das Flores, 10', cidade: 'Maringá' } ] },
  { _id: 2, nome: 'Bruno Lima', email: 'bruno@email.com', enderecos: [] }
]);

db.produtos.insertMany([
  { _id: 10, nome: 'Notebook', preco: 3999 },
  { _id: 11, nome: 'Mouse sem fio', preco: 89.9 },
  { _id: 12, nome: 'Caneca', preco: 35 }
]);

// Itens embutidos, com o preço copiado no momento da compra.
db.pedidos.insertMany([
  { _id: 100, clienteId: 1, status: 'pago',
    itens: [ { produtoId: 10, nome: 'Notebook', quantidade: 1, preco: 3999 },
             { produtoId: 11, nome: 'Mouse sem fio', quantidade: 1, preco: 89.9 } ] },
  { _id: 101, clienteId: 2, status: 'aberto',
    itens: [ { produtoId: 12, nome: 'Caneca', quantidade: 4, preco: 35 } ] }
]);
