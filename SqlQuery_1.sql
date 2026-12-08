USE Vorcaro;

CREATE TABLE Pessoa(
	Id int IDENTITY(1,1) NOT NULL primary key,
	Cpf VARCHAR(14) NOT NULL ,
	Nome VARCHAR(50) NOT NULL,
	Email VARCHAR(100),
	Cidade VARCHAR(80) DEFAULT 'Araraquara',
	Genero CHAR(1) NOT NULL,

	--CONSTRAINT PK_Pessoa primary key (Id),
	CONSTRAINT uq_Cpf unique (Cpf)
);

CREATE TABLE Pessoa_Telefone(
	Pessoa_Id int NOT NULL,
	Tipo VARCHAR(10) NOT NULL,
	Telefone VARCHAR(11) NOT NULL,

	CONSTRAINT PK_Telefone_Pessoa PRIMARY KEY (Pessoa_Id, Telefone),

	CONSTRAINT FK_Telefone_Pessoa FOREIGN KEY (Pessoa_Id) REFERENCES Pessoa(Id)
);

INSERT INTO Pessoa(Cpf,Nome,Genero)
VALUES('549.387.298-88','Daniel','M');

INSERT INTO Pessoa(Cpf, Nome, Cidade, Genero)
VALUES('549.387.298-99','Daniel', 'São Paulo','M');

DELETE FROM Pessoa
WHERE Nome = 'Daniel'

INSERT INTO Pessoa_Telefone
VALUES (2,'Celular','997090916');


SELECT * FROM Pessoa

SELECT * FROM Pessoa_Telefone

SELECT p.Nome, pt.Telefone, pt.Tipo
FROM Pessoa p LEFT JOIN Pessoa_Telefone pt on p.Id=pt.Pessoa_Id

DROP TABLE IF EXISTS Pessoa_Telefone;
DROP TABLE IF EXISTS Pessoa;