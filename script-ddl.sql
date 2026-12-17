-- ============================================================================
-- PROJETO: EscolaBD - Sistema de Gestão Escolar
-- ARQUIVO: script-ddl.sql
-- DESCRIÇÃO: Criação e evolução da estrutura física do banco de dados (DDL)
-- ============================================================================

-- Remove o banco 'EscolaBD' se ele já existir, permitindo recriar do zero sem conflito.
DROP DATABASE IF EXISTS EscolaBD;
-- Cria um novo banco de dados vazio chamado 'EscolaBD'.
CREATE DATABASE EscolaBD;
-- Seleciona 'EscolaBD' como o banco ativo para os próximos comandos.
USE EscolaBD;

-- ============================================================================
-- 1. TABELAS BASE (INDEPENDENTES)
-- Não possuem chaves estrangeiras; servem como base para outras tabelas.
-- ============================================================================

-- Tabela que armazena os dados dos responsáveis legais e financeiros.
CREATE TABLE responsavel (
    idResponsavel INT UNSIGNED AUTO_INCREMENT, -- Chave primária numérica gerada automaticamente.
    nome VARCHAR(100) NOT NULL,               -- Nome completo obrigatório (até 100 caracteres).
    CPF CHAR(11) NOT NULL,                    -- CPF fixo de 11 dígitos obrigatório.
    telefone VARCHAR(15) NOT NULL,            -- Telefone obrigatório (até 15 caracteres).
    email VARCHAR(100) NOT NULL,              -- E-mail obrigatório (até 100 caracteres).
    PRIMARY KEY (idResponsavel),              -- Define idResponsavel como chave primária.
    CONSTRAINT uk_responsavel_cpf UNIQUE (CPF),     -- Impede dois responsáveis com o mesmo CPF.
    CONSTRAINT uk_responsavel_email UNIQUE (email)  -- Impede dois responsáveis com o mesmo e-mail.
);

-- Tabela que armazena os dados dos professores.
CREATE TABLE professor (
    idProfessor INT UNSIGNED AUTO_INCREMENT,  -- Chave primária numérica gerada automaticamente.
    nome VARCHAR(100) NOT NULL,               -- Nome do docente obrigatório.
    CPF CHAR(11) NOT NULL,                    -- CPF fixo de 11 dígitos obrigatório.
    formacao VARCHAR(100) NOT NULL,           -- Formação acadêmica obrigatória.
    email VARCHAR(100) NOT NULL,              -- E-mail institucional/pessoal obrigatório.
    PRIMARY KEY (idProfessor),              -- Define idProfessor como chave primária.
    CONSTRAINT uk_professor_cpf UNIQUE (CPF),       -- Impede CPF duplicado entre professores.
    CONSTRAINT uk_professor_email UNIQUE (email)    -- Impede e-mail duplicado entre professores.
);

-- Tabela que armazena as turmas ofertadas por série, turno e ano letivo.
CREATE TABLE anoescolar (
    idAnoEscolar INT UNSIGNED AUTO_INCREMENT, -- Chave primária da turma/ano escolar.
    serie VARCHAR(50) NOT NULL,               -- Série ou ano escolar obrigatório.
    turma CHAR(1) NOT NULL,                   -- Identificador de 1 caractere da turma (ex.: A, B).
    turno VARCHAR(15) NOT NULL,               -- Turno escolar obrigatório.
    ano_letivo INT UNSIGNED NOT NULL,         -- Ano letivo obrigatório (inteiro positivo).
    PRIMARY KEY (idAnoEscolar),               -- Define idAnoEscolar como chave primária.
    CONSTRAINT uk_turma_ano UNIQUE (serie, turma, turno, ano_letivo), -- Evita turma duplicada no mesmo período.
    CONSTRAINT chk_turno_anoescolar CHECK (turno IN ('Matutino', 'Vespertino', 'Noturno', 'Integral')), -- Restringe turnos válidos.
    CONSTRAINT chk_ano_letivo CHECK (ano_letivo >= 2024) -- Garante que o ano letivo seja a partir de 2024.
);

-- Tabela que armazena as disciplinas da grade curricular.
CREATE TABLE disciplina (
    idDisciplina INT UNSIGNED AUTO_INCREMENT, -- Chave primária da disciplina.
    nome_disciplina VARCHAR(80) NOT NULL,     -- Nome da disciplina obrigatório.
    carga_horaria_anual INT UNSIGNED NOT NULL,-- Carga horária total anual obrigatória.
    descricao VARCHAR(200),                   -- Descrição opcional da disciplina (até 200 caracteres).
    PRIMARY KEY (idDisciplina),               -- Define idDisciplina como chave primária.
    CONSTRAINT uk_nome_disciplina UNIQUE (nome_disciplina), -- Evita nomes de disciplina repetidos.
    CONSTRAINT chk_carga_horaria CHECK (carga_horaria_anual > 0) -- Impede carga horária zero ou negativa.
);

