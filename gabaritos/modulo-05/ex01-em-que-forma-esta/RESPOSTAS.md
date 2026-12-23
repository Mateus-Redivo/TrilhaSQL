# Respostas — Exercício 01 do módulo 05

| Tabela | Dependências | Maior forma | Culpada |
| --- | --- | --- | --- |
| A | `cliente_id → nome` | Nenhuma | `telefones` guarda uma lista: quebra a 1FN |
| B | `aluno_id → nome_do_aluno`; `(aluno_id, curso_id) → data_matricula` | 1FN | `nome_do_aluno` depende de parte da chave |
| C | `funcionario_id → nome, departamento_id`; `departamento_id → nome_do_departamento` | 2FN | `nome_do_departamento`: dependência transitiva |
| D | `(pedido_id, produto_id) → quantidade, preco_cobrado` | 3FN | Nenhuma |
| E | `isbn → titulo, editora_nome`; `editora_nome → editora_cidade` | 2FN | `editora_cidade` depende da editora, e não do livro |

As correções:

```text
A: cliente   (cliente_id, nome)
   telefone  (cliente_id → cliente, telefone)

B: aluno     (aluno_id, nome_do_aluno)
   matricula (aluno_id → aluno, curso_id, data_matricula)

C: departamento (departamento_id, nome_do_departamento)
   funcionario  (funcionario_id, nome, departamento_id → departamento)

E: editora (editora_nome, editora_cidade)
   livro   (isbn, titulo, editora_nome → editora)
```

A tabela D está em 3FN: a quantidade e o preço cobrado só fazem sentido para o par pedido e produto. O `preco_cobrado` não depende do `produto_id` sozinho, porque o mesmo produto pode ter sido vendido por preços diferentes.

Na E, a resposta vale se o nome da editora não se repete entre editoras diferentes. Na prática, a editora ganharia um `id`.
