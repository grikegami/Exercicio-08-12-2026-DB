USE Vorcaro;


CREATE TABLE Aluno 
(
RA INT NOT NULL,
Nome VARCHAR(50) NOT NULL,
CPF VARCHAR(11) NOT NULL,
Situacao CHAR(1) CONSTRAINT DF_Aluno_Situacao DEFAULT 'A',

CONSTRAINT PK_Aluno_RA PRIMARY KEY (RA),
CONSTRAINT UQ_CPF UNIQUE (CPF)
);


CREATE TABLE Aluno_Telefone
(
RA INT NOT NULL,
Numero VARCHAR(13) NOT NULL,
Tipo VARCHAR(15),

CONSTRAINT PK_Aluno_Telefone_RA_Numero PRIMARY KEY (RA,Numero),
CONSTRAINT FK_Aluno_Telefone_RA FOREIGN KEY (RA) REFERENCES Aluno(RA)
);


CREATE TABLE Disciplina
(
Sigla VARCHAR(50) NOT NULL,
Nome VARCHAR(50) NOT NULL,
Ementa VARCHAR(MAX),
CargaHoraria INT NOT NULL,

CONSTRAINT PK_Disciplina_Sigla PRIMARY KEY (Sigla)
);


CREATE TABLE Matricula
(
RA INT NOT NULL,
Codigo INT NOT NULL,
Ano INT NOT NULL,
Semestre INT NOT NULL,
Situacao CHAR(1) NOT NULL DEFAULT 'A',


CONSTRAINT PK_Matricula_Codigo PRIMARY KEY (Codigo),
CONSTRAINT UQ_Matricula UNIQUE (RA, Ano, Semestre),
CONSTRAINT FK_Matricula_RA FOREIGN KEY (RA) REFERENCES Aluno(RA)
);

CREATE TABLE Disciplina_Matricula
(
CodigoMatricula INT NOT NULL,
SiglaDisciplina VARCHAR(50) NOT NULL,
Id INT NOT NULL,
Faltas INT NOT NULL DEFAULT 0,
Nota1 DECIMAL DEFAULT 0,
Nota2 DECIMAL DEFAULT 0,
NotaSub DECIMAL DEFAULT 0,
MediaFinal DECIMAL NOT NULL DEFAULT 0,
SituacaoAluno CHAR(1) DEFAULT 'A',

CONSTRAINT PK_Disciplina_Matricula_Id PRIMARY KEY (Id),
CONSTRAINT FK_Disciplina_Matricula_Codigo FOREIGN KEY (CodigoMatricula) REFERENCES Matricula(Codigo),
CONSTRAINT FK_Disciplina_Matricula_Sigla FOREIGN KEY (SiglaDisciplina) REFERENCES Disciplina(Sigla)
);


--INSERÇÃO DE DADOS
INSERT INTO Aluno (RA, Nome, CPF)
VALUES (1, 'Gabriel', '51351351351');

INSERT INTO Aluno (RA, Nome, CPF)
VALUES (2, 'Romao', '51351451352');

INSERT INTO Aluno (RA, Nome, CPF)
VALUES (3, 'Amanda', '51351451353');

INSERT INTO Aluno_Telefone (RA, Numero, Tipo)
VALUES (1, '16992136483', 'Celular');

INSERT INTO Aluno_Telefone (RA, Numero, Tipo)
VALUES (2, '16982136483', 'Celular');

INSERT INTO Aluno_Telefone (RA, Numero, Tipo)
VALUES (3, '16973136483', 'Celular');

INSERT INTO Disciplina (Sigla, Nome, Ementa, CargaHoraria)
VALUES ('IPOO', 'Introducao a Programacao Orientada a Objetos', 'Conceitos de programacao orientada a objetos.', 90);

INSERT INTO Disciplina (Sigla, Nome, Ementa, CargaHoraria)
VALUES ('F2', 'Fisica II', 'Leis da Física.', 85);

INSERT INTO Disciplina (Sigla, Nome, Ementa, CargaHoraria)
VALUES ('BD', 'Banco de Dados', 'Modelagem e linguagem SQL.', 80);

INSERT INTO Disciplina (Sigla, Nome, Ementa, CargaHoraria)
VALUES ('AED', 'Algoritmos e Estruturas de Dados', 'Algoritmos e estruturas de dados.', 90);

INSERT INTO Disciplina (Sigla, Nome, Ementa, CargaHoraria)
VALUES ('ES', 'Engenharia de Software', 'Processos e desenvolvimento de software.', 70);

INSERT INTO Disciplina (Sigla, Nome, Ementa, CargaHoraria)
VALUES ('CE', 'Circuitos Elétricos', 'Fundamentos de Elétrica.', 90);

INSERT INTO Disciplina (Sigla, Nome, Ementa, CargaHoraria)
VALUES ('F1', 'Física I', 'Fundamentos da Física.', 70);

INSERT INTO Matricula (RA, Codigo, Ano, Semestre)
VALUES (1, 1, 2024, 1);

INSERT INTO Matricula (RA, Codigo, Ano, Semestre)
VALUES (2, 2, 2024, 1);

INSERT INTO Matricula (RA, Codigo, Ano, Semestre)
VALUES (3, 3, 2024, 1);

INSERT INTO Disciplina_Matricula (CodigoMatricula, SiglaDisciplina, Id)
VALUES (1, 'CE', 1);

INSERT INTO Disciplina_Matricula (CodigoMatricula, SiglaDisciplina, Id)
VALUES (3, 'AED', 2);

INSERT INTO Disciplina_Matricula (CodigoMatricula, SiglaDisciplina, Id)
VALUES (2, 'IPOO', 3);


--EXIBIR TB
SELECT * FROM Aluno
SELECT * FROM Aluno_Telefone
SELECT * FROM Disciplina
SELECT * FROM Matricula
SELECT * FROM Disciplina_Matricula

--TENTATIVA DE FAZER UM JOIN
SELECT a.RA, a.Nome, d.MediaFinal, d.SituacaoAluno
FROM Aluno AS a lEFT JOIN Matricula AS m ON a.RA=m.RA LEFT JOIN Disciplina_Matricula AS d
ON d.CodigoMatricula=m.Codigo;

--OUTRA TENTATIVA BOLETIM
SELECT
a.RA,
a.Nome,
a.CPF,
m.Codigo,
m.Ano,
m.Semestre,
d.Nome,
dm.Faltas,
d.CargaHoraria,
dm.Nota1,
dm.Nota2,
dm.NotaSub,
dm.MediaFinal,
dm.SituacaoAluno
FROM Aluno AS a LEFT JOIN Matricula AS m ON a.RA=m.RA LEFT JOIN Disciplina_Matricula AS dm ON dm.CodigoMatricula=m.Codigo LEFT JOIN Disciplina AS d ON dm.SiglaDisciplina=d.Sigla


--LIMPAR TABELAS
DELETE FROM Disciplina_Matricula;
DELETE FROM Matricula;
DELETE FROM Aluno_Telefone;
DELETE FROM Disciplina;
DELETE FROM Aluno;

--APAGAR TABELAS
DROP TABLE IF EXISTS Disciplina_Matricula;
DROP TABLE IF EXISTS Matricula;
DROP TABLE IF EXISTS Aluno_Telefone;
DROP TABLE IF EXISTS Disciplina;
DROP TABLE IF EXISTS Aluno;
