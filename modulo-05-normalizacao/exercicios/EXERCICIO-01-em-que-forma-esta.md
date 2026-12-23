# Exercício 01 — Em que forma está? (fixação)

| Nível | Tempo estimado | Conceitos |
| --- | --- | --- |
| 1 de 3 | 30 min | dependência funcional, 1FN, 2FN, 3FN |

## Objetivo

Treinar o olho: olhar para uma tabela, escrever as dependências e dizer em que forma normal ela está, antes de sair separando.

## As cinco tabelas

A chave primária de cada uma está entre chaves `{ }`.

```text
A  (cliente_id {chave}, nome, telefones)
   exemplo: (7, 'Lia', '9999-0000, 3333-1111')

B  (aluno_id, curso_id {chave: o par}, nome_do_aluno, data_matricula)

C  (funcionario_id {chave}, nome, departamento_id, nome_do_departamento)

D  (pedido_id, produto_id {chave: o par}, quantidade, preco_cobrado)

E  (isbn {chave}, titulo, editora_nome, editora_cidade)
```

## Requisitos

Para cada tabela:

1. Escreva as dependências funcionais no formato `A → B`.
2. Diga a maior forma normal em que ela está: nenhuma, 1FN, 2FN ou 3FN.
3. Se não estiver em 3FN, aponte a coluna culpada e escreva as tabelas corrigidas.

## Estrutura de pastas

```text
minhas-solucoes/
  modulo-05/
    ex01-formas.md
```

## Critérios de aceitação

- [ ] As cinco tabelas classificadas, com as dependências escritas
- [ ] Cada correção mantém a coluna que liga as tabelas novas
- [ ] Você encontrou a tabela que já está certa e explicou por quê

## Dica

Faça as três perguntas em ordem e pare na primeira que falhar: há um valor só por célula? Alguma coluna depende de só um pedaço da chave? Alguma coluna depende de outra que não é chave?
