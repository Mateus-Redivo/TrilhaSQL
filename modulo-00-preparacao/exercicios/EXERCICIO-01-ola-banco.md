# Exercício 01 — Olá, banco (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | script, rodar um arquivo inteiro, rodar uma consulta, ler o resultado |

## Objetivo

Criar o seu primeiro banco a partir do script do exemplo, acrescentar dados e escrever duas consultas novas imitando as que já existem. O objetivo é pegar o jeito do ciclo "rodar o script, rodar a consulta, comparar o resultado".

## Requisitos

### Parte 1: o seu banco

1. Crie o arquivo `minhas-solucoes/modulo-00/ex01.sql`, copiando o conteúdo do [banco.sql](../exemplo/banco.sql) do exemplo.
2. Troque o nome do banco de `loja` para `minha_loja` nas três linhas em que ele aparece (`DROP`, `CREATE` e `USE`). Assim o banco do exemplo continua intacto.
3. Acrescente dois produtos ao final da lista do `INSERT`, com estes dados exatos:

| nome | preco | estoque |
| --- | --- | --- |
| Webcam Full HD | 279.00 | 0 |
| Mousepad grande | 59.90 | 60 |

Cuidado com a pontuação: cada produto fica entre parênteses, os produtos são separados por vírgula, e só o último termina com ponto e vírgula.

4. Rode o arquivo inteiro e confira no painel Schemas que o banco `minha_loja` apareceu.

### Parte 2: as consultas

No mesmo arquivo, depois do `INSERT`, escreva quatro consultas, uma por bloco:

1. A consulta 4 do exemplo (quantos produtos existem), sem mudar nada.
2. A consulta 3 do exemplo (produtos com preço abaixo de 100), sem mudar nada.
3. Uma consulta nova, copiando a 3 e trocando o que for preciso: nome e preço dos produtos com preço **acima de 300**.
4. Uma consulta nova, copiando a 3 e trocando o que for preciso: só o **nome** dos produtos com estoque **igual a zero**. Em SQL, "igual" se escreve com um sinal só: `=`.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-00/
    ex01.sql
```

## Resultado esperado

Rodando as quatro consultas, uma de cada vez, depois do script:

```text
+----------+
| COUNT(*) |
+----------+
|        8 |
+----------+

+-----------------+-------+
| nome            | preco |
+-----------------+-------+
| Mouse sem fio   | 89.90 |
| Pendrive 64 GB  | 49.90 |
| Mousepad grande | 59.90 |
+-----------------+-------+

+----------------------+--------+
| nome                 | preco  |
+----------------------+--------+
| Monitor 24 polegadas | 899.00 |
| SSD 1 TB             | 459.90 |
| Headset gamer        | 329.00 |
+----------------------+--------+

+----------------+
| nome           |
+----------------+
| Pendrive 64 GB |
| Webcam Full HD |
+----------------+
```

## Critérios de aceitação

- [ ] O arquivo roda inteiro sem nenhum erro no painel Output
- [ ] O banco `minha_loja` aparece no painel Schemas, e o banco `loja` do exemplo continua lá
- [ ] Rodar o arquivo uma segunda vez também funciona sem erro
- [ ] As quatro consultas devolvem exatamente o resultado esperado

## Dica

Se o `INSERT` der erro de sintaxe (`Error Code: 1064`), o problema quase sempre é uma vírgula: faltando entre dois produtos, ou sobrando depois do último. Leia o trecho que a mensagem mostra depois de `near`: o erro está no começo dele ou logo antes.

## Desafio extra (opcional)

Escreva uma quinta consulta com o nome e o estoque dos produtos com estoque **menor que 10**. Quantas linhas você espera antes de rodar? Confira.
