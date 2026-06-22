CREATE DATABASE ShopNet;

GO USE ShopNet;

GO
CREATE TABLE
    Cliente (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Vendedor (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Produto (
        id INT PRIMARY KEY,
        nome VARCHAR(100),
        id_vendedor INT,
        FOREIGN KEY (id_vendedor) REFERENCES Vendedor (id)
    );

CREATE TABLE
    Pedido (
        id INT PRIMARY KEY,
        id_cliente INT,
        FOREIGN KEY (id_cliente) REFERENCES Cliente (id)
    );

CREATE TABLE
    Cupom (id INT PRIMARY KEY, codigo VARCHAR(50));

INSERT INTO
    Cliente
VALUES
    (14, 'Cláudia Ribeiro');

INSERT INTO
    Vendedor
VALUES
    (5, 'Mundo Digital');

INSERT INTO
    Produto
VALUES
    (82, 'Teclado Mecânico', 5);

INSERT INTO
    Pedido
VALUES
    (410, 14);

INSERT INTO
    Cupom
VALUES
    (33, 'OFF20');

SELECT
    id,
    nome
FROM
    Cliente;

SELECT
    id,
    nome
FROM
    Vendedor;

SELECT
    id,
    nome,
    id_vendedor
FROM
    Produto;

SELECT
    id,
    id_cliente
FROM
    Pedido;

SELECT
    id,
    codigo
FROM
    Cupom;