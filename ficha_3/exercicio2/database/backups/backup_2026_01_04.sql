-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Host: 127.0.0.1
-- Tempo de geração: 04-Jan-2026 às 13:53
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
-- Banco de dados: `f3_ex2_aeroporto`
--

-- --------------------------------------------------------

--
-- Estrutura da tabela `clinica_consultas`
--

CREATE TABLE `clinica_consultas` (
  `numconsulta` int(11) NOT NULL,
  `numdoente` int(11) NOT NULL,
  `nummedico` int(11) NOT NULL,
  `dataconsulta` date DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `clinica_doentes`
--

CREATE TABLE `clinica_doentes` (
  `numdoente` int(11) NOT NULL,
  `nomedoente` varchar(50) NOT NULL,
  `morada` varchar(50) DEFAULT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  `email` varchar(50) DEFAULT NULL,
  `idade` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `clinica_especialidades`
--

CREATE TABLE `clinica_especialidades` (
  `id_especialidade` int(11) NOT NULL,
  `especialidade` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `clinica_medicamentos`
--

CREATE TABLE `clinica_medicamentos` (
  `id_medicamento` int(11) NOT NULL,
  `nomemedicamento` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `clinica_medicos`
--

CREATE TABLE `clinica_medicos` (
  `nummedico` int(11) NOT NULL,
  `nomemedico` varchar(50) NOT NULL,
  `morada` varchar(50) DEFAULT NULL,
  `telefone` varchar(15) DEFAULT NULL,
  `vencimento` int(11) DEFAULT NULL,
  `id_especialidade` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

-- --------------------------------------------------------

--
-- Estrutura da tabela `clinica_receitas`
--

CREATE TABLE `clinica_receitas` (
  `numconsulta` int(11) NOT NULL,
  `id_medicamento` int(11) NOT NULL,
  `quantidade` int(11) DEFAULT NULL,
  `descricao` varchar(50) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Índices para tabelas despejadas
--

--
-- Índices para tabela `clinica_consultas`
--
ALTER TABLE `clinica_consultas`
  ADD PRIMARY KEY (`numconsulta`),
  ADD KEY `fk_consulta_doente` (`numdoente`),
  ADD KEY `fk_consulta_medico` (`nummedico`);

--
-- Índices para tabela `clinica_doentes`
--
ALTER TABLE `clinica_doentes`
  ADD PRIMARY KEY (`numdoente`);

--
-- Índices para tabela `clinica_especialidades`
--
ALTER TABLE `clinica_especialidades`
  ADD PRIMARY KEY (`id_especialidade`);

--
-- Índices para tabela `clinica_medicamentos`
--
ALTER TABLE `clinica_medicamentos`
  ADD PRIMARY KEY (`id_medicamento`);

--
-- Índices para tabela `clinica_medicos`
--
ALTER TABLE `clinica_medicos`
  ADD PRIMARY KEY (`nummedico`),
  ADD KEY `fk_medico_especialidade` (`id_especialidade`);

--
-- Índices para tabela `clinica_receitas`
--
ALTER TABLE `clinica_receitas`
  ADD PRIMARY KEY (`numconsulta`,`id_medicamento`),
  ADD KEY `fk_receita_medicamento` (`id_medicamento`);

--
-- AUTO_INCREMENT de tabelas despejadas
--

--
-- AUTO_INCREMENT de tabela `clinica_consultas`
--
ALTER TABLE `clinica_consultas`
  MODIFY `numconsulta` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `clinica_doentes`
--
ALTER TABLE `clinica_doentes`
  MODIFY `numdoente` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `clinica_especialidades`
--
ALTER TABLE `clinica_especialidades`
  MODIFY `id_especialidade` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `clinica_medicamentos`
--
ALTER TABLE `clinica_medicamentos`
  MODIFY `id_medicamento` int(11) NOT NULL AUTO_INCREMENT;

--
-- AUTO_INCREMENT de tabela `clinica_medicos`
--
ALTER TABLE `clinica_medicos`
  MODIFY `nummedico` int(11) NOT NULL AUTO_INCREMENT;

--
-- Restrições para despejos de tabelas
--

--
-- Limitadores para a tabela `clinica_consultas`
--
ALTER TABLE `clinica_consultas`
  ADD CONSTRAINT `fk_consulta_doente` FOREIGN KEY (`numdoente`) REFERENCES `clinica_doentes` (`numdoente`),
  ADD CONSTRAINT `fk_consulta_medico` FOREIGN KEY (`nummedico`) REFERENCES `clinica_medicos` (`nummedico`);

--
-- Limitadores para a tabela `clinica_medicos`
--
ALTER TABLE `clinica_medicos`
  ADD CONSTRAINT `fk_medico_especialidade` FOREIGN KEY (`id_especialidade`) REFERENCES `clinica_especialidades` (`id_especialidade`);

--
-- Limitadores para a tabela `clinica_receitas`
--
ALTER TABLE `clinica_receitas`
  ADD CONSTRAINT `fk_receita_consulta` FOREIGN KEY (`numconsulta`) REFERENCES `clinica_consultas` (`numconsulta`),
  ADD CONSTRAINT `fk_receita_medicamento` FOREIGN KEY (`id_medicamento`) REFERENCES `clinica_medicamentos` (`id_medicamento`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
