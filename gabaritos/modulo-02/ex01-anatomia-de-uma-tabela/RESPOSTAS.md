# Respostas — Exercício 01 do módulo 02

**a)** Grau 6 (seis colunas) e cardinalidade 5 (cinco filmes). Um filme novo muda a cardinalidade, que passa a 6. O grau só muda se alguém alterar a estrutura da tabela, acrescentando ou tirando uma coluna.

**b)** `titulo` é `varchar(150)`, texto de até 150 caracteres. `ano` é `int`, número inteiro. `codigo_imdb` é `char(9)`, texto de exatamente 9 caracteres. O código do IMDb tem sempre o mesmo tamanho (`tt` mais sete dígitos), então um tamanho fixo combina com ele. O título varia muito de um filme para outro, e o `varchar` guarda só o que for usado, até o limite.

**c)** O `id`. No `DESCRIBE`, ele é o único com `PRI` na coluna `Key`. É uma chave artificial: um número sem significado, gerado pelo `auto_increment`.

**d)** Sim, o `codigo_imdb`: ele nunca se repete e identifica cada filme. Uma coluna assim é uma **chave candidata**. O `titulo` não serve porque filmes diferentes podem ter o mesmo título (refilmagens, por exemplo), e porque um título pode ser corrigido ou traduzido.

**e)** `duracao_min` e `classificacao`, as duas com `YES` na coluna `Null`. O único `NULL` do conteúdo está na duração de Bacurau (linha 4): a duração não foi informada. Não quer dizer que o filme tem zero minutos.

**f)** Não. O `NULL` de Bacurau quer dizer "não sabemos a duração". A classificação em branco de O Auto da Compadecida é um texto vazio (`''`): alguém informou, e informou "nada". Na prática, provavelmente foi um erro de cadastro, mas para o banco são dois valores diferentes, e uma busca por `IS NULL` encontra só o Bacurau.

**g)** Sem informar o `id`, o filme recebe o número 6, o próximo do `auto_increment`. Com `id = 3`, o banco recusa com o erro 1062 (`Duplicate entry '3' for key 'filme.PRIMARY'`), porque o 3 já é de O Auto da Compadecida.
