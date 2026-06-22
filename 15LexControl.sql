CREATE DATABASE LexControl;

GO USE LexControl;

GO
CREATE TABLE
    Cliente (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Advogado (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Processo (
        id INT PRIMARY KEY,
        descricao VARCHAR(100),
        id_cliente INT,
        FOREIGN KEY (id_cliente) REFERENCES Cliente (id)
    );

CREATE TABLE
    Audiencia (
        id INT PRIMARY KEY,
        data_audiencia DATE,
        id_processo INT,
        FOREIGN KEY (id_processo) REFERENCES Processo (id)
    );

CREATE TABLE
    Documento (
        id INT PRIMARY KEY,
        nome VARCHAR(100),
        id_processo INT,
        FOREIGN KEY (id_processo) REFERENCES Processo (id)
    );

INSERT INTO
    Cliente
VALUES
    (14, 'Fernanda Montenegro');

INSERT INTO
    Advogado
VALUES
    (8, 'Dra. Oliveira');

INSERT INTO
    Processo
VALUES
    (99, 'Ação de Danos Morais', 14);

INSERT INTO
    Audiencia
VALUES
    (45, '2026-08-12', 99);

INSERT INTO
    Documento
VALUES
    (302, 'Procuracao.pdf', 99);

SELECT
    id,
    nome
FROM
    Cliente;

SELECT
    id,
    nome
FROM
    Advogado;

SELECT
    id,
    descricao,
    id_cliente
FROM
    Processo;

SELECT
    id,
    data_audiencia,
    id_processo
FROM
    Audiencia;

SELECT
    id,
    nome,
    id_processo
FROM
    Documento;