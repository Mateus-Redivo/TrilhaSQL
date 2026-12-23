# Respostas — Exercício 02 do módulo 04

O diagrama pé de galinha está em [streaming-logico.drawio](streaming-logico.drawio). É o banco usado nos exercícios dos módulos 11 a 13.

## Parte 1

```text
artista         (id, nome, pais)
album           (id, titulo, ano_lancamento, artista_id → artista)
musica          (id, titulo, duracao_segundos, album_id → album)
usuario         (id, email, nome, plano, data_cadastro)
playlist        (id, nome, criada_em, usuario_id → usuario)
playlist_musica (playlist_id → playlist, musica_id → musica, posicao, adicionada_em)
segue           (usuario_id → usuario, artista_id → artista, desde)
reproducao      (id, usuario_id → usuario, musica_id → musica, data_hora)
```

Chaves primárias: `id` nas seis tabelas de entidade; (`playlist_id`, `musica_id`) em `playlist_musica`; (`usuario_id`, `artista_id`) em `segue`.

## Parte 2

O mesmo modelo em pé de galinha, sem as colunas, para caber na tela:

```mermaid
erDiagram
    ARTISTA ||--o{ ALBUM : "lança / é lançado por"
    ALBUM ||--|{ MUSICA : "tem / está em"
    USUARIO ||--o{ PLAYLIST : "cria / é criada por"
    PLAYLIST ||--o{ PLAYLIST_MUSICA : "contém / está em"
    MUSICA ||--o{ PLAYLIST_MUSICA : "está em / contém"
    USUARIO ||--o{ SEGUE : "segue / é feito por"
    ARTISTA ||--o{ SEGUE : "é seguido / refere-se a"
    USUARIO ||--o{ REPRODUCAO : "faz / é feita por"
    MUSICA ||--o{ REPRODUCAO : "é tocada / é da música"
```

## Parte 3

**a)** Oito tabelas, duas associativas: `playlist_musica` e `segue`. A `reproducao` não é associativa, embora tenha duas chaves estrangeiras: ela é uma entidade, com chave própria.

**b)** A posição e a data de inclusão ficam em `playlist_musica`, porque são do par "esta música nesta playlist". O "desde" fica em `segue`, porque é do par "este usuário seguindo este artista".

**c)** Com a chave (`playlist_id`, `musica_id`), não pode: o par se repetiria. Os dois lados têm argumentos. Não repetir evita duplicatas acidentais. Repetir pode ser desejado numa playlist de festa, com a mesma música no começo e no fim. Se a regra for "pode repetir", a chave primária precisa mudar para (`playlist_id`, `posicao`): cada posição da playlist tem uma música.

**d)** Porque o mesmo usuário ouve a mesma música muitas vezes: o par se repete, e a chave composta (`usuario_id`, `musica_id`) recusaria a segunda reprodução com o erro 1062. Cada reprodução é um acontecimento, e a chave artificial dá a cada um o seu número.
