// Gabarito do exercício 03 do módulo 20.
// Cole uma instrução de cada vez: a primeira inserção inválida interrompe um load().

use('escola');

db.dropDatabase();

// Resultado esperado:
// { ok: 1 }
db.createCollection('alunos', { validator: { $jsonSchema: {
  required: ['matricula', 'nome', 'turno'],
  properties: {
    matricula: { bsonType: 'string' },
    nome: { bsonType: 'string' },
    turno: { enum: ['manha', 'tarde', 'noite'] },
    notas: { bsonType: 'array', items: { bsonType: ['int', 'double'], minimum: 0, maximum: 10 } }
  }
} } });

db.alunos.createIndex({ matricula: 1 }, { unique: true });

db.alunos.insertOne({ matricula: '2026001', nome: 'Ana', turno: 'manha', notas: [8.5, 9] });

// Falta o turno.
// Resultado esperado: erro 121
db.alunos.insertOne({ matricula: '2026002', nome: 'Bruno' });

// Turno fora da lista.
// Resultado esperado: erro 121
db.alunos.insertOne({ matricula: '2026003', nome: 'Carla', turno: 'madrugada' });

// Nota acima de 10.
// Resultado esperado: erro 121
db.alunos.insertOne({ matricula: '2026004', nome: 'Diego', turno: 'noite', notas: [11] });

// Matrícula repetida.
// Resultado esperado: erro 11000
db.alunos.insertOne({ matricula: '2026001', nome: 'Elisa', turno: 'tarde' });

// Resultado esperado:
// 1
db.alunos.countDocuments();
