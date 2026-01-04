-- database/sql/schema/tables.sql

USE f1_ex2_loja;

-- -------------------------------
-- Tabela Distrito
-- -------------------------------
CREATE TABLE Distrito (
    Codigo_Distrito INT PRIMARY KEY,
    Nome_Distrito VARCHAR(100) NOT NULL
);

-- -------------------------------
-- Tabela Loja
-- -------------------------------
CREATE TABLE Loja (
    ID_Loja INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100),
    Morada VARCHAR(150)
);

-- -------------------------------
-- Tabela Fornecedor
-- -------------------------------
CREATE TABLE Fornecedor (
    ID_Fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    Nome VARCHAR(100) NOT NULL,
    Morada VARCHAR(150),
    Codigo_Distrito INT,
    FOREIGN KEY (Codigo_Distrito) REFERENCES Distrito(Codigo_Distrito)
);

-- -------------------------------
-- Tabela Produto
-- -------------------------------
CREATE TABLE Produto (
    ID_Produto INT AUTO_INCREMENT PRIMARY KEY,
    Referencia VARCHAR(50) UNIQUE NOT NULL,
    Nome_Produto VARCHAR(100) NOT NULL,
    Preco_Unitario DECIMAL(10,2) NOT NULL,
    Quantidade_Stock INT NOT NULL
);

-- -------------------------------
-- Tabela Nota de Encomenda
-- -------------------------------
CREATE TABLE Nota_Encomenda (
    ID_Numero_Encomenda INT AUTO_INCREMENT PRIMARY KEY,
    Data_Encomenda DATE NOT NULL,
    ID_Fornecedor INT,
    ID_Loja INT,
    FOREIGN KEY (ID_Fornecedor) REFERENCES Fornecedor(ID_Fornecedor),
    FOREIGN KEY (ID_Loja) REFERENCES Loja(ID_Loja)
);

-- -------------------------------
-- Tabela Linha de Encomenda
-- -------------------------------
CREATE TABLE Linha_Encomenda (
    ID_Numero_Encomenda INT,
    ID_Produto INT,
    Quantidade INT NOT NULL,
    PRIMARY KEY (ID_Numero_Encomenda, ID_Produto),
    FOREIGN KEY (ID_Numero_Encomenda) REFERENCES Nota_Encomenda(ID_Numero_Encomenda),
    FOREIGN KEY (ID_Produto) REFERENCES Produto(ID_Produto)
);