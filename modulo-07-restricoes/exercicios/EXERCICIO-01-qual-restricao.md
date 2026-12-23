# Exercício 01 — Qual restrição? (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 25 min | `NOT NULL`, `UNIQUE`, `DEFAULT`, `CHECK`, `PRIMARY KEY`, `FOREIGN KEY` |

## Objetivo

Traduzir frases de negócio em restrições, antes de escrever SQL.

## As regras de uma biblioteca

1. Todo livro tem título.
2. Não existem dois leitores com o mesmo CPF.
3. O número de páginas é maior que zero.
4. Quando não se informa, o livro está disponível.
5. Todo empréstimo é de um leitor cadastrado.
6. A devolução não pode ser antes da retirada.
7. O mesmo livro não pode ser reservado duas vezes pelo mesmo leitor.
8. A situação do leitor é "ativo" ou "suspenso".
9. Cada leitor tem no máximo um cartão, e cada cartão é de um leitor.
10. Um leitor pode ter no máximo três livros emprestados ao mesmo tempo.

## Requisitos

Para cada regra, escreva a restrição em SQL (só a linha), ou explique por que nenhuma das restrições estudadas dá conta dela.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-07/
    ex01-restricoes.md
```

## Critérios de aceitação

- [ ] As dez regras respondidas
- [ ] Você identificou a regra que não vira restrição e explicou o motivo
- [ ] Toda restrição tem um nome no padrão da trilha, quando ele se aplica

## Dica

Um `CHECK` enxerga uma linha só, da própria tabela. Regra que precisa **contar** outras linhas está fora do alcance dele.