-- ============================================================================
-- 2. TABELAS DEPENDENTES E ASSOCIATIVAS
-- Possuem chaves estrangeiras (FOREIGN KEY) ligadas às tabelas base.
-- ============================================================================

-- Tabela que armazena os alunos e os liga ao seu responsável.
CREATE TABLE aluno (
    idAluno INT UNSIGNED AUTO_INCREMENT,      -- Chave primária do aluno.
    nome VARCHAR(100) NOT NULL,               -- Nome completo do aluno obrigatório.
    CPF CHAR(11) NOT NULL,                    -- CPF do aluno obrigatório (11 caracteres).
    data_nascimento DATE NOT NULL,            -- Data de nascimento obrigatória.
    logradouro VARCHAR(150) NOT NULL,         -- Rua/avenida obrigatória.
    numero VARCHAR(10) NOT NULL DEFAULT 'S/N',-- Número do endereço; usa 'S/N' se não informado.
    bairro VARCHAR(60) NOT NULL,              -- Bairro obrigatório.
    cidade VARCHAR(60) NOT NULL,              -- Cidade obrigatória.
    uf CHAR(2) NOT NULL,                      -- Estado (UF) com 2 letras obrigatório.
    cep CHAR(8) NOT NULL,                     -- CEP com 8 dígitos obrigatório.
    idResponsavel INT UNSIGNED NOT NULL,      -- Chave estrangeira que aponta para 'responsavel'.
    PRIMARY KEY (idAluno),                    -- Define idAluno como chave primária.
    CONSTRAINT uk_aluno_cpf UNIQUE (CPF),     -- Impede dois alunos com o mesmo CPF.
    CONSTRAINT fk_aluno_responsavel 
        FOREIGN KEY (idResponsavel) REFERENCES responsavel(idResponsavel)
        ON DELETE RESTRICT  -- Impede apagar um responsável se houver aluno vinculado a ele.
        ON UPDATE CASCADE   -- Atualiza idResponsavel em 'aluno' se mudar na tabela 'responsavel'.
);

-- Tabela que registra a matrícula do aluno em uma turma/ano escolar.
CREATE TABLE matricula (
    idMatricula INT UNSIGNED AUTO_INCREMENT,  -- Chave primária da matrícula.
    data_matricula DATE NOT NULL,             -- Data em que a matrícula foi efetivada.
    status VARCHAR(45) NOT NULL DEFAULT 'Ativa', -- Situação inicial da matrícula (alterada na Etapa 1).
    valor_anuidade DECIMAL(10, 2) NOT NULL,   -- Valor total da anuidade (até 10 dígitos, 2 decimais).
    idAluno INT UNSIGNED NOT NULL,            -- Chave estrangeira para 'aluno'.
    idAnoEscolar INT UNSIGNED NOT NULL,       -- Chave estrangeira para 'anoescolar'.
    PRIMARY KEY (idMatricula),                -- Define idMatricula como chave primária.
    CONSTRAINT uk_aluno_turma UNIQUE (idAluno, idAnoEscolar), -- Impede matricular o mesmo aluno 2x na mesma turma.
    CONSTRAINT chk_status_matricula CHECK (status IN ('Ativa', 'Trancada', 'Cancelada', 'Concluída')), -- Status permitidos.
    CONSTRAINT chk_valor_anuidade CHECK (valor_anuidade >= 0), -- Anuidade não pode ser negativa.
    CONSTRAINT fk_matricula_aluno 
        FOREIGN KEY (idAluno) REFERENCES aluno(idAluno)
        ON DELETE RESTRICT  -- Bloqueia exclusão de aluno que tenha matrícula.
        ON UPDATE CASCADE,  -- Propaga alteração de idAluno.
    CONSTRAINT fk_matricula_anoescolar 
        FOREIGN KEY (idAnoEscolar) REFERENCES anoescolar(idAnoEscolar)
        ON DELETE RESTRICT  -- Bloqueia exclusão de turma que tenha matrícula.
        ON UPDATE CASCADE   -- Propaga alteração de idAnoEscolar.
);

-- Tabela que armazena as parcelas das mensalidades ligadas a uma matrícula.
CREATE TABLE mensalidade (
    idMensalidade INT UNSIGNED AUTO_INCREMENT,-- Chave primária da mensalidade.
    numero_parcela TINYINT UNSIGNED NOT NULL, -- Número da parcela (1 a 12).
    valor DECIMAL(10, 2) NOT NULL,            -- Valor da parcela obrigatório.
    data_vencimento DATE NOT NULL,            -- Data de vencimento da parcela.
    status_pagamento VARCHAR(20) NOT NULL DEFAULT 'Pendente', -- Situação inicial da cobrança.
    idMatricula INT UNSIGNED NOT NULL,        -- Chave estrangeira para 'matricula'.
    PRIMARY KEY (idMensalidade),              -- Define idMensalidade como chave primária.
    CONSTRAINT chk_numero_parcela CHECK (numero_parcela BETWEEN 1 AND 12), -- Parcela deve estar entre 1 e 12.
    CONSTRAINT chk_valor_mensalidade CHECK (valor > 0), -- Valor da parcela deve ser maior que zero.
    CONSTRAINT chk_status_pagamento CHECK (status_pagamento IN ('Pendente', 'Pago', 'Atrasado', 'Cancelado')), -- Status válidos.
    CONSTRAINT fk_mensalidade_matricula 
        FOREIGN KEY (idMatricula) REFERENCES matricula(idMatricula)
        ON DELETE CASCADE   -- Se uma matrícula for excluída, suas mensalidades são apagadas junto.
        ON UPDATE CASCADE   -- Propaga alteração de idMatricula.
);

