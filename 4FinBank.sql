CREATE DATABASE FinBank;

GO USE FinBank;

GO
CREATE TABLE
    Cliente (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Conta (
        id INT PRIMARY KEY,
        tipo VARCHAR(30),
        saldo DECIMAL(10, 2),
        id_cliente INT,
        FOREIGN KEY (id_cliente) REFERENCES Cliente (id)
    );

CREATE TABLE
    Transferencia (
        id INT PRIMARY KEY,
        conta_origem INT,
        conta_destino INT,
        valor DECIMAL(10, 2),
        FOREIGN KEY (conta_origem) REFERENCES Conta (id),
        FOREIGN KEY (conta_destino) REFERENCES Conta (id)
    );

CREATE TABLE
    Pagamento (
        id INT PRIMARY KEY,
        valor DECIMAL(10, 2),
        data_pagamento DATE,
        id_conta INT,
        FOREIGN KEY (id_conta) REFERENCES Conta (id)
    );

CREATE TABLE
    Investimento (
        id INT PRIMARY KEY,
        tipo VARCHAR(50),
        valor DECIMAL(10, 2),
        id_cliente INT,
        FOREIGN KEY (id_cliente) REFERENCES Cliente (id)
    );

CREATE TABLE
    Movimentacao (
        id INT PRIMARY KEY,
        tipo VARCHAR(30),
        valor DECIMAL(10, 2),
        data_movimentacao DATE,
        id_conta INT,
        FOREIGN KEY (id_conta) REFERENCES Conta (id)
    );

INSERT INTO
    Cliente
VALUES
    (5, 'Mariana');

INSERT INTO
    Conta
VALUES
    (12, 'Corrente', 8500.50, 5);

INSERT INTO
    Transferencia
VALUES
    (99, 12, 12, 250.00);

INSERT INTO
    Pagamento
VALUES
    (45, 120.00, '2026-06-22', 12);

INSERT INTO
    Investimento
VALUES
    (8, 'Tesouro Direto', 3000.00, 5);

INSERT INTO
    Movimentacao
VALUES
    (150, 'Saque', 400.00, '2026-06-22', 12);

SELECT
    id,
    nome
FROM
    Cliente;

SELECT
    id,
    tipo,
    saldo,
    id_cliente
FROM
    Conta;

SELECT
    id,
    conta_origem,
    conta_destino,
    valor
FROM
    Transferencia;

SELECT
    id,
    valor,
    data_pagamento,
    id_conta
FROM
    Pagamento;

SELECT
    id,
    tipo,
    valor,
    id_cliente
FROM
    Investimento;

SELECT
    id,
    tipo,
    valor,
    data_movimentacao,
    id_conta
FROM
    Movimentacao;