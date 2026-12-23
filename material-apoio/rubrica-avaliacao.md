# Rubrica de avaliação

Critérios usados na correção dos exercícios e do projeto integrador. Use como checklist antes de entregar: se você consegue marcar tudo, provavelmente a nota vem junto.

## Exercícios dos módulos

| Critério | Peso | O que é observado |
| --- | --- | --- |
| Funciona | 30% | O script roda do começo ao fim sem erro num banco recém-criado; cada consulta devolve o resultado esperado do enunciado |
| Atende aos requisitos | 30% | Todos os itens do enunciado e os critérios de aceitação presentes |
| Dados no lugar certo | 25% | Cada informação guardada uma vez só; tipos de dado adequados; chaves e regras declaradas no banco, e não só na cabeça de quem digita |
| Legibilidade | 15% | Nomes de tabelas e colunas descritivos, sem acento e em `snake_case`; palavras-chave do SQL em maiúsculas; indentação; um comentário curto dizendo o que cada consulta responde |

## Projeto integrador

| Critério | Peso | O que é observado |
| --- | --- | --- |
| Requisitos | 35% | Os requisitos obrigatórios do enunciado, verificados um a um |
| Modelagem | 30% | Diagrama coerente com as tabelas; relacionamentos com a cardinalidade certa; tabelas normalizadas, ou a desnormalização justificada |
| Integridade | 20% | Chaves primárias e estrangeiras; restrições que impedem dados inválidos; nenhum comando do script depende de o banco "já estar" de algum jeito |
| Documentação | 15% | README do projeto com o diagrama, a lista de tabelas e as perguntas que as consultas respondem |

## O que derruba nota (em qualquer entrega)

- Script que não roda num banco recém-criado. Entregue a versão anterior que funcionava, nunca uma "quase pronta" quebrada.
- Cópia de colega ou gabarito. Solução idêntica = conversa com os envolvidos.
- `UPDATE` ou `DELETE` sem `WHERE` num script de entrega.
- Recursos claramente colados de fora do escopo dos módulos sem saber explicar. Regra simples: **você precisa saber explicar cada linha do que entregar**. Explicou, valeu.

## O que impressiona (além do pedido)

- Testar os limites: e se o valor vier vazio? E se a chave estrangeira apontar para o nada? E se a data não existir?
- Uma consulta a mais, que responde uma pergunta útil que ninguém pediu.
- Um script que um colega consegue rodar do começo ao fim sem a sua ajuda.
