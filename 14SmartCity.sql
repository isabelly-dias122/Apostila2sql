CREATE DATABASE SmartCity;

GO USE SmartCity;

GO
CREATE TABLE
    Imovel (id INT PRIMARY KEY, endereco VARCHAR(100));

CREATE TABLE
    Sensor (
        id INT PRIMARY KEY,
        id_imovel INT,
        FOREIGN KEY (id_imovel) REFERENCES Imovel (id)
    );

CREATE TABLE
    Leitura (
        id INT PRIMARY KEY,
        consumo DECIMAL(10, 2),
        id_sensor INT,
        FOREIGN KEY (id_sensor) REFERENCES Sensor (id)
    );

CREATE TABLE
    Tecnico (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Manutencao (
        id INT PRIMARY KEY,
        id_sensor INT,
        id_tecnico INT,
        FOREIGN KEY (id_sensor) REFERENCES Sensor (id),
        FOREIGN KEY (id_tecnico) REFERENCES Tecnico (id)
    );

INSERT INTO
    Imovel
VALUES
    (54, 'Avenida Paulista, 1500');

INSERT INTO
    Sensor
VALUES
    (9, 54);

INSERT INTO
    Leitura
VALUES
    (312, 420.75, 9);

INSERT INTO
    Tecnico
VALUES
    (18, 'Roberto Souza');

INSERT INTO
    Manutencao
VALUES
    (750, 9, 18);

SELECT
    id,
    endereco
FROM
    Imovel;

SELECT
    id,
    id_imovel
FROM
    Sensor;

SELECT
    id,
    consumo,
    id_sensor
FROM
    Leitura;

SELECT
    id,
    nome
FROM
    Tecnico;

SELECT
    id,
    id_sensor,
    id_tecnico
FROM
    Manutencao;