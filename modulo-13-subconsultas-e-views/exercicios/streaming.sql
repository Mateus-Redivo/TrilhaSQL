-- O streaming de música do módulo 04, com dados. Rode o arquivo inteiro.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS streaming;
CREATE DATABASE streaming;
USE streaming;

CREATE TABLE artista (
    id   INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    pais CHAR(2) NOT NULL
);
CREATE TABLE album (
    id             INT PRIMARY KEY AUTO_INCREMENT,
    titulo         VARCHAR(100) NOT NULL,
    ano_lancamento INT NOT NULL,
    artista_id     INT NOT NULL,
    FOREIGN KEY (artista_id) REFERENCES artista (id)
);
CREATE TABLE musica (
    id               INT PRIMARY KEY AUTO_INCREMENT,
    titulo           VARCHAR(100) NOT NULL,
    duracao_segundos INT NOT NULL CHECK (duracao_segundos > 0),
    album_id         INT NOT NULL,
    FOREIGN KEY (album_id) REFERENCES album (id)
);
CREATE TABLE usuario (
    id            INT PRIMARY KEY AUTO_INCREMENT,
    email         VARCHAR(100) NOT NULL UNIQUE,
    nome          VARCHAR(100) NOT NULL,
    plano         VARCHAR(10) NOT NULL CHECK (plano IN ('GRATIS', 'PREMIUM', 'FAMILIA')),
    data_cadastro DATE NOT NULL
);
CREATE TABLE playlist (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    nome       VARCHAR(100) NOT NULL,
    criada_em  DATE NOT NULL,
    usuario_id INT NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuario (id)
);
CREATE TABLE playlist_musica (
    playlist_id   INT NOT NULL,
    musica_id     INT NOT NULL,
    posicao       INT NOT NULL,
    adicionada_em DATE NOT NULL,
    PRIMARY KEY (playlist_id, musica_id),
    FOREIGN KEY (playlist_id) REFERENCES playlist (id),
    FOREIGN KEY (musica_id) REFERENCES musica (id)
);
CREATE TABLE segue (
    usuario_id INT NOT NULL,
    artista_id INT NOT NULL,
    desde      DATE NOT NULL,
    PRIMARY KEY (usuario_id, artista_id),
    FOREIGN KEY (usuario_id) REFERENCES usuario (id),
    FOREIGN KEY (artista_id) REFERENCES artista (id)
);
CREATE TABLE reproducao (
    id         INT PRIMARY KEY AUTO_INCREMENT,
    usuario_id INT NOT NULL,
    musica_id  INT NOT NULL,
    data_hora  DATETIME NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuario (id),
    FOREIGN KEY (musica_id) REFERENCES musica (id)
);

INSERT INTO artista (nome, pais) VALUES
    ('Banda Aurora', 'BR'), ('Marina Sol', 'BR'), ('The Northern Lights', 'US'),
    ('Trio Serrano', 'BR'), ('Lucía Vega', 'AR');

INSERT INTO album (titulo, ano_lancamento, artista_id) VALUES
    ('Amanhecer', 2021, 1), ('Estrada', 2024, 1), ('Maré', 2023, 2),
    ('Cold Skies', 2019, 3), ('Raízes', 2025, 4);

INSERT INTO musica (titulo, duracao_segundos, album_id) VALUES
    ('Primeira Luz', 215, 1), ('Janela Aberta', 188, 1), ('Poeira', 242, 2), ('Retorno', 201, 2),
    ('Sal', 176, 3), ('Vento Leste', 230, 3), ('Farol', 264, 3),
    ('Frozen Lake', 305, 4), ('Aurora', 198, 4),
    ('Serra Alta', 222, 5), ('Café Coado', 167, 5), ('Saudade do Sul', 254, 5);

INSERT INTO usuario (email, nome, plano, data_cadastro) VALUES
    ('nina@email.com', 'Nina Castro', 'PREMIUM', '2025-11-03'),
    ('otto@email.com', 'Otto Ferreira', 'GRATIS', '2026-01-15'),
    ('paula@email.com', 'Paula Nunes', 'FAMILIA', '2026-02-20'),
    ('rafa@email.com', 'Rafa Moura', 'PREMIUM', '2026-04-08'),
    ('sara@email.com', 'Sara Lopes', 'GRATIS', '2026-07-30');

INSERT INTO playlist (nome, criada_em, usuario_id) VALUES
    ('Para estudar', '2026-03-01', 1), ('Viagem', '2026-04-10', 1),
    ('Treino', '2026-05-05', 2), ('Domingo', '2026-06-18', 3), ('Vazia', '2026-08-01', 4);

INSERT INTO playlist_musica (playlist_id, musica_id, posicao, adicionada_em) VALUES
    (1, 1, 1, '2026-03-01'), (1, 5, 2, '2026-03-01'), (1, 8, 3, '2026-03-02'), (1, 11, 4, '2026-05-10'),
    (2, 3, 1, '2026-04-10'), (2, 10, 2, '2026-04-10'), (2, 1, 3, '2026-04-11'),
    (3, 3, 1, '2026-05-05'), (3, 6, 2, '2026-05-05'),
    (4, 11, 1, '2026-06-18'), (4, 5, 2, '2026-06-18'), (4, 12, 3, '2026-06-19');

INSERT INTO segue (usuario_id, artista_id, desde) VALUES
    (1, 1, '2025-11-05'), (1, 2, '2026-01-12'), (1, 4, '2026-04-10'),
    (2, 1, '2026-01-20'), (3, 2, '2026-03-03'), (3, 4, '2026-06-18'), (4, 1, '2026-04-09');

INSERT INTO reproducao (usuario_id, musica_id, data_hora) VALUES
    (1, 1, '2026-07-01 08:00:00'), (1, 5, '2026-07-01 08:04:00'), (1, 1, '2026-07-02 08:10:00'),
    (1, 8, '2026-07-05 21:00:00'), (1, 11, '2026-08-01 09:00:00'), (1, 5, '2026-08-02 09:05:00'),
    (2, 3, '2026-07-03 18:00:00'), (2, 3, '2026-07-04 18:00:00'), (2, 6, '2026-07-04 18:05:00'),
    (2, 3, '2026-08-07 18:30:00'),
    (3, 11, '2026-07-12 10:00:00'), (3, 12, '2026-07-12 10:03:00'), (3, 5, '2026-08-09 11:00:00'),
    (3, 11, '2026-08-16 10:00:00'),
    (4, 1, '2026-08-03 23:00:00'), (4, 2, '2026-08-03 23:04:00'), (4, 3, '2026-08-20 07:00:00'),
    (1, 3, '2026-08-21 07:30:00'), (1, 10, '2026-08-21 07:35:00'), (2, 1, '2026-08-22 19:00:00');
