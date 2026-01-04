-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 04-Jan-2026 às 13:27
-- Versão do servidor: 10.4.32-MariaDB
-- versão do PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Banco de dados: `f1_ex2_loja`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `distrito`
--

CREATE TABLE `distrito` (
  `Codigo_Distrito` int(11) NOT NULL,
  `Nome_Distrito` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `fornecedor`
--

CREATE TABLE `fornecedor` (
  `ID_Fornecedor` int(11) NOT NULL,
  `Nome` varchar(100) NOT NULL,
  `Morada` varchar(150) DEFAULT NULL,
  `Codigo_Distrito` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `linha_encomenda`
--

CREATE TABLE `linha_encomenda` (
  `ID_Numero_Encomenda` int(11) NOT NULL,
  `ID_Produto` int(11) NOT NULL,
  `Quantidade` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `loja`
--

CREATE TABLE `loja` (
  `ID_Loja` int(11) NOT NULL,
  `Nome` varchar(100) DEFAULT NULL,
  `Morada` varchar(150) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `nota_encomenda`
--

CREATE TABLE `nota_encomenda` (
  `ID_Numero_Encomenda` int(11) NOT NULL,
  `Data_Encomenda` date NOT NULL,
  `ID_Fornecedor` int(11) DEFAULT NULL,
  `ID_Loja` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `produto`
--

CREATE TABLE `produto` (
  `ID_Produto` int(11) NOT NULL,
  `Referencia` varchar(50) NOT NULL,
  `Nome_Produto` varchar(100) NOT NULL,
  `Preco_Unitario` decimal(10,2) NOT NULL,
  `Quantidade_Stock` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `distrito`
--
ALTER TABLE `distrito`
  ADD PRIMARY KEY (`Codigo_Distrito`);

--
-- Índices para tabela `fornecedor`
--
ALTER TABLE `fornecedor`
  ADD PRIMARY KEY (`ID_Fornecedor`),
  ADD KEY `Codigo_Distrito` (`Codigo_Distrito`);

--
-- Índices para tabela `linha_encomenda`
--
ALTER TABLE `linha_encomenda`
  ADD PRIMARY KEY (`ID_Numero_Encomenda`,`ID_Produto`),
  ADD KEY `ID_Produto` (`ID_Produto`);

--
-- Índices para tabela `loja`
--
ALTER TABLE `loja`
  ADD PRIMARY KEY (`ID_Loja`);

--
-- Índices para tabela `nota_encomenda`
--
ALTER TABLE `nota_encomenda`
  ADD PRIMARY KEY (`ID_Numero_Encomenda`),
  ADD KEY `ID_Fornecedor` (`ID_Fornecedor`),
  ADD KEY `ID_Loja` (`ID_Loja`);

--
-- Índices para tabela `produto`
--
ALTER TABLE `produto`
  ADD PRIMARY KEY (`ID_Produto`),
  ADD UNIQUE KEY `Referencia` (`Referencia`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `fornecedor`
--
ALTER TABLE `fornecedor`
  MODIFY `ID_Fornecedor` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `loja`
--
ALTER TABLE `loja`
  MODIFY `ID_Loja` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `nota_encomenda`
--
ALTER TABLE `nota_encomenda`
  MODIFY `ID_Numero_Encomenda` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `produto`
--
ALTER TABLE `produto`
  MODIFY `ID_Produto` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `fornecedor`
--
ALTER TABLE `fornecedor`
  ADD CONSTRAINT `fornecedor_ibfk_1` FOREIGN KEY (`Codigo_Distrito`) REFERENCES `distrito` (`Codigo_Distrito`);

--
-- Limitadores para a tabela `linha_encomenda`
--
ALTER TABLE `linha_encomenda`
  ADD CONSTRAINT `linha_encomenda_ibfk_1` FOREIGN KEY (`ID_Numero_Encomenda`) REFERENCES `nota_encomenda` (`ID_Numero_Encomenda`),
  ADD CONSTRAINT `linha_encomenda_ibfk_2` FOREIGN KEY (`ID_Produto`) REFERENCES `produto` (`ID_Produto`);

--
-- Limitadores para a tabela `nota_encomenda`
--
ALTER TABLE `nota_encomenda`
  ADD CONSTRAINT `nota_encomenda_ibfk_1` FOREIGN KEY (`ID_Fornecedor`) REFERENCES `fornecedor` (`ID_Fornecedor`),
  ADD CONSTRAINT `nota_encomenda_ibfk_2` FOREIGN KEY (`ID_Loja`) REFERENCES `loja` (`ID_Loja`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
