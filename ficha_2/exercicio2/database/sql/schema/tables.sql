-- database/sql/schema/tables.sql

USE f2_ex2_software_house;

-- -------------------------------
-- Tabela Projeto
-- -------------------------------
CREATE TABLE Projeto (
    Codigo_Projeto INT PRIMARY KEY,
    Data_Fim DATE NOT NULL
);

-- -------------------------------
-- Tabela Funcionario
-- -------------------------------
CREATE TABLE Funcionario (
    NC_Funcionario CHAR(9) PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Cargo VARCHAR(50) NOT NULL
);

-- -------------------------------
-- Tabela Funcionario_Projeto (N:N)
-- -------------------------------
CREATE TABLE Funcionario_Projeto (
    Codigo_Projeto INT,
    NC_Funcionario CHAR(9),
    PRIMARY KEY (Codigo_Projeto, NC_Funcionario),
    FOREIGN KEY (Codigo_Projeto) REFERENCES Projeto(Codigo_Projeto),
    FOREIGN KEY (NC_Funcionario) REFERENCES Funcionario(NC_Funcionario)
);
