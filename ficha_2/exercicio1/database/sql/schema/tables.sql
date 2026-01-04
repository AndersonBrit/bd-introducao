-- database/sql/schema/tables.sql

USE f2_ex1_escola_musica;

-- -------------------------------
-- Tabela Professor
-- -------------------------------
CREATE TABLE Professor (
    NC CHAR(9) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL
);

-- -------------------------------
-- Tabela Turma
-- -------------------------------
CREATE TABLE Turma (
    ID_Turma INT AUTO_INCREMENT PRIMARY KEY,
    Data_Inicio DATE NOT NULL,
    Duracao_Dias INT NOT NULL,
    Nivel TINYINT NOT NULL CHECK (Nivel IN (1,2,3)),
    NC_Professor CHAR(9),
    FOREIGN KEY (NC_Professor) REFERENCES Professor(NC)
);

-- -------------------------------
-- Tabela Aluno
-- -------------------------------
CREATE TABLE Aluno (
    Numero_Processo INT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    ID_Turma INT UNIQUE,
    FOREIGN KEY (ID_Turma) REFERENCES Turma(ID_Turma)
);