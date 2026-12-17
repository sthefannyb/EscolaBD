-- ============================================================================
-- PROJETO: EscolaBD - Sistema de Gestão Escolar
-- ARQUIVO: script-ddl.sql
-- DESCRIÇÃO: Criação da estrutura física do banco de dados (DDL)
-- ============================================================================

DROP DATABASE IF EXISTS EscolaBD;
CREATE DATABASE EscolaBD;
USE EscolaBD;

-- ============================================================================
-- 1. TABELAS BASE (INDEPENDENTES)
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 1.1. Tabela: responsavel (Responsável financeiro e legal do aluno)
-- ----------------------------------------------------------------------------
CREATE TABLE responsavel (
    -- Colunas
    idResponsavel INT UNSIGNED AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    CPF CHAR(11) NOT NULL,
    telefone VARCHAR(15) NOT NULL,
    email VARCHAR(100) NOT NULL,

    -- Chaves e Regras de Validação
    PRIMARY KEY (idResponsavel),
    CONSTRAINT uk_responsavel_cpf UNIQUE (CPF),
    CONSTRAINT uk_responsavel_email UNIQUE (email)
);

-- ----------------------------------------------------------------------------
-- 1.2. Tabela: professor (Corpo docente da instituição)
-- ----------------------------------------------------------------------------
CREATE TABLE professor (
    -- Colunas
    idProfessor INT UNSIGNED AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    CPF CHAR(11) NOT NULL,
    formacao VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,

    -- Chaves e Regras de Validação
    PRIMARY KEY (idProfessor),
    CONSTRAINT uk_professor_cpf UNIQUE (CPF),
    CONSTRAINT uk_professor_email UNIQUE (email)
);

-- ----------------------------------------------------------------------------
-- 1.3. Tabela: anoescolar (Séries, turmas e turnos ofertados)
-- ----------------------------------------------------------------------------
CREATE TABLE anoescolar (
    -- Colunas
    idAnoEscolar INT UNSIGNED AUTO_INCREMENT,
    serie VARCHAR(50) NOT NULL,
    turma CHAR(1) NOT NULL,
    turno VARCHAR(15) NOT NULL,
    ano_letivo INT UNSIGNED NOT NULL,

    -- Chaves e Regras de Validação
    PRIMARY KEY (idAnoEscolar),
    CONSTRAINT uk_turma_ano UNIQUE (serie, turma, turno, ano_letivo),
    CONSTRAINT chk_turno_anoescolar CHECK (turno IN ('Matutino', 'Vespertino', 'Noturno', 'Integral')),
    CONSTRAINT chk_ano_letivo CHECK (ano_letivo >= 2024)
);

-- ----------------------------------------------------------------------------
-- 1.4. Tabela: disciplina (Matriz curricular da instituição)
-- ----------------------------------------------------------------------------
CREATE TABLE disciplina (
    -- Colunas
    idDisciplina INT UNSIGNED AUTO_INCREMENT,
    nome_disciplina VARCHAR(80) NOT NULL,
    carga_horaria_anual INT UNSIGNED NOT NULL,
    descricao VARCHAR(200),

    -- Chaves e Regras de Validação
    PRIMARY KEY (idDisciplina),
    CONSTRAINT uk_nome_disciplina UNIQUE (nome_disciplina),
    CONSTRAINT chk_carga_horaria CHECK (carga_horaria_anual > 0)
);

-- ============================================================================
-- 2. TABELAS DEPENDENTES E ASSOCIATIVAS
-- ============================================================================

-- ----------------------------------------------------------------------------
-- 2.1. Tabela: aluno (Depende de responsavel)
-- ----------------------------------------------------------------------------
CREATE TABLE aluno (
    -- Colunas
    idAluno INT UNSIGNED AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    CPF CHAR(11) NOT NULL,
    data_nascimento DATE NOT NULL,
    logradouro VARCHAR(150) NOT NULL,
    numero VARCHAR(10) NOT NULL DEFAULT 'S/N',
    bairro VARCHAR(60) NOT NULL,
    cidade VARCHAR(60) NOT NULL,
    uf CHAR(2) NOT NULL,
    cep CHAR(8) NOT NULL,
    idResponsavel INT UNSIGNED NOT NULL,

    -- Chaves e Regras de Validação
    PRIMARY KEY (idAluno),
    CONSTRAINT uk_aluno_cpf UNIQUE (CPF),

    -- Chaves Estrangeiras (Relacionamentos)
    CONSTRAINT fk_aluno_responsavel 
        FOREIGN KEY (idResponsavel) REFERENCES responsavel(idResponsavel)
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);

