// Módulo 21: a loja com produtos e pedidos, para relatórios.
// Recria o banco "loja" do zero. No mongosh: load('C:/caminho/banco.js')

use('loja');

db.dropDatabase();

db.produtos.insertMany([
  { nome: 'Camiseta', categoria: 'vestuario', preco: 59.9, estoque: 30, tags: ['algodao', 'basico'], medidas: { peso: 0.2, largura: 30 } },
  { nome: 'Notebook', categoria: 'informatica', preco: 3999, estoque: 4, tags: ['escritorio', 'destaque'], medidas: { peso: 1.8, largura: 36 } },
  { nome: 'Romance', categoria: 'livros', preco: 45, estoque: 12, tags: ['ficcao'] },
  { nome: 'Mouse sem fio', categoria: 'informatica', preco: 89.9, estoque: 40, tags: ['escritorio', 'basico'], medidas: { peso: 0.1, largura: 6 } },
  { nome: 'Monitor', categoria: 'informatica', preco: 899, estoque: 0, tags: ['escritorio'], medidas: { peso: 3.5, largura: 54 } },
  { nome: 'Caneca', categoria: 'casa', preco: 35, estoque: 18, tags: ['presente', 'basico'] },
  { nome: 'Luminária', categoria: 'casa', preco: 129, estoque: 7, tags: ['escritorio', 'presente'] },
  { nome: 'Atlas', categoria: 'livros', preco: 110, estoque: 2 }
]);

db.pedidos.insertMany([
  { numero: 1, cliente: { nome: 'Ana Souza', cidade: 'Maringá' }, data: ISODate('2026-07-03'), status: 'pago',
    itens: [ { produto: 'Notebook', quantidade: 1, preco: 3999 }, { produto: 'Mouse sem fio', quantidade: 1, preco: 89.9 } ] },
  { numero: 2, cliente: { nome: 'Bruno Lima', cidade: 'Londrina' }, data: ISODate('2026-07-10'), status: 'aberto',
    itens: [ { produto: 'Caneca', quantidade: 4, preco: 35 } ] },
  { numero: 3, cliente: { nome: 'Carla Mendes', cidade: 'Maringá' }, data: ISODate('2026-08-01'), status: 'pago',
    itens: [ { produto: 'Romance', quantidade: 2, preco: 45 }, { produto: 'Luminária', quantidade: 1, preco: 129 } ] },
  { numero: 4, cliente: { nome: 'Ana Souza', cidade: 'Maringá' }, data: ISODate('2026-08-15'), status: 'cancelado',
    itens: [ { produto: 'Monitor', quantidade: 1, preco: 899 } ] }
]);
