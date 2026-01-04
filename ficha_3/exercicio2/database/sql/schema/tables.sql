-- database/sql/schema/tables.sql

USE f3_ex2_aeroporto;

-- =========================
-- Tabela de Especialidades
-- =========================
CREATE TABLE clinica_especialidades (
    id_especialidade INT AUTO_INCREMENT PRIMARY KEY,
    especialidade VARCHAR(50) NOT NULL
);

-- =================
-- Tabela de Médicos
-- =================
CREATE TABLE clinica_medicos (
    nummedico INT AUTO_INCREMENT PRIMARY KEY,
    nomemedico VARCHAR(50) NOT NULL,
    morada VARCHAR(50),
    telefone VARCHAR(15),
    vencimento INT,
    id_especialidade INT,
    CONSTRAINT fk_medico_especialidade
        FOREIGN KEY (id_especialidade)
        REFERENCES clinica_especialidades(id_especialidade)
);

-- =================
-- Tabela de Doentes
-- =================
CREATE TABLE clinica_doentes (
    numdoente INT AUTO_INCREMENT PRIMARY KEY,
    nomedoente VARCHAR(50) NOT NULL,
    morada VARCHAR(50),
    telefone VARCHAR(15),
    email VARCHAR(50),
    idade INT
);

-- ==================
-- Tabela de Consultas
-- ==================
CREATE TABLE clinica_consultas (
    numconsulta INT AUTO_INCREMENT PRIMARY KEY,
    numdoente INT NOT NULL,
    nummedico INT NOT NULL,
    dataconsulta DATE,
    CONSTRAINT fk_consulta_doente
        FOREIGN KEY (numdoente)
        REFERENCES clinica_doentes(numdoente),
    CONSTRAINT fk_consulta_medico
        FOREIGN KEY (nummedico)
        REFERENCES clinica_medicos(nummedico)
);

-- ====================
-- Tabela de Medicamentos
-- ====================
CREATE TABLE clinica_medicamentos (
    id_medicamento INT AUTO_INCREMENT PRIMARY KEY,
    nomemedicamento VARCHAR(50) NOT NULL
);

-- =================
-- Tabela de Receitas
-- =================
CREATE TABLE clinica_receitas (
    numconsulta INT,
    id_medicamento INT,
    quantidade INT,
    descricao VARCHAR(50),
    PRIMARY KEY (numconsulta, id_medicamento),
    CONSTRAINT fk_receita_consulta
        FOREIGN KEY (numconsulta)
        REFERENCES clinica_consultas(numconsulta),
    CONSTRAINT fk_receita_medicamento
        FOREIGN KEY (id_medicamento)
        REFERENCES clinica_medicamentos(id_medicamento)
);
