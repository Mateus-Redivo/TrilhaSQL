# Gabaritos

Resoluções comentadas dos exercícios dos módulos.

## Antes de abrir, um combinado

O gabarito existe para você **comparar** com a sua solução, não para substituí-la. A ordem certa é:

1. Tentar de verdade (travar faz parte, é onde o aprendizado acontece).
2. Terminar (ou esgotar suas ideias de verdade).
3. Só então comparar com o gabarito e anotar o que faria diferente.

Quem inverte essa ordem chega ao projeto integrador sem saber começar um banco em branco, e o projeto integrador não tem gabarito.

## Importante: raramente existe UMA resposta certa

Em SQL, a mesma pergunta costuma ter várias consultas corretas. A sua pode ser diferente da do gabarito e ainda assim estar certa. O que importa é devolver o "Resultado esperado" do enunciado e atender aos critérios de aceitação. Na dúvida, traga as duas versões para discutir em aula.

## Como as pastas são nomeadas

```text
gabaritos/modulo-NN/exNN-tema/
```

Gabaritos de código são scripts `.sql` (ou `.js`, no MongoDB) com o resultado esperado de cada consulta num comentário logo acima dela. Exercícios de leitura, análise e modelagem têm gabarito em `RESPOSTAS.md`.

## Índice

