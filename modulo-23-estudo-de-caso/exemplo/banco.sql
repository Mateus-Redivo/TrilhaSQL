-- Módulo 23: o sistema de entregas, versão relacional. Rode o arquivo inteiro.

SET NAMES utf8mb4;

DROP DATABASE IF EXISTS entregas;
CREATE DATABASE entregas;
USE entregas;

CREATE TABLE restaurante (
    id     INT PRIMARY KEY AUTO_INCREMENT,
    nome   VARCHAR(100) NOT NULL,
    cidade VARCHAR(50) NOT NULL
);

CREATE TABLE prato (
    id             INT PRIMARY KEY AUTO_INCREMENT,
    restaurante_id INT NOT NULL,
    nome           VARCHAR(100) NOT NULL,
    preco          DECIMAL(8, 2) NOT NULL,
    disponivel     BOOLEAN NOT NULL DEFAULT TRUE,
    CONSTRAINT uq_prato_nome UNIQUE (restaurante_id, nome),
    CONSTRAINT ck_prato_preco CHECK (preco > 0),
    CONSTRAINT fk_prato_restaurante FOREIGN KEY (restaurante_id) REFERENCES restaurante (id)
);

CREATE TABLE cliente (
    id    INT PRIMARY KEY AUTO_INCREMENT,
    nome  VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL,
    CONSTRAINT uq_cliente_email UNIQUE (email)
);

CREATE TABLE pedido (
    id             INT PRIMARY KEY AUTO_INCREMENT,
    cliente_id     INT NOT NULL,
    restaurante_id INT NOT NULL,
    data_hora      DATETIME NOT NULL,
    endereco       VARCHAR(150) NOT NULL,
    status         VARCHAR(20) NOT NULL DEFAULT 'RECEBIDO',
    CONSTRAINT ck_pedido_status CHECK (status IN ('RECEBIDO', 'EM PREPARO', 'A CAMINHO', 'ENTREGUE', 'CANCELADO')),
    CONSTRAINT fk_pedido_cliente FOREIGN KEY (cliente_id) REFERENCES cliente (id),
    CONSTRAINT fk_pedido_restaurante FOREIGN KEY (restaurante_id) REFERENCES restaurante (id)
);

CREATE TABLE item_pedido (
    pedido_id      INT NOT NULL,
    prato_id       INT NOT NULL,
    quantidade     INT NOT NULL,
    preco_unitario DECIMAL(8, 2) NOT NULL,
    PRIMARY KEY (pedido_id, prato_id),
    CONSTRAINT ck_item_quantidade CHECK (quantidade > 0),
    CONSTRAINT fk_item_pedido FOREIGN KEY (pedido_id) REFERENCES pedido (id) ON DELETE CASCADE,
    CONSTRAINT fk_item_prato FOREIGN KEY (prato_id) REFERENCES prato (id)
);

CREATE TABLE avaliacao (
    pedido_id  INT PRIMARY KEY,
    nota       TINYINT NOT NULL,
    comentario VARCHAR(300),
    CONSTRAINT ck_avaliacao_nota CHECK (nota BETWEEN 1 AND 5),
    CONSTRAINT fk_avaliacao_pedido FOREIGN KEY (pedido_id) REFERENCES pedido (id)
);

INSERT INTO restaurante (nome, cidade) VALUES
    ('Cantina Bela', 'Maringá'), ('Sushi Norte', 'Maringá'), ('Burger do Zé', 'Londrina');

INSERT INTO prato (restaurante_id, nome, preco) VALUES
    (1, 'Lasanha', 42.00), (1, 'Nhoque', 36.00), (1, 'Tiramisu', 18.00),
    (2, 'Combinado 20', 79.90), (2, 'Temaki', 28.00),
    (3, 'X-Salada', 25.00), (3, 'Batata', 14.00);

INSERT INTO cliente (nome, email) VALUES
    ('Ana Souza', 'ana@email.com'), ('Bruno Lima', 'bruno@email.com'), ('Carla Mendes', 'carla@email.com');

INSERT INTO pedido (cliente_id, restaurante_id, data_hora, endereco, status) VALUES
    (1, 1, '2026-09-01 19:30:00', 'Rua das Flores, 10', 'ENTREGUE'),
    (2, 2, '2026-09-02 20:10:00', 'Av. Brasil, 500', 'ENTREGUE'),
    (1, 2, '2026-09-05 12:15:00', 'Rua das Flores, 10', 'ENTREGUE'),
    (3, 1, '2026-09-06 21:00:00', 'Rua Ipê, 77', 'CANCELADO'),
    (2, 1, '2026-09-07 19:45:00', 'Av. Brasil, 500', 'A CAMINHO');

INSERT INTO item_pedido VALUES
    (1, 1, 2, 42.00), (1, 3, 1, 18.00),
    (2, 4, 1, 79.90),
    (3, 5, 3, 28.00),
    (4, 2, 1, 36.00),
    (5, 1, 1, 42.00), (5, 2, 1, 36.00);

INSERT INTO avaliacao VALUES (1, 5, 'Chegou quente'), (2, 3, 'Demorou'), (3, 4, NULL);
