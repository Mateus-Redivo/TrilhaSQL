# Exercício 03 — Revisão (desafio)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 3 de 3 | 70 min | normalização, restrições, modelagem de documentos |

## Objetivo

Revisar o trabalho de outra pessoa antes que ele vá para produção.

## O que você recebeu

```sql
CREATE TABLE pedidos (
    id INT,
    cliente_nome VARCHAR(50),
    cliente_email VARCHAR(50),
    restaurante VARCHAR(50),
    pratos VARCHAR(500),
    total FLOAT,
    data VARCHAR(20),
    status VARCHAR(100)
);
```

```javascript
db.restaurantes.insertOne({
  nome: 'Cantina',
  pedidos: [ { cliente: { nome: 'Ana', senha: '123456' }, pratos: 'Lasanha, Nhoque', total: '78,00' } ]
});
```

## Requisitos

1. Liste pelo menos seis problemas do SQL, com o que pode dar errado em cada um.
2. Liste pelo menos quatro problemas do documento.
3. Reescreva os dois.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-23/
    ex03-revisao.md
```

## Critérios de aceitação

- [ ] Cada problema com uma consequência concreta
- [ ] O SQL reescrito tem chaves, tipos certos e `CHECK`
- [ ] Os pedidos saíram de dentro do restaurante

## Dica

Quantos pedidos um restaurante terá depois de um ano?
