# Módulo 01 — Por que um banco de dados

Quase todo negócio pequeno começa anotando as vendas numa planilha. No primeiro mês funciona. Depois de algumas centenas de linhas, a mesma cliente aparece com dois e-mails, a cidade dela está escrita de três jeitos, alguém digitou o preço por extenso, e ninguém sabe responder "quanto essa cliente já gastou?" sem uma tarde de trabalho. Este módulo põe lado a lado a mesma loja em duas versões, uma planilha e um banco de dados, para você ver cada problema acontecer e ver o que o banco faz para impedir.

## Objetivos de aprendizagem

Ao final deste módulo você será capaz de:

- [ ] Identificar, numa planilha, dados repetidos, inconsistentes e inválidos
- [ ] Explicar o que um sistema gerenciador de banco de dados faz que um arquivo não faz
- [ ] Diferenciar banco de dados, SGBD e SQL
- [ ] Decidir, num caso simples, se uma planilha basta ou se é hora de um banco

## Pré-requisitos

[Módulo 00](../modulo-00-preparacao/) concluído: você roda um script inteiro e uma consulta de cada vez no Workbench, e sabe ler o resultado e as mensagens de erro.

## Conceito

### A loja que vendia pela planilha

A [vendas.csv](exemplo/versao-planilha/vendas.csv) é a planilha de vendas de uma loja de informática. Cada linha é uma venda. Este é o começo dela:

| data | cliente | email | cidade | produto | preco | quantidade | total |
| --- | --- | --- | --- | --- | --- | --- | --- |
| 05/03/2026 | Ana Souza | ana.souza@email.com | Maringá | Teclado mecânico | 250,00 | 1 | 250,00 |
| 05/03/2026 | Bruno Lima | bruno.lima@email.com | Londrina | Mouse sem fio | 89,90 | 2 | 179,80 |
| 12/03/2026 | Ana Souza | ana.souza@email.com | Maringa | Mouse sem fio | 89,90 | 1 | 89,90 |
| 09/04/2026 | Ana Souza | ana.s@email.com | maringá | Headset gamer | 329,00 | 1 | 329,00 |

Olhe só para a Ana. Qual é o e-mail dela? Em que cidade ela mora? Pela planilha, não dá para ter certeza.

### Os problemas, um por um

Pense no caderno de fiado de uma mercearia. Toda vez que um cliente compra, o dono anota o nome, o endereço e o telefone dele de novo, ao lado da compra. Um dia o cliente muda de casa. Em qual das cinquenta anotações está o endereço certo? A planilha da loja tem esse mesmo defeito, e mais alguns. Os cinco primeiros estão no arquivo do exemplo; os dois últimos aparecem assim que mais de uma pessoa passa a usar a planilha:

| Problema | Onde aparece na planilha | O que acontece |
| --- | --- | --- |
| **Redundância**: o mesmo dado guardado várias vezes | Nome, e-mail e cidade da Ana repetidos em cada compra dela | Toda mudança precisa ser feita em várias linhas |
| **Inconsistência**: cópias do mesmo dado que discordam | `Maringá`, `Maringa` e `maringá`; dois e-mails para a Ana | Uma busca por "Maringá" perde vendas; ninguém sabe qual e-mail vale |
| **Dado inválido** | `31/02/2026`, preço `cento e vinte`, quantidade `-2` | A planilha aceita qualquer coisa em qualquer célula |
| **Dado calculado errado** | Dois SSDs de 459,90 com total 459,90 | O total foi digitado, não calculado, e ninguém conferiu |
| **Pergunta difícil** | "Quanto cada cliente gastou?" | Exige filtrar, somar e torcer para o nome estar escrito igual em todas as linhas |
| **Várias pessoas ao mesmo tempo** | `vendas.csv`, `vendas (1).csv`, `vendas-final-agora-vai.csv` | Duas pessoas editam cópias diferentes e uma apaga o trabalho da outra |
| **Quem pode ver o quê** | O arquivo inteiro vai por e-mail | Quem recebe a planilha vê tudo, inclusive o que não devia |

Nenhum desses problemas é descuido de uma pessoa específica. Eles são o resultado natural de guardar dados num lugar que não conhece regra nenhuma.

### O que um banco de dados faz diferente

Um **banco de dados** é um conjunto de dados organizado para ser guardado e consultado com segurança. Quem cuida dele é um programa, o **SGBD** (sistema gerenciador de banco de dados), e o MySQL que você instalou é um SGBD. Na versão com banco, cada problema da tabela anterior tem uma resposta:

