// A pousada das revisões de NoSQL. No mongosh: load('C:/caminho/pousada.js')

use('pousada');

db.dropDatabase();

db.reservas.insertMany([
  { _id: 1, hospede: 'Marina Alves', quarto: 201, entrada: ISODate('2026-07-02'), noites: 3, diaria: 220, status: 'encerrada',
    consumo: [ { item: 'Água', quantidade: 2, preco: 5 }, { item: 'Chocolate', quantidade: 1, preco: 9 } ] },
  { _id: 2, hospede: 'Otávio Reis', quarto: 101, entrada: ISODate('2026-07-10'), noites: 1, diaria: 150, status: 'encerrada',
    consumo: [] },
  { _id: 3, hospede: 'Marina Alves', quarto: 301, entrada: ISODate('2026-08-01'), noites: 7, diaria: 340, status: 'encerrada',
    consumo: [ { item: 'Água', quantidade: 6, preco: 5 } ] },
  { _id: 4, hospede: 'Paula Nunes', quarto: 202, entrada: ISODate('2026-08-15'), noites: 2, diaria: 220, status: 'cancelada',
    consumo: [] },
  { _id: 5, hospede: 'Paula Nunes', quarto: 201, entrada: ISODate('2026-09-20'), noites: 4, diaria: 220, status: 'confirmada',
    consumo: [ { item: 'Chocolate', quantidade: 3, preco: 9 } ] }
]);
