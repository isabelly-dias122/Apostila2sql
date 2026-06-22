CREATE DATABASE BattleCore;

GO USE BattleCore;

GO
CREATE TABLE
    Jogador (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Equipe (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Partida (id INT PRIMARY KEY, resultado VARCHAR(50));

CREATE TABLE
    Campeonato (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Ranking (
        id INT PRIMARY KEY,
        pontuacao INT,
        id_jogador INT,
        FOREIGN KEY (id_jogador) REFERENCES Jogador (id)
    );

INSERT INTO
    Jogador
VALUES
    (32, 'Thiago Silva');

INSERT INTO
    Equipe
VALUES
    (15, 'Omega Squad');

INSERT INTO
    Partida
VALUES
    (88, 'Derrota');

INSERT INTO
    Campeonato
VALUES
    (7, 'Nacional Pro');

INSERT INTO
    Ranking
VALUES
    (405, 2500, 32);

SELECT
    id,
    nome
FROM
    Jogador;

SELECT
    id,
    nome
FROM
    Equipe;

SELECT
    id,
    resultado
FROM
    Partida;

SELECT
    id,
    nome
FROM
    Campeonato;

SELECT
    id,
    pontuacao,
    id_jogador
FROM
    Ranking;