| Módulo | Gabaritos |
| --- | --- |
| [Introdução — A trilha em linguagem simples](../modulo-00-introducao/) | [ex01-a-biblioteca](introducao/ex01-a-biblioteca/) (RESPOSTAS.md) · [ex02-traduzindo-pedidos](introducao/ex02-traduzindo-pedidos/) (RESPOSTAS.md) · [ex03-sua-propria-analogia](introducao/ex03-sua-propria-analogia/) (RESPOSTAS.md) |
| [00 — Preparação do ambiente](../modulo-00-preparacao/) | [ex01-ola-banco](modulo-00/ex01-ola-banco/) (solucao.sql) · [ex02-decifrando-mensagens](modulo-00/ex02-decifrando-mensagens/) (RESPOSTAS.md) · [ex03-lendo-resultados](modulo-00/ex03-lendo-resultados/) (RESPOSTAS.md) |
| [01 — Por que um banco de dados](../modulo-01-por-que-banco-de-dados/) | [ex01-onde-esta-o-problema](modulo-01/ex01-onde-esta-o-problema/) (RESPOSTAS.md) · [ex02-a-biblioteca-no-banco](modulo-01/ex02-a-biblioteca-no-banco/) (RESPOSTAS.md, conferencia.sql) · [ex03-planilha-ou-banco](modulo-01/ex03-planilha-ou-banco/) (RESPOSTAS.md) |
| [02 — O modelo relacional](../modulo-02-modelo-relacional/) | [ex01-anatomia-de-uma-tabela](modulo-02/ex01-anatomia-de-uma-tabela/) (RESPOSTAS.md) · [ex02-escolhendo-a-chave](modulo-02/ex02-escolhendo-a-chave/) (RESPOSTAS.md) · [ex03-prevendo-o-banco](modulo-02/ex03-prevendo-o-banco/) (solucao.sql) |
| [03 — Modelo conceitual](../modulo-03-modelo-conceitual/) | [ex01-lendo-um-der](modulo-03/ex01-lendo-um-der/) (RESPOSTAS.md) · [ex02-do-texto-ao-der](modulo-03/ex02-do-texto-ao-der/) (RESPOSTAS.md) · [ex03-banco-conceitual](modulo-03/ex03-banco-conceitual/) (RESPOSTAS.md) |
| [04 — Modelo lógico](../modulo-04-modelo-logico/) | [ex01-mapeando-a-escola](modulo-04/ex01-mapeando-a-escola/) (RESPOSTAS.md, escola-logico.drawio) · [ex02-streaming](modulo-04/ex02-streaming/) (RESPOSTAS.md, streaming-logico.drawio) · [ex03-banco-logico](modulo-04/ex03-banco-logico/) (RESPOSTAS.md, solucao.sql) |
| [05 — Normalização](../modulo-05-normalizacao/) | [ex01-em-que-forma-esta](modulo-05/ex01-em-que-forma-esta/) (RESPOSTAS.md) · [ex02-normalizando-o-boletim](modulo-05/ex02-normalizando-o-boletim/) (RESPOSTAS.md) · [ex03-provocando-anomalias](modulo-05/ex03-provocando-anomalias/) (solucao.sql) |
| [06 — Modelo físico: criando tabelas](../modulo-06-modelo-fisico/) | [ex01-escolhendo-tipos](modulo-06/ex01-escolhendo-tipos/) (RESPOSTAS.md) · [ex02-criando-a-escola](modulo-06/ex02-criando-a-escola/) (solucao.sql) · [ex03-banco-fisico](modulo-06/ex03-banco-fisico/) (solucao.sql) |
| [07 — Restrições](../modulo-07-restricoes/) | [ex01-qual-restricao](modulo-07/ex01-qual-restricao/) (RESPOSTAS.md) · [ex02-blindando-a-escola](modulo-07/ex02-blindando-a-escola/) (solucao.sql) · [ex03-escolhendo-o-on-delete](modulo-07/ex03-escolhendo-o-on-delete/) (solucao.sql) |
| [08 — INSERT, UPDATE e DELETE](../modulo-08-insert-update-delete/) | [ex01-prevendo-linhas-afetadas](modulo-08/ex01-prevendo-linhas-afetadas/) (solucao.sql) · [ex02-povoando-a-escola](modulo-08/ex02-povoando-a-escola/) (solucao.sql) · [ex03-reajuste-seguro](modulo-08/ex03-reajuste-seguro/) (solucao.sql) |
| [09 — SELECT e filtros](../modulo-09-select-e-filtros/) | [ex01-lendo-consultas](modulo-09/ex01-lendo-consultas/) (solucao.sql) · [ex02-consultando-a-escola](modulo-09/ex02-consultando-a-escola/) (solucao.sql) · [ex03-perguntas-da-secretaria](modulo-09/ex03-perguntas-da-secretaria/) (solucao.sql) |
| [10 — Funções e expressões](../modulo-10-funcoes-e-expressoes/) | [ex01-prevendo-funcoes](modulo-10/ex01-prevendo-funcoes/) (solucao.sql) · [ex02-relatorio-de-alunos](modulo-10/ex02-relatorio-de-alunos/) (solucao.sql) · [ex03-boletim-formatado](modulo-10/ex03-boletim-formatado/) (solucao.sql) |
| [11 — Agregação](../modulo-11-agregacao/) | [ex01-lendo-grupos](modulo-11/ex01-lendo-grupos/) (solucao.sql) · [ex02-numeros-do-streaming](modulo-11/ex02-numeros-do-streaming/) (solucao.sql) · [ex03-relatorios-com-filtro](modulo-11/ex03-relatorios-com-filtro/) (solucao.sql) |
| [12 — JOINs](../modulo-12-joins/) | [ex01-que-join-e-esse](modulo-12/ex01-que-join-e-esse/) (solucao.sql) · [ex02-juntando-o-streaming](modulo-12/ex02-juntando-o-streaming/) (solucao.sql) · [ex03-quem-ficou-de-fora](modulo-12/ex03-quem-ficou-de-fora/) (solucao.sql) |
| [13 — Subconsultas e views](../modulo-13-subconsultas-e-views/) | [ex01-lendo-subconsultas](modulo-13/ex01-lendo-subconsultas/) (solucao.sql) · [ex02-perguntas-em-duas-etapas](modulo-13/ex02-perguntas-em-duas-etapas/) (solucao.sql) · [ex03-painel-do-streaming](modulo-13/ex03-painel-do-streaming/) (solucao.sql) |
| [14 — Transações](../modulo-14-transacoes/) | [ex01-o-que-sobrou](modulo-14/ex01-o-que-sobrou/) (solucao.sql) · [ex02-transferencia](modulo-14/ex02-transferencia/) (solucao.sql) · [ex03-emprestimo-completo](modulo-14/ex03-emprestimo-completo/) (solucao.sql) |
| [14b — Gatilhos e procedimentos](../modulo-14b-gatilhos-e-procedimentos/) | [ex01-prevendo-o-gatilho](modulo-14b/ex01-prevendo-o-gatilho/) (solucao.sql) · [ex02-transferencia-em-um-comando](modulo-14b/ex02-transferencia-em-um-comando/) (solucao.sql) · [ex03-regras-do-emprestimo](modulo-14b/ex03-regras-do-emprestimo/) (solucao.sql) |
| [15 — Índices e desempenho](../modulo-15-indices-e-desempenho/) | [ex01-lendo-explain](modulo-15/ex01-lendo-explain/) (RESPOSTAS.md) · [ex02-indexando-a-biblioteca](modulo-15/ex02-indexando-a-biblioteca/) (solucao.sql) · [ex03-o-indice-que-nao-funciona](modulo-15/ex03-o-indice-que-nao-funciona/) (solucao.sql) |
| [16 — Usuários e segurança](../modulo-16-usuarios-e-seguranca/) | [ex01-quem-pode-o-que](modulo-16/ex01-quem-pode-o-que/) (RESPOSTAS.md) · [ex02-usuarios-da-loja](modulo-16/ex02-usuarios-da-loja/) (solucao.sql) · [ex03-fechando-a-porta](modulo-16/ex03-fechando-a-porta/) (solucao.sql) |
| [17 — Por que NoSQL](../modulo-17-por-que-nosql/) | [ex01-qual-tipo-de-banco](modulo-17/ex01-qual-tipo-de-banco/) (RESPOSTAS.md) · [ex02-tres-jeitos-no-mysql](modulo-17/ex02-tres-jeitos-no-mysql/) (solucao.sql) · [ex03-onde-o-esquema-mora](modulo-17/ex03-onde-o-esquema-mora/) (solucao.sql) |
| [18 — MongoDB: documentos e CRUD](../modulo-18-mongodb-crud/) | [ex01-traduzindo](modulo-18/ex01-traduzindo/) (solucao.js) · [ex02-acervo-da-biblioteca](modulo-18/ex02-acervo-da-biblioteca/) (solucao.js) · [ex03-estoque-em-movimento](modulo-18/ex03-estoque-em-movimento/) (solucao.js) |
| [19 — Consultas no MongoDB](../modulo-19-consultas-mongodb/) | [ex01-operadores](modulo-19/ex01-operadores/) (solucao.js) · [ex02-garimpando-a-loja](modulo-19/ex02-garimpando-a-loja/) (solucao.js) · [ex03-pedidos-com-listas](modulo-19/ex03-pedidos-com-listas/) (solucao.js) |
| [20 — Modelagem de documentos](../modulo-20-modelagem-de-documentos/) | [ex01-embutir-ou-referenciar](modulo-20/ex01-embutir-ou-referenciar/) (RESPOSTAS.md) · [ex02-blog](modulo-20/ex02-blog/) (solucao.js) · [ex03-regras-no-banco](modulo-20/ex03-regras-no-banco/) (solucao.js) |
| [21 — Agregação](../modulo-21-agregacao-mongodb/) | [ex01-estagio-por-estagio](modulo-21/ex01-estagio-por-estagio/) (RESPOSTAS.md) · [ex02-relatorios-da-loja](modulo-21/ex02-relatorios-da-loja/) (solucao.js) · [ex03-painel-do-mes](modulo-21/ex03-painel-do-mes/) (solucao.js) |
| [22 — Relacional ou não?](../modulo-22-relacional-ou-nao/) | [ex01-cenarios](modulo-22/ex01-cenarios/) (RESPOSTAS.md) · [ex02-hibrido-no-mysql](modulo-22/ex02-hibrido-no-mysql/) (solucao.sql) · [ex03-registro-de-decisao](modulo-22/ex03-registro-de-decisao/) (RESPOSTAS.md) |
| [23 — Estudo de caso: sistema de entregas](../modulo-23-estudo-de-caso/) | [ex01-mapeando](modulo-23/ex01-mapeando/) (RESPOSTAS.md) · [ex02-cupom](modulo-23/ex02-cupom/) (RESPOSTAS.md, solucao.js, solucao.sql) · [ex03-revisao](modulo-23/ex03-revisao/) (RESPOSTAS.md) |
| [Revisão de modelagem](../revisoes/README.md) | [ex01-conceitual-da-pousada](revisoes/modelagem/ex01-conceitual-da-pousada/) (RESPOSTAS.md) · [ex02-logico-da-pousada](revisoes/modelagem/ex02-logico-da-pousada/) (RESPOSTAS.md) · [ex03-planilha-da-recepcao](revisoes/modelagem/ex03-planilha-da-recepcao/) (RESPOSTAS.md) |
| [Revisão de SQL](../revisoes/README.md) | [ex01-o-frigobar](revisoes/sql/ex01-o-frigobar/) (solucao.sql) · [ex02-perguntas-da-gerencia](revisoes/sql/ex02-perguntas-da-gerencia/) (solucao.sql) · [ex03-reserva-sem-conflito](revisoes/sql/ex03-reserva-sem-conflito/) (solucao.sql) |
| [Revisão de NoSQL](../revisoes/README.md) | [ex01-o-desenho-dos-documentos](revisoes/nosql/ex01-o-desenho-dos-documentos/) (RESPOSTAS.md) · [ex02-o-balcao](revisoes/nosql/ex02-o-balcao/) (solucao.js) · [ex03-fechamento-do-trimestre](revisoes/nosql/ex03-fechamento-do-trimestre/) (solucao.js) |

## Como rodar um gabarito

Os scripts `.js` rodam no `mongosh`, instrução por instrução. Para SQL, abra o `.sql` do gabarito no Workbench. Se ele começar com `DROP DATABASE` e `CREATE DATABASE`, rode o arquivo inteiro. Se começar com `USE`, rode antes o script de banco que o enunciado indica, e depois as consultas do gabarito, uma de cada vez.
