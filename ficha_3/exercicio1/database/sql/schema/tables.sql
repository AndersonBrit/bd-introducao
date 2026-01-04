-- database/sql/schema/tables.sql

USE f3_ex1_transportes;

-- -------------------------------
-- Tabela Cliente
-- -------------------------------
CREATE TABLE Cliente (
    ID_Cliente INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Morada VARCHAR(150),
    Telefone VARCHAR(20)
);

-- -------------------------------
-- Tabela Veiculo
-- -------------------------------
CREATE TABLE Veiculo (
    ID_Veiculo INT AUTO_INCREMENT PRIMARY KEY,
    Matricula VARCHAR(10) UNIQUE NOT NULL,
    Tipo VARCHAR(50)
);

-- -------------------------------
-- Tabela Motorista
-- -------------------------------
CREATE TABLE Motorista (
    ID_Motorista INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Carta_Conducao VARCHAR(20)
);

-- -------------------------------
-- Tabela Servico
-- -------------------------------
CREATE TABLE Servico (
    ID_Servico INT AUTO_INCREMENT PRIMARY KEY,
    Data_Transporte DATE NOT NULL,
    Carga_Transportada VARCHAR(100),
    Kms_Efetuados DECIMAL(10,2),
    ID_Cliente INT,
    ID_Veiculo INT,
    ID_Motorista INT,
    FOREIGN KEY (ID_Cliente) REFERENCES Cliente(ID_Cliente),
    FOREIGN KEY (ID_Veiculo) REFERENCES Veiculo(ID_Veiculo),
    FOREIGN KEY (ID_Motorista) REFERENCES Motorista(ID_Motorista)
);