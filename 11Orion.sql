CREATE DATABASE Orion;

GO USE Orion;

GO
CREATE TABLE
    Usuario (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Material (
        id INT PRIMARY KEY,
        titulo VARCHAR(100),
        tipo VARCHAR(50)
    );

CREATE TABLE
    Emprestimo (
        id INT PRIMARY KEY,
        id_usuario INT,
        id_material INT,
        FOREIGN KEY (id_usuario) REFERENCES Usuario (id),
        FOREIGN KEY (id_material) REFERENCES Material (id)
    );

CREATE TABLE
    Reserva (
        id INT PRIMARY KEY,
        id_usuario INT,
        id_material INT,
        FOREIGN KEY (id_usuario) REFERENCES Usuario (id),
        FOREIGN KEY (id_material) REFERENCES Material (id)
    );

CREATE TABLE
    Multa (
        id INT PRIMARY KEY,
        valor DECIMAL(10, 2),
        id_usuario INT,
        FOREIGN KEY (id_usuario) REFERENCES Usuario (id)
    );

INSERT INTO
    Usuario
VALUES
    (9, 'Vanessa Rocha');

INSERT INTO
    Material
VALUES
    (45, 'Engenharia de Software', 'Revista');

INSERT INTO
    Emprestimo
VALUES
    (112, 9, 45);

INSERT INTO
    Reserva
VALUES
    (205, 9, 45);

INSERT INTO
    Multa
VALUES
    (33, 25.50, 9);

SELECT
    id,
    nome
FROM
    Usuario;

SELECT
    id,
    titulo,
    tipo
FROM
    Material;

SELECT
    id,
    id_usuario,
    id_material
FROM
    Emprestimo;

SELECT
    id,
    id_usuario,
    id_material
FROM
    Reserva;

SELECT
    id,
    valor,
    id_usuario
FROM
    Multa;