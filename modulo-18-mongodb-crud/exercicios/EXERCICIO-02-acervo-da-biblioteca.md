# Exercício 02 — Acervo da biblioteca (aplicação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 2 de 3 | 45 min | `insertMany`, documentos diferentes, filtros, projeção |

## Objetivo

Guardar num mesmo lugar itens que têm informações diferentes.

## Requisitos

No banco `biblioteca`, coleção `itens`, cadastre com um único `insertMany`:

| tipo | titulo | ano | outros campos |
| --- | --- | --- | --- |
| livro | Vidas Secas | 1938 | autor Graciliano Ramos, 176 páginas |
| livro | Dom Casmurro | 1899 | autor Machado de Assis, 256 páginas |
| revista | Ciência Hoje | 2025 | edição 412 |
| dvd | Central do Brasil | 1998 | 113 minutos |
| dvd | Cidade de Deus | 2002 | 130 minutos |

Todos começam com `disponivel: true`. Depois:

1. Liste título e ano dos livros.
2. Liste o título dos itens do tipo dvd.
3. Empreste "Dom Casmurro": `disponivel` passa a `false`.
4. Conte quantos itens estão disponíveis.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-18/
    ex02-acervo.js
```

## Resultado esperado

A contagem do item 4 devolve `4`.

## Critérios de aceitação

- [ ] O script começa com `use('biblioteca');` e `db.dropDatabase();`
- [ ] Nenhum documento tem campo que não se aplica a ele
- [ ] Os anos são números, e não texto

## Dica

Não crie `paginas: null` num DVD. No MongoDB, o que não se aplica simplesmente não existe.
