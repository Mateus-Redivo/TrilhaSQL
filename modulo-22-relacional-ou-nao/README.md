# Módulo 22 — Relacional ou não?

Você conhece os dois. A pergunta de um projeto de verdade não é "qual é melhor", e sim "qual atende a **estes** dados, **estas** consultas e **esta** equipe". Este módulo dá critérios para decidir e mostra que a resposta pode ser "os dois" ou "um só, com um recurso do outro".

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Aplicar critérios para escolher entre relacional e documentos
- [ ] Usar uma coluna `JSON` num banco relacional quando parte dos dados varia
- [ ] Explicar o que muda nas transações do MongoDB
- [ ] Registrar uma decisão técnica com as alternativas e as perdas

## Pré-requisitos

[Módulo 21](../modulo-21-agregacao-mongodb/) concluído.

## Conceito

### As perguntas

| Pergunta | Puxa para o relacional | Puxa para documentos |
| --- | --- | --- |
| A estrutura varia de registro para registro? | Não | Muito |
| Os dados se relacionam entre si? | Muitos N:N e junções | Formam blocos que se leem juntos |
| Uma operação muda várias coisas que precisam concordar? | Sim, o tempo todo | Quase sempre cabe num documento |
| As consultas são conhecidas? | Relatórios novos a cada semana | Poucas e bem definidas |
| Volume de escrita | Cabe num servidor | Precisa dividir entre vários |
| A equipe conhece? | Pesa muito | Pesa muito |

Na dúvida, comece pelo relacional: a maioria dos sistemas de cadastro, venda e controle é relacional por natureza, e mudar de um modelo sem regras para um com regras é o caminho difícil.

### Transações no MongoDB

Um documento é sempre atômico. Para vários documentos, o MongoDB tem transações, mas elas exigem um **conjunto de réplicas** (mais de uma cópia do servidor, ou uma instalação local configurada como tal). Numa instalação simples, como a da trilha, elas não funcionam. Se o seu sistema precisa de transações em toda operação, isso é um argumento.

### Os dois juntos

Usar um banco para cada necessidade (persistência poliglota) é comum: relacional para os pedidos, chave e valor para a sessão. Cada banco a mais é mais uma coisa para instalar, proteger, copiar e manter de acordo com os outros.

### O meio-termo

O MySQL guarda `JSON` com validação de sintaxe, funções de consulta e índice por coluna calculada. Colunas para o que todo registro tem, `JSON` para o que varia:

```sql
ALTER TABLE produto
    ADD COLUMN memoria_gb INT AS (atributos->>'$.memoria_gb'),
    ADD INDEX idx_produto_memoria (memoria_gb);
```

**Regra de ouro: escolha pela consulta e pela garantia que você precisa, e escreva o que está abrindo mão.**

## Exemplo guiado

- [banco.sql](exemplo/banco.sql): produtos com colunas e `JSON`.
- [consultas.sql](exemplo/consultas.sql): junção com `JSON`, busca em lista, coluna calculada com índice e o que o banco ainda recusa.

No Workbench, este roteiro precisa do *safe update mode* desligado (há `UPDATE` filtrando pelo nome, que não é chave). O [guia do aluno](../GUIA-DO-ALUNO.md) mostra como.

Roteiro de leitura:

1. Rode o `banco.sql`.
2. Rode 1 a 3.
3. No 4, confira o índice com `EXPLAIN`.
4. No 5, explique cada um dos dois erros.

Experimente: tente gravar `{"cor": "azul"` (sem fechar a chave) numa linha.

## Exercícios

1. [EXERCICIO-01-cenarios.md](exercicios/EXERCICIO-01-cenarios.md) (fixação): escolher em seis cenários.
2. [EXERCICIO-02-hibrido-no-mysql.md](exercicios/EXERCICIO-02-hibrido-no-mysql.md) (aplicação): acrescentar dados variáveis sem perder as regras.
3. [EXERCICIO-03-registro-de-decisao.md](exercicios/EXERCICIO-03-registro-de-decisao.md) (desafio): decidir e documentar o banco de um sistema.

## Auto-avaliação

- [ ] Sei citar três critérios de escolha
- [ ] Sei quando um `JSON` no relacional basta
- [ ] Sei o que o MongoDB exige para transações
- [ ] Sei o custo de operar dois bancos

Este módulo fecha o bloco de NoSQL. Antes de seguir, vale fazer a [revisão de NoSQL](../revisoes/README.md), que mistura tudo o que o bloco ensinou.

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| Escolher pelo que está na moda | Decisão sem critério aparece depois, como retrabalho |
| `JSON` para tudo | Perdem-se tipos e chaves estrangeiras onde eles eram necessários |
| `This MongoDB deployment does not support retryable writes` | Transação num MongoDB de um servidor só |
| `Error Code: 3140. Invalid JSON text` | Documento malformado |

---

Anterior: [Módulo 21](../modulo-21-agregacao-mongodb/) | Próximo: [Módulo 23 — Estudo de caso](../modulo-23-estudo-de-caso/)
