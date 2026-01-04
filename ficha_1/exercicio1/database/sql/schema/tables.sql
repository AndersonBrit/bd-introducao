-- database/sql/schema/tables.sql

USE f1_ex1_fornecedores;

-- -------------------------------
-- Tabela Fornecedor
-- -------------------------------
CREATE TABLE Fornecedor (
    ID_Fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Morada VARCHAR(150),
    Localidade VARCHAR(100),
    Telefone VARCHAR(20),
    Email VARCHAR(100),
    Observacoes TEXT
);

-- -------------------------------
-- Tabela Peça
-- -------------------------------
CREATE TABLE Peca (
    ID_Peca INT AUTO_INCREMENT PRIMARY KEY,
    Descricao VARCHAR(150) NOT NULL,
    Preco_Unitario DECIMAL(10,2) NOT NULL
);

-- -------------------------------
-- Tabela Fornecer (N:N)
-- -------------------------------
CREATE TABLE Fornecer (
    ID_Fornecedor INT,
    ID_Peca INT,
    PRIMARY KEY (ID_Fornecedor, ID_Peca),
    FOREIGN KEY (ID_Fornecedor) REFERENCES Fornecedor(ID_Fornecedor),
    FOREIGN KEY (ID_Peca) REFERENCES Peca(ID_Peca)
);
