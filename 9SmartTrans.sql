CREATE DATABASE SmartTrans;

GO USE SmartTrans;

GO
CREATE TABLE
    Linha (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Onibus (id INT PRIMARY KEY, placa VARCHAR(10));

CREATE TABLE
    Motorista (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Viagem (
        id INT PRIMARY KEY,
        id_linha INT,
        id_onibus INT,
        FOREIGN KEY (id_linha) REFERENCES Linha (id),
        FOREIGN KEY (id_onibus) REFERENCES Onibus (id)
    );

CREATE TABLE
    Manutencao (
        id INT PRIMARY KEY,
        descricao VARCHAR(100),
        id_onibus INT,
        FOREIGN KEY (id_onibus) REFERENCES Onibus (id)
    );

INSERT INTO
    Linha
VALUES
    (6, 'Circular Norte');

INSERT INTO
    Onibus
VALUES
    (18, 'XYZ9876');

INSERT INTO
    Motorista
VALUES
    (42, 'Ronaldo Almeida');

INSERT INTO
    Viagem
VALUES
    (105, 6, 18);

INSERT INTO
    Manutencao
VALUES
    (77, 'Revisão dos travões', 18);

SELECT
    id,
    nome
FROM
    Linha;

SELECT
    id,
    placa
FROM
    Onibus;

SELECT
    id,
    nome
FROM
    Motorista;

SELECT
    id,
    id_linha,
    id_onibus
FROM
    Viagem;

SELECT
    id,
    descricao,
    id_onibus
FROM
    Manutencao;