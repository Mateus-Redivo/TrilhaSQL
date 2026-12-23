// Módulo 18: o catálogo da loja no MongoDB.
// Recria o banco "loja" do zero. No mongosh: load('C:/caminho/banco.js')

use('loja');

db.dropDatabase();

db.produtos.insertMany([
  { nome: 'Camiseta', categoria: 'vestuario', preco: 59.9, estoque: 30, tamanho: 'M', cor: 'azul' },
  { nome: 'Notebook', categoria: 'informatica', preco: 3999, estoque: 4, memoriaGb: 16, processador: 'Ryzen 5' },
  { nome: 'Romance', categoria: 'livros', preco: 45, estoque: 12, paginas: 320, autor: 'M. Ribeiro' },
  { nome: 'Mouse sem fio', categoria: 'informatica', preco: 89.9, estoque: 40 },
  { nome: 'Caneca', categoria: 'casa', preco: 35, estoque: 0, cor: 'branca' }
]);
