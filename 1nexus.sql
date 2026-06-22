CREATE TABLE Matricula (
	id INT PRIMARY KEY,
	id_aluno INT,
	id_disciplina INT,
	FOREIGN KEY (id_aluno) REFERENCES Aluno (id),
	FOREIGN KEY (id_disciplina) REFERENCES Disciplina (id)
);

INSERT INTO
	Curso
VALUES
	(1, 'Administração');

INSERT INTO
	Professor
VALUES
	(1, 'Marcelo');

INSERT INTO
	Aluno
VALUES
	(1, 'Joana', '2026001', 1);

INSERT INTO
	Disciplina
VALUES
	(1, 'Gestão Financeira', 'Quinta 18h', 1, 1);

INSERT INTO
	Matricula
VALUES
	(1, 1, 1);

SELECT
	id,
	nome
FROM
	Curso;

SELECT
	id,
	nome
FROM
	Professor;

SELECT
	id,
	nome,
	matricula
FROM
	Aluno;

SELECT
	id,
	nome,
	horario
FROM
	Disciplina;

SELECT
	id,
	id_aluno,
	id_disciplina
FROM
	Matricula;