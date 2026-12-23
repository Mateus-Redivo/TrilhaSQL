# Guia do Aluno

Este guia resolve a parte chata antes da parte divertida: deixar o seu computador pronto para criar bancos de dados e rodar consultas, e ensinar o fluxo de trabalho usado em todos os módulos.

## 1. O que você vai instalar

| Programa | Para que serve | Quando é preciso |
| --- | --- | --- |
| **MySQL Server 8.4** | O banco de dados relacional: guarda os dados e responde às consultas | Parte 1 (módulos 00 a 16) |
| **MySQL Workbench** | A janela onde você escreve e roda o SQL e vê os resultados | Parte 1 |
| **MongoDB** e **mongosh** | O banco de dados não relacional da Parte 2 | Parte 2 (a partir do módulo 18, que traz a instalação) |
| **draw.io** (opcional) | Desenhar diagramas arrastando as formas. Roda no navegador, em [app.diagrams.net](https://app.diagrams.net/), sem instalar e sem criar conta. A trilha também aceita diagramas em Mermaid, escritos no próprio Markdown | Módulos 03 a 05 e o projeto integrador |
| **VS Code** (opcional) | Um editor para ler os arquivos da trilha com cores | Sempre que quiser |

Não precisa instalar o MongoDB agora. A Parte 1 inteira usa só o MySQL. Para os diagramas, o caminho principal é o Mermaid: você escreve o diagrama em texto, num arquivo `.md`, e o GitHub o desenha (no VS Code, use a visualização de Markdown com uma extensão de Mermaid). O [como-modelar](material-apoio/como-modelar.md) ensina os dois jeitos.

## 2. Instalando o MySQL Server 8.4

Use a versão **8.4 LTS**. LTS quer dizer "suporte de longo prazo": é a versão que recebe correções por mais tempo, a mesma usada nos exemplos.

1. Instale antes o **Microsoft Visual C++ Redistributable** (versão para Visual Studio 2019 ou mais nova, x64). O MySQL não instala sem ele. Se já estiver instalado, o instalador avisa.
2. Em [dev.mysql.com/downloads/mysql](https://dev.mysql.com/downloads/mysql/), escolha a versão **8.4 LTS**, sistema **Microsoft Windows**, e baixe o arquivo **MSI**. A página oferece criar uma conta: clique em "No thanks, just start my download".
3. Rode o MSI com as opções padrão. No fim, deixe marcada a opção de abrir o **MySQL Configurator**.
4. No MySQL Configurator:
   - Tipo de configuração: **Development Computer**.
   - Porta: **3306** (a padrão).
   - Senha do usuário `root`: escolha uma e **anote num lugar seguro**. Sem ela você não entra no seu próprio banco.
   - Serviço do Windows: deixe marcado para o MySQL rodar como serviço e **iniciar junto com o Windows**. O nome sugerido é `MySQL84`.
   - Aplique a configuração e espere todos os passos ficarem verdes.

O MySQL agora roda em segundo plano, como um serviço. Você não abre o "programa do MySQL": você abre um programa que **conversa** com ele, o Workbench.

No macOS e no Linux o caminho é parecido: na mesma página de download há o instalador para macOS (DMG), e no Linux o MySQL vem pelo gerenciador de pacotes da distribuição.

## 3. Instalando o MySQL Workbench

1. Baixe o **MSI** em [dev.mysql.com/downloads/workbench](https://dev.mysql.com/downloads/workbench/).
2. Instale com as opções padrão.
3. Abra o Workbench. Na tela inicial deve aparecer um quadro chamado **Local instance MySQL84** (ou parecido). Clique nele e digite a senha do `root`.
4. Se o quadro não aparecer, clique no **+** ao lado de "MySQL Connections" e preencha: Hostname `127.0.0.1`, Port `3306`, Username `root`. Clique em **Test Connection**.

Se a conexão abriu uma janela com um editor em branco no meio e um painel "Navigator" à esquerda, está tudo pronto.

## 4. Como rodar os scripts da trilha

Todo `exemplo/` de módulo tem dois arquivos:

| Arquivo | O que faz | Como rodar |
| --- | --- | --- |
| `banco.sql` | Apaga e recria o banco do módulo, com as tabelas e os dados | Inteiro, de uma vez |
| `consultas.sql` | As consultas do roteiro, uma por bloco, cada uma com o resultado esperado num comentário | Uma de cada vez |

No Workbench:

1. **File > Open SQL Script...** e escolha o arquivo.
2. Para rodar o arquivo **inteiro**: `Ctrl + Shift + Enter` (ou o ícone do raio).
3. Para rodar **só a consulta onde está o cursor**: `Ctrl + Enter` (ou o ícone do raio com um cursor).
4. O resultado aparece embaixo, numa grade. O painel **Output**, mais abaixo, mostra uma linha por comando executado, com um ícone verde (deu certo) ou vermelho (deu erro) e a mensagem.
5. Depois de criar um banco, clique no ícone de atualizar do painel **Schemas** (à esquerda) para ele aparecer na lista.

Rodar o `banco.sql` de novo sempre devolve o banco ao estado inicial do módulo. Estragou os dados testando? Rode o `banco.sql` e comece de novo.

### O safe update mode: desligue antes de começar a alterar dados

O Workbench vem com uma proteção ligada, o **safe update mode**. Ele recusa `UPDATE` (alterar) e `DELETE` (apagar) quando o `WHERE`, que é a parte do comando que escolhe as linhas, não usa uma **chave**. Você vai aprender esses comandos no módulo 08; aqui basta saber que a proteção existe.

**Chave** é uma coluna que o banco sabe procurar diretamente, porque tem um índice:

| Coluna no `WHERE` | É chave? | Exemplo na loja |
| --- | --- | --- |
| Chave primária, que identifica cada linha | Sim | `id` |
| Coluna que não aceita repetição (`UNIQUE`) | Sim | o `email` do cliente |
| Chave estrangeira, que aponta para outra tabela | Sim | `categoria_id` do produto |
| Coluna comum | Não | o `nome` ou o `preco` do produto |

Quando a chave é formada por várias colunas, vale a **primeira** delas: filtrar só pela segunda é barrado.

```sql
UPDATE produto SET estoque = 20 WHERE id = 1;             -- aceito: id é chave
UPDATE produto SET estoque = 20 WHERE nome = 'Cabo HDMI'; -- barrado: nome do produto não é chave
DELETE FROM pagamento;                                    -- barrado: não há WHERE
```

O comando barrado mostra `Error Code: 1175. You are using safe update mode`.

Alguns scripts da trilha alteram dados filtrando por colunas comuns, de propósito. Para rodá-los, **desligue a proteção**:

1. Abra **Edit > Preferences > SQL Editor**.
2. Desmarque **Safe Updates** (rejeitar `UPDATE` e `DELETE` sem restrições).
3. Feche a conexão e abra de novo. Sem reconectar, nada muda.

Para desligar só na conexão atual, rode `SET SQL_SAFE_UPDATES = 0;` (e `= 1` para ligar de novo). No terminal (`mysql`), a proteção já vem desligada.

Desligada a proteção, o cuidado passa a ser seu: antes de um `UPDATE` ou `DELETE`, rode um `SELECT` com o mesmo `WHERE` e veja quais linhas vêm.

## 5. O terminal (opcional)

O Workbench basta para a trilha inteira. Mas o MySQL também tem um cliente de terminal, o `mysql`, e é bom saber que ele existe: em servidores de verdade, muitas vezes ele é a única opção.

1. Adicione a pasta `C:\Program Files\MySQL\MySQL Server 8.4\bin` ao `PATH` do Windows.
2. Abra um terminal novo e entre, **sempre com a opção de codificação**, para os acentos aparecerem certos:

```bash
mysql --default-character-set=utf8mb4 -u root -p
```

3. Digite a senha. O prompt muda para `mysql>`. Para rodar um arquivo, use `source` com o caminho em barras normais:

```text
mysql> source C:/TrilhaSQL/modulo-00-preparacao/exemplo/banco.sql
mysql> SELECT * FROM produto;
mysql> exit
```

Os resultados esperados escritos na trilha usam o formato de tabela deste terminal (bordas com `+`, `-` e `|`). No Workbench, os mesmos dados aparecem na grade.

## 6. Acentos: a convenção do repositório

| Onde | Acento | Por quê |
| --- | --- | --- |
| Comentários nos scripts (`-- ...`) | **Com acento**, português correto | O comentário existe para ser lido por gente |
| Nomes de bancos, tabelas e colunas | Sem acento, minúsculas, palavras separadas por `_` | `item_pedido`, `data_cadastro`, nunca `preço` |
| Dados guardados nas tabelas | Com acento, normalmente | `'Maringá'` é o nome certo da cidade |

Todo `banco.sql` da trilha começa com `SET NAMES utf8mb4;`. Essa linha avisa o servidor de que o texto do arquivo está em UTF-8, a codificação que entende acentos. Sem ela, o terminal do Windows pode ler o arquivo com outra codificação e gravar `'Maringá'` estragado no banco. Nos seus próprios scripts, comece com a mesma linha.

## 7. Como fazer os exercícios

1. Leia o enunciado em `modulo-XX/exercicios/`.
2. Escreva a sua solução num arquivo `.sql` seu, **fora** das pastas de exemplo (sugestão: `minhas-solucoes/modulo-XX/exNN.sql` na raiz do repositório; essa pasta é sua).
3. Os exercícios usam bancos com nome próprio (`biblioteca`, `escola`...), para não apagar o banco da loja dos exemplos.
4. Rode cada consulta da seção "Resultado esperado" do enunciado e compare com o que o enunciado mostra.
5. Passe pelos "Critérios de aceitação", um por um.
6. Só depois disso, se quiser, compare com o [gabarito](gabaritos/).

### Na Parte 2 (MongoDB)

Os arquivos são `banco.js` e `consultas.js`. Abra o `mongosh` e carregue o banco com o caminho em barras normais:

```text
test> load('C:/TrilhaSQL/modulo-18-mongodb-crud/exemplo/banco.js')
```

Depois, copie as instruções do `consultas.js` uma de cada vez e cole no `mongosh`. O `load` não mostra os resultados de um arquivo, por isso ele serve para o `banco.js` e não para as consultas.

Nos comentários de resultado esperado há um documento por linha, sem os colchetes que o `mongosh` mostra. `vazio` quer dizer que nada voltou, e `erro 121` é o código do erro.

## 8. Fluxo de estudo recomendado

O diagrama resume o ciclo de estudo de cada módulo, do README ao checklist.

```mermaid
flowchart LR
    A["Ler o README do módulo"] --> B["Rodar o banco.sql"]
    B --> C["Rodar as consultas uma a uma"]
    C --> D["Mexer nas consultas e quebrar coisas"]
    D --> E["Fazer os exercícios"]
    E --> F["Checklist de auto-avaliação"]
    F -->|"Tudo ok"| G["Próximo módulo"]
    F -->|"Travou em algo"| A
```

O passo D é sério: troque um `<` por `>`, apague uma vírgula, peça uma coluna que não existe, e leia o que o banco responde. Ler a mensagem de erro com calma é metade do aprendizado.

## 9. Onde pedir ajuda

- Releia a seção "Erros comuns" do módulo: provavelmente o seu problema está lá.
- Leia o painel **Output** do Workbench. A mensagem começa com um código (`Error Code: 1146`) e diz o motivo em inglês. O código ajuda a buscar.
- Consulte o [GLOSSARIO.md](GLOSSARIO.md) quando um termo não fizer sentido. Se forem muitos termos de uma vez, releia a [introdução](modulo-00-introducao/), que explica as ideias principais com analogias.
- Traga a dúvida para a aula: erro de instalação é assunto de aula, não motivo de vergonha.