-- Tabela associativa que define qual professor dá qual disciplina em cada turma.
CREATE TABLE gradeturma (
    idAnoEscolar INT UNSIGNED NOT NULL,       -- Parte da PK composta e FK para 'anoescolar'.
    idDisciplina INT UNSIGNED NOT NULL,       -- Parte da PK composta e FK para 'disciplina'.
    idProfessor INT UNSIGNED NOT NULL,        -- FK para 'professor'.
    carga_horaria_semanal INT UNSIGNED NOT NULL, -- Aulas por semana da disciplina na turma.
    PRIMARY KEY (idAnoEscolar, idDisciplina), -- Chave primária composta: evita repetir disciplina na mesma turma.
    CONSTRAINT chk_carga_semanal CHECK (carga_horaria_semanal > 0), -- Carga semanal deve ser positiva.
    CONSTRAINT fk_gradeturma_anoescolar 
        FOREIGN KEY (idAnoEscolar) REFERENCES anoescolar(idAnoEscolar)
        ON DELETE RESTRICT  -- Impede apagar turma se houver grade cadastrada.
        ON UPDATE CASCADE,
    CONSTRAINT fk_gradeturma_disciplina 
        FOREIGN KEY (idDisciplina) REFERENCES disciplina(idDisciplina)
        ON DELETE RESTRICT  -- Impede apagar disciplina se houver grade cadastrada.
        ON UPDATE CASCADE,
    CONSTRAINT fk_gradeturma_professor 
        FOREIGN KEY (idProfessor) REFERENCES professor(idProfessor)
        ON DELETE RESTRICT  -- Impede apagar professor se ele estiver alocado na grade.
        ON UPDATE CASCADE
);

-- ============================================================================
-- ETAPA 1: EVOLUÇÃO DA ESTRUTURA DO BANCO (ALTER TABLE)
-- O que mudou: evoluímos 'matricula' e 'mensalidade' para atender novas
-- regras de negócio sem quebrar os registros já existentes.
-- ============================================================================

-- Regra de negócio 1 (matricula):
-- A secretaria passou a conceder descontos/bolsas percentuais sobre a
-- anuidade e precisou ampliar o campo status para comportar descrições mais
-- completas no fluxo administrativo.
-- O que mudou na tabela 'matricula':
-- 1) Adicionou a coluna 'desconto_percentual' (0.00 a 100.00) logo após 'valor_anuidade',
--    com DEFAULT 0.00 para que matrículas antigas fiquem sem desconto por padrão.
-- 2) Criou a restrição CHECK 'chk_desconto_percentual' para validar o intervalo de 0% a 100%.
-- 3) Alterou a coluna 'status' de VARCHAR(45) para VARCHAR(60) mantendo DEFAULT 'Ativa'.
ALTER TABLE matricula
    ADD COLUMN desconto_percentual DECIMAL(5, 2) NOT NULL DEFAULT 0.00 AFTER valor_anuidade,
    ADD CONSTRAINT chk_desconto_percentual CHECK (desconto_percentual BETWEEN 0.00 AND 100.00),
    MODIFY COLUMN status VARCHAR(60) NOT NULL DEFAULT 'Ativa';

-- Regra de negócio 2 (mensalidade):
-- O setor financeiro passou a registrar a data efetiva do pagamento e um
-- campo de observação para justificar acordos, descontos ou atrasos.
-- O que mudou na tabela 'mensalidade':
-- 1) Adicionou 'data_pagamento' (DATE, aceita NULL porque parcelas pendentes/atrasadas
--    ainda não foram pagas) logo após 'data_vencimento'.
-- 2) Adicionou 'observacao' (VARCHAR(200), aceita NULL) logo após 'status_pagamento'
--    para registrar notas de negociação, forma de pagamento ou justificativas.
ALTER TABLE mensalidade
    ADD COLUMN data_pagamento DATE NULL AFTER data_vencimento,
    ADD COLUMN observacao VARCHAR(200) NULL AFTER status_pagamento;

##DIAGRAMA RELACIONAL 
-<img largura="554" altura="655" alt="imagem" src="C:\Users\20251194010020\Pictures\Screenshots\Captura de tela 2026-12-17 082601.png"/>