-- ----------------------------------------------------------------------------
-- 2.2. Tabela: matricula (Depende de aluno e anoescolar)
-- ----------------------------------------------------------------------------
CREATE TABLE matricula (
    -- Colunas
    idMatricula INT UNSIGNED AUTO_INCREMENT,
    data_matricula DATE NOT NULL,
    status VARCHAR(45) NOT NULL DEFAULT 'Ativa',
    valor_anuidade DECIMAL(10, 2) NOT NULL,
    idAluno INT UNSIGNED NOT NULL,
    idAnoEscolar INT UNSIGNED NOT NULL,

    -- Chaves e Regras de Validação
    PRIMARY KEY (idMatricula),
    CONSTRAINT uk_aluno_turma UNIQUE (idAluno, idAnoEscolar),
    CONSTRAINT chk_status_matricula CHECK (status IN ('Ativa', 'Trancada', 'Cancelada', 'Concluída')),
    CONSTRAINT chk_valor_anuidade CHECK (valor_anuidade >= 0),

    -- Chaves Estrangeiras (Relacionamentos)
    CONSTRAINT fk_matricula_aluno 
        FOREIGN KEY (idAluno) REFERENCES aluno(idAluno)
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,

    CONSTRAINT fk_matricula_anoescolar 
        FOREIGN KEY (idAnoEscolar) REFERENCES anoescolar(idAnoEscolar)
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);

-- ----------------------------------------------------------------------------
-- 2.3. Tabela: mensalidade (Depende de matricula)
-- ----------------------------------------------------------------------------
CREATE TABLE mensalidade (
    -- Colunas
    idMensalidade INT UNSIGNED AUTO_INCREMENT,
    numero_parcela TINYINT UNSIGNED NOT NULL,
    valor DECIMAL(10, 2) NOT NULL,
    data_vencimento DATE NOT NULL,
    status_pagamento VARCHAR(20) NOT NULL DEFAULT 'Pendente',
    idMatricula INT UNSIGNED NOT NULL,

    -- Chaves e Regras de Validação
    PRIMARY KEY (idMensalidade),
    CONSTRAINT chk_numero_parcela CHECK (numero_parcela BETWEEN 1 AND 12),
    CONSTRAINT chk_valor_mensalidade CHECK (valor > 0),
    CONSTRAINT chk_status_pagamento CHECK (status_pagamento IN ('Pendente', 'Pago', 'Atrasado', 'Cancelado')),

    -- Chaves Estrangeiras (Relacionamentos)
    CONSTRAINT fk_mensalidade_matricula 
        FOREIGN KEY (idMatricula) REFERENCES matricula(idMatricula)
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);

-- ----------------------------------------------------------------------------
-- 2.4. Tabela: gradeturma (Tabela Associativa - Depende de anoescolar, disciplina e professor)
-- ----------------------------------------------------------------------------
CREATE TABLE gradeturma (
    -- Colunas
    idAnoEscolar INT UNSIGNED NOT NULL,
    idDisciplina INT UNSIGNED NOT NULL,
    idProfessor INT UNSIGNED NOT NULL,
    carga_horaria_semanal INT UNSIGNED NOT NULL,

    -- Chaves e Regras de Validação
    PRIMARY KEY (idAnoEscolar, idDisciplina),
    CONSTRAINT chk_carga_semanal CHECK (carga_horaria_semanal > 0),

    -- Chaves Estrangeiras (Relacionamentos)
    CONSTRAINT fk_gradeturma_anoescolar 
        FOREIGN KEY (idAnoEscolar) REFERENCES anoescolar(idAnoEscolar)
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,

    CONSTRAINT fk_gradeturma_disciplina 
        FOREIGN KEY (idDisciplina) REFERENCES disciplina(idDisciplina)
        ON DELETE RESTRICT 
        ON UPDATE CASCADE,

    CONSTRAINT fk_gradeturma_professor 
        FOREIGN KEY (idProfessor) REFERENCES professor(idProfessor)
        ON DELETE RESTRICT 
        ON UPDATE CASCADE
);