| Problema da planilha | Na versão com banco |
| --- | --- |
| Redundância | A Ana está na tabela `cliente` **uma vez**. Cada venda só aponta para ela |
| Inconsistência | Se a cidade existe uma vez só, não há como ela estar escrita de três jeitos |
| Dado inválido | Cada coluna tem um tipo (data, número) e regras. O banco recusa o que não cabe |
| Dado calculado errado | O total não é guardado: ele é calculado na hora, a partir do preço e da quantidade |
| Pergunta difícil | Uma consulta em SQL responde em milissegundos, para cinco vendas ou cinco milhões |
| Várias pessoas ao mesmo tempo | Todos falam com o mesmo servidor, e o SGBD organiza a fila. Não existem cópias |
| Quem pode ver o quê | Cada usuário do banco tem permissões próprias (módulo 16) |

O diagrama compara o caminho dos dados nas duas versões.

```mermaid
flowchart LR
    subgraph P ["Com planilha"]
        V1["Vendedor 1"] --> A1["vendas.csv"]
        V2["Vendedor 2"] --> A2["vendas (1).csv"]
        G1["Gerente"] --> A3["vendas-final.csv"]
    end
    subgraph B ["Com banco de dados"]
        V3["Vendedor 1"] --> S["SGBD (MySQL)"]
        V4["Vendedor 2"] --> S
        G2["Gerente"] --> S
        S --> D[("Dados: uma cópia só")]
    end
```

Repare que, na versão com banco, ninguém mexe nos dados diretamente: todos pedem ao SGBD, e é ele quem confere as regras antes de gravar qualquer coisa.

**Regra de ouro: cada informação mora num lugar só, e o banco recusa o que não faz sentido.**

### Banco de dados, SGBD e SQL

As três palavras aparecem juntas o tempo todo e são fáceis de confundir. Pense na biblioteca da escola: o acervo é o banco de dados, a bibliotecária é o SGBD, e o pedido que você faz no balcão é o SQL.

| | Banco de dados | SGBD | SQL |
| --- | --- | --- | --- |
| O que é | Os dados, organizados | O programa que guarda e protege os dados | A língua usada para pedir coisas ao SGBD |
| Na biblioteca | O acervo | A bibliotecária | O pedido no balcão |
| No exemplo | O banco `loja`, com as tabelas `cliente`, `produto` e `venda` | O MySQL 8.4 | `SELECT * FROM cliente;` |

Um mesmo SGBD cuida de vários bancos: o seu MySQL já tem o `loja` e, se você fez o exercício do módulo 00, o `minha_loja`.

### Relacional e não relacional

O MySQL guarda os dados em **tabelas** que se relacionam: a venda aponta para o cliente e para o produto. Por isso ele é chamado de banco **relacional**, e é o assunto da Parte 1 desta trilha. Existem também bancos **não relacionais**, que guardam os dados de outras formas (documentos parecidos com fichas, pares de chave e valor), e eles são o assunto da Parte 2.

| SGBD | Tipo | Onde você encontra |
| --- | --- | --- |
| MySQL | Relacional | Sites, sistemas web, a maior parte dos cursos |
| PostgreSQL | Relacional | Sistemas web, dados geográficos, empresas |
| SQL Server | Relacional | Empresas que usam produtos da Microsoft |
| Oracle | Relacional | Bancos, governo, grandes empresas |
| SQLite | Relacional | Dentro de apps de celular e de navegadores |
| MongoDB | Não relacional (documentos) | Catálogos, redes sociais, apps que mudam muito |
| Redis | Não relacional (chave e valor) | Cache e contadores muito rápidos |

A língua SQL é quase a mesma em todos os relacionais. O que você aprender no MySQL vale, com pequenas diferenças, no PostgreSQL, no SQL Server e nos outros.

### Quando a planilha basta

Planilha não é inimiga. Para a lista de compras do mês, o orçamento de uma festa ou as notas de uma turma que só o professor edita, ela é a ferramenta certa: rápida, visual e sem instalação. O banco passa a valer a pena quando aparecem estes sinais: **muitos dados**, **várias pessoas mexendo ao mesmo tempo**, **dados que se repetem e precisam concordar**, **regras que não podem ser quebradas** e **perguntas frequentes** sobre os dados.

## Exemplo guiado

- [versao-planilha/vendas.csv](exemplo/versao-planilha/vendas.csv): a planilha da loja, com os problemas da tabela do Conceito. Abre no Excel, no LibreOffice ou no Google Planilhas.
- [versao-banco/banco.sql](exemplo/versao-banco/banco.sql): as mesmas vendas, válidas, num banco com três tabelas: `cliente`, `produto` e `venda`.
- [versao-banco/consultas.sql](exemplo/versao-banco/consultas.sql): doze blocos em três partes: cada coisa num lugar só, as perguntas difíceis e as sujeiras recusadas.

Roteiro de leitura:

1. Abra o `vendas.csv` e responda à mão, sem fórmulas: quanto a Ana gastou no total? Quantas vendas foram para clientes de Maringá? Anote as respostas e quanto tempo levou.
2. No Workbench, rode o `banco.sql` inteiro.
3. No `consultas.sql`, rode as consultas 1 a 4, uma de cada vez. Compare com as suas respostas do passo 1. Se elas não bateram, procure na planilha o motivo.
4. Rode a 5 e a 6: o e-mail da Ana mudou num lugar só e apareceu em todas as vendas dela.
5. Rode as tentativas 7 a 11, uma de cada vez, e leia a mensagem de cada uma no painel Output. A tabela abaixo resume o que você deve ver.
6. Rode a 12 e confirme que nenhuma das cinco tentativas gravou nada.

| # | Tentativa | Mensagem (trecho) |
| --- | --- | --- |
| 7 | Quantidade `-2` | `Check constraint 'quantidade_positiva' is violated.` |
| 8 | Preço `'cento e vinte'` | `Incorrect decimal value: 'cento e vinte' for column 'preco'` |
| 9 | Data `2026-02-31` | `Incorrect date value: '2026-02-31' for column 'data_venda'` |
| 10 | Venda para o cliente 99 | `Cannot add or update a child row: a foreign key constraint fails` |
| 11 | E-mail repetido | `Duplicate entry 'bruno.lima@email.com' for key 'cliente.email'` |

Repare que o banco escreve datas como ano, mês e dia (`2026-03-05`). É o formato padrão do SQL, e ele acaba com a dúvida entre "05/03" ser 5 de março ou 3 de maio.

Experimente: o Mouse sem fio entrou em promoção. Rode `UPDATE produto SET preco = 79.90 WHERE id = 2;` e depois rode de novo a consulta 2. Olhe as vendas de mouse de março e abril: o total delas mudou, embora essas vendas já tenham acontecido pelo preço antigo. Isso está certo? O que a planilha, com todos os defeitos dela, fazia melhor aqui? Rode o `banco.sql` de novo para desfazer.

> **Cheiro de código.** A tabela `venda` não guarda o preço do momento da venda, só aponta para o produto. Calcular o total na hora resolveu o "total digitado errado", mas criou outro problema: mudar o preço de hoje reescreve o passado. A solução é guardar, em cada venda, o preço cobrado naquele dia, e ela aparece quando o [módulo 04 — Modelo lógico](../modulo-04-modelo-logico/) monta os pedidos da loja.

## Exercícios

1. [EXERCICIO-01-onde-esta-o-problema.md](exercicios/EXERCICIO-01-onde-esta-o-problema.md) (fixação): encontrar e classificar os problemas da planilha de empréstimos de uma biblioteca.
2. [EXERCICIO-02-a-biblioteca-no-banco.md](exercicios/EXERCICIO-02-a-biblioteca-no-banco.md) (aplicação): rodar a versão com banco da biblioteca, responder às perguntas e tentar gravar sujeira.
3. [EXERCICIO-03-planilha-ou-banco.md](exercicios/EXERCICIO-03-planilha-ou-banco.md) (desafio): decidir, em oito situações reais, entre planilha e banco, com justificativa.

## Auto-avaliação

- [ ] Sei apontar na `vendas.csv` um exemplo de redundância, um de inconsistência e um de dado inválido
- [ ] Rodei as doze consultas do exemplo e li as cinco mensagens de recusa
- [ ] Sei explicar por que mudar o e-mail da Ana no banco é uma alteração só
- [ ] Sei dizer a diferença entre banco de dados, SGBD e SQL com a analogia da biblioteca
- [ ] Sei dar um exemplo de situação em que uma planilha basta
- [ ] Sei explicar o problema que o "Experimente" revelou na tabela `venda`

## Erros comuns

| Erro | O que está acontecendo |
| --- | --- |
| `Error Code: 1146. Table 'loja.cliente' doesn't exist` | Você rodou o `consultas.sql` com o banco `loja` do módulo 00, que só tem a tabela `produto`. Rode antes o `banco.sql` deste módulo |
| Rodei o `consultas.sql` inteiro e as consultas depois da 7 não apareceram | O Workbench para o script no primeiro erro, e a 7 dá erro de propósito. Rode os blocos um de cada vez |
| "O banco está com defeito, ele não deixa gravar" | Recusar a quantidade negativa e a data impossível é o banco funcionando. Cada recusa é uma sujeira a menos |
| "Banco de dados é o MySQL" | O MySQL é o SGBD, o programa. O banco de dados é o `loja`, com os dados dentro. Um SGBD cuida de vários bancos |
| "Guardar o total deixa tudo mais simples" | Um valor que pode ser calculado e também é guardado pode discordar do cálculo, como na última linha da planilha |

---

Anterior: [Módulo 00](../modulo-00-preparacao/) | Próximo: [Módulo 02 — O modelo relacional](../modulo-02-modelo-relacional/)
