CREATE DATABASE LearnX;

GO USE LearnX;

GO
CREATE TABLE
    Aluno (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Curso (id INT PRIMARY KEY, nome VARCHAR(100));

CREATE TABLE
    Matricula (
        id INT PRIMARY KEY,
        id_aluno INT,
        id_curso INT,
        FOREIGN KEY (id_aluno) REFERENCES Aluno (id),
        FOREIGN KEY (id_curso) REFERENCES Curso (id)
    );

CREATE TABLE
    Atividade (
        id INT PRIMARY KEY,
        titulo VARCHAR(100),
        id_curso INT,
        FOREIGN KEY (id_curso) REFERENCES Curso (id)
    );

CREATE TABLE
    Avaliacao (
        id INT PRIMARY KEY,
        nota DECIMAL(5, 2),
        id_aluno INT,
        FOREIGN KEY (id_aluno) REFERENCES Aluno (id)
    );

INSERT INTO
    Aluno
VALUES
    (25, 'Rodrigo Faro');

INSERT INTO
    Curso
VALUES
    (14, 'UX/UI Design');

INSERT INTO
    Matricula
VALUES
    (88, 25, 14);

INSERT INTO
    Atividade
VALUES
    (410, 'Estudo de Caso Protótipo', 14);

INSERT INTO
    Avaliacao
VALUES
    (950, 8.75, 25);

SELECT
    id,
    nome
FROM
    Aluno;

SELECT
    id,
    nome
FROM
    Curso;

SELECT
    id,
    id_aluno,
    id_curso
FROM
    Matricula;

SELECT
    id,
    titulo,
    id_curso
FROM
    Atividade;

SELECT
    id,
    nota,
    id_aluno
FROM
    Avaliacao;