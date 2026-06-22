CREATE DATABASE SkyTour;

GO USE SkyTour;

GO
CREATE TABLE
    Cliente (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Pacote (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Guia (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Reserva (
        id INT PRIMARY KEY,
        id_cliente INT,
        id_pacote INT,
        FOREIGN KEY (id_cliente) REFERENCES Cliente (id),
        FOREIGN KEY (id_pacote) REFERENCES Pacote (id)
    );

CREATE TABLE
    Avaliacao (
        id INT PRIMARY KEY,
        nota INT,
        id_cliente INT,
        FOREIGN KEY (id_cliente) REFERENCES Cliente (id)
    );

INSERT INTO
    Cliente
VALUES
    (18, 'Lucas Martins');

INSERT INTO
    Pacote
VALUES
    (6, 'Nordeste Brasileiro');

INSERT INTO
    Guia
VALUES
    (24, 'Fernanda Souza');

INSERT INTO
    Reserva
VALUES
    (77, 18, 6);

INSERT INTO
    Avaliacao
VALUES
    (501, 4, 18);

SELECT
    id,
    nome
FROM
    Cliente;

SELECT
    id,
    nome
FROM
    Pacote;

SELECT
    id,
    nome
FROM
    Guia;

SELECT
    id,
    id_cliente,
    id_pacote
FROM
    Reserva;

SELECT
    id,
    nota,
    id_cliente
FROM
    Avaliacao;