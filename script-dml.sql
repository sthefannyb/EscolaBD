-- ============================================================================
-- PROJETO: EscolaBD - Sistema de Gestão Escolar
-- ARQUIVO: script-dml.sql
-- DESCRIÇÃO: Registra o povoamento inicial, ajustes operacionais e expurgo (DML)
-- ============================================================================

-- Seleciona 'EscolaBD' como o banco ativo para registrar todas as operações seguintes.
USE EscolaBD;

-- ----------------------------------------------------------------------------
-- Cenário 1 — Estruturação Pedagógica e Oferta de Turmas (Dados Base)
-- Registra as turmas escolares ('anoescolar') e as disciplinas ('disciplina')
-- que compõem a base acadêmica antes do início das matrículas.
-- ----------------------------------------------------------------------------

-- Registra 6 turmas na tabela 'anoescolar' (colunas: serie, turma, turno, ano_letivo),
-- gerando os identificadores idAnoEscolar de 1 a 6 automaticamente.
INSERT INTO anoescolar (serie, turma, turno, ano_letivo) VALUES
('1º Ano Ensino Médio', 'A', 'Matutino', 2026),         -- Registra a turma 1 (1º EM A, manhã, 2026)
('1º Ano Ensino Médio', 'B', 'Vespertino', 2026),       -- Registra a turma 2 (1º EM B, tarde, 2026)
('2º Ano Ensino Médio', 'A', 'Matutino', 2026),         -- Registra a turma 3 (2º EM A, manhã, 2026)
('3º Ano Ensino Médio', 'A', 'Matutino', 2026),         -- Registra a turma 4 (3º EM A, manhã, 2026)
('9º Ano Ensino Fundamental', 'A', 'Vespertino', 2026), -- Registra a turma 5 (9º EF A, tarde, 2026, sem matrícula inicial)
('9º Ano Ensino Fundamental', 'A', 'Matutino', 2025);   -- Registra a turma 6 (9º EF A, manhã, 2025, para histórico)

-- Registra 5 disciplinas obrigatórias na tabela 'disciplina'
-- (colunas: nome_disciplina, carga_horaria_anual, descricao), com idDisciplina de 1 a 5.
INSERT INTO disciplina (nome_disciplina, carga_horaria_anual, descricao) VALUES
('Matemática', 160, 'Álgebra, geometria plana, trigonometria e funções.'),          -- Registra a disciplina 1
('Língua Portuguesa', 160, 'Gramática normativa, interpretação textual e redação.'), -- Registra a disciplina 2
('Física', 120, 'Mecânica clássica, termodinâmica e eletromagnetismo.'),            -- Registra a disciplina 3
('História', 80, 'História geral e do Brasil contemporâneo.'),                       -- Registra a disciplina 4
('Biologia', 120, 'Citologia, genética, ecologia e fisiologia humana.');           -- Registra a disciplina 5

-- ----------------------------------------------------------------------------
-- Cenário 2 — Contratação do Corpo Docente e Montagem da Grade Horária
-- Registra os professores e a alocação de cada docente e carga semanal por turma.
-- ----------------------------------------------------------------------------

-- Registra 5 professores na tabela 'professor' (colunas: nome, CPF, formacao, email),
-- gerando idProfessor de 1 a 5 automaticamente.
INSERT INTO professor (nome, CPF, formacao, email) VALUES
('Carlos Eduardo Mendes', '11122233344', 'Licenciatura em Matemática', 'carlos.mendes@escolabd.edu.br'),     -- Registra o professor 1
('Fernanda Lima Duarte', '22233344455', 'Letras - Português e Literatura', 'fernanda.duarte@escolabd.edu.br'), -- Registra a professora 2
('Ricardo Alves Nogueira', '33344455566', 'Licenciatura em Física', 'ricardo.nogueira@escolabd.edu.br'),      -- Registra o professor 3
('Juliana Castro Rocha', '44455566677', 'Licenciatura em História', 'juliana.rocha@escolabd.edu.br'),        -- Registra a professora 4
('Marcelo Tavares Costa', '55566677788', 'Ciências Biológicas', 'marcelo.costa@escolabd.edu.br');          -- Registra o professor 5

-- Registra 5 vínculos na tabela associativa 'gradeturma'
-- (colunas: idAnoEscolar, idDisciplina, idProfessor, carga_horaria_semanal).
INSERT INTO gradeturma (idAnoEscolar, idDisciplina, idProfessor, carga_horaria_semanal) VALUES
(1, 1, 1, 4), -- Registra na turma 1 (2026) a disciplina 1 com o professor 1 (4 aulas/semana)
(1, 2, 2, 4), -- Registra na turma 1 (2026) a disciplina 2 com a professora 2 (4 aulas/semana)
(1, 3, 3, 3), -- Registra na turma 1 (2026) a disciplina 3 com o professor 3 (3 aulas/semana)
(3, 4, 4, 2), -- Registra na turma 3 (2026) a disciplina 4 com a professora 4 (2 aulas/semana)
(4, 5, 5, 3); -- Registra na turma 4 (2026) a disciplina 5 com o professor 5 (3 aulas/semana)

-- ----------------------------------------------------------------------------
-- Cenário 3 — Cadastro de Responsáveis Financeiros e Discentes
-- Registra os responsáveis financeiros e os alunos vinculados a cada responsável.
-- ----------------------------------------------------------------------------

-- Registra 5 responsáveis na tabela 'responsavel' (colunas: nome, CPF, telefone, email),
-- gerando idResponsavel de 1 a 5.
INSERT INTO responsavel (nome, CPF, telefone, email) VALUES
('Roberto Pereira Silva', '60170280399', '84999112233', 'roberto.silva@email.com'),         -- Registra o responsável 1
('Patrícia Gomes Souza', '70280390411', '84998223344', 'patricia.souza@email.com'),       -- Registra a responsável 2
('Antônio Marcos Ferreira', '80390410522', '84997334455', 'antonio.ferreira@email.com'), -- Registra o responsável 3
('Cláudia Regina Oliveira', '90410520633', '84996445566', 'claudia.oliveira@email.com'),  -- Registra a responsável 4
('Sérgio Luiz Nascimento', '10520630744', '84995556677', 'sergio.nascimento@email.com'); -- Registra o responsável 5

-- Registra 5 alunos na tabela 'aluno'
-- (colunas: nome, CPF, data_nascimento, logradouro, numero, bairro, cidade, uf, cep, idResponsavel).
INSERT INTO aluno (nome, CPF, data_nascimento, logradouro, numero, bairro, cidade, uf, cep, idResponsavel) VALUES
('Lucas Gomes Silva', '12345678901', '2011-03-14', 'Rua das Acácias', '120', 'Centro', 'Natal', 'RN', '59010000', 1),          -- Registra o aluno 1 (responsável 1)
('Mariana Souza Santos', '23456789012', '2010-07-22', 'Av. Hermes da Fonseca', '845', 'Tirol', 'Natal', 'RN', '59020000', 2), -- Registra a aluna 2 (responsável 2)
('Gabriel Almeida Ferreira', '34567890123', '2009-11-05', 'Rua São José', '42', 'Lagoa Nova', 'Natal', 'RN', '59056000', 3),  -- Registra o aluno 3 (responsável 3)
('Beatriz Oliveira Costa', '45678901234', '2008-01-30', 'Rua Ponta Negra', '310', 'Ponta Negra', 'Natal', 'RN', '59090000', 4), -- Registra a aluna 4 (responsável 4)
('Pedro Henrique Nascimento', '56789012345', '2011-09-18', 'Av. Ayrton Senna', '1500', 'Capim Macio', 'Natal', 'RN', '59080000', 5); -- Registra o aluno 5 (responsável 5)

-- ----------------------------------------------------------------------------
-- Cenário 4 — Efetivação de Matrículas e Geração de Mensalidades
-- Registra as matrículas dos alunos por turma/ano letivo e gera as parcelas
-- correspondentes no controle financeiro.
-- ----------------------------------------------------------------------------

-- Registra 6 matrículas na tabela 'matricula'
-- (colunas: data_matricula, status, valor_anuidade, idAluno, idAnoEscolar);
-- desconto_percentual recebe 0.00 pelo DEFAULT definido no DDL.
INSERT INTO matricula (data_matricula, status, valor_anuidade, idAluno, idAnoEscolar) VALUES
('2026-01-15', 'Ativa', 9600.00, 1, 1),     -- Registra a matrícula 1: aluno 1 na turma 1 (2026, Ativa)
('2026-01-16', 'Ativa', 9600.00, 2, 2),     -- Registra a matrícula 2: aluna 2 na turma 2 (2026, Ativa)
('2026-01-18', 'Trancada', 10200.00, 3, 3), -- Registra a matrícula 3: aluno 3 na turma 3 (2026, Trancada)
('2026-01-20', 'Ativa', 10800.00, 4, 4),    -- Registra a matrícula 4: aluna 4 na turma 4 (2026, Ativa)
('2025-01-15', 'Concluída', 8400.00, 5, 6), -- Registra a matrícula 5: aluno 5 na turma 6 (2025, Concluída)
('2026-01-22', 'Ativa', 9600.00, 5, 1);     -- Registra a matrícula 6: aluno 5 na turma 1 (2026, Ativa)

-- Registra 7 parcelas na tabela 'mensalidade'
-- (colunas: numero_parcela, valor, data_vencimento, status_pagamento, idMatricula);
-- data_pagamento e observacao iniciam como NULL até serem preenchidas na auditoria.
INSERT INTO mensalidade (numero_parcela, valor, data_vencimento, status_pagamento, idMatricula) VALUES
(1, 800.00, '2026-02-10', 'Pago', 1),     -- Registra a mensalidade 1: parcela 1 da matrícula 1 (Pago)
(2, 800.00, '2026-03-10', 'Pendente', 1), -- Registra a mensalidade 2: parcela 2 da matrícula 1 (Pendente)
(1, 800.00, '2026-02-10', 'Pago', 2),     -- Registra a mensalidade 3: parcela 1 da matrícula 2 (Pago)
(1, 850.00, '2026-02-10', 'Atrasado', 3), -- Registra a mensalidade 4: parcela 1 da matrícula 3 (Atrasado)
(1, 900.00, '2026-02-10', 'Pago', 4),     -- Registra a mensalidade 5: parcela 1 da matrícula 4 (Pago)
(12, 700.00, '2025-12-10', 'Pago', 5),    -- Registra a mensalidade 6: parcela 12 da matrícula 5 (Pago)
(1, 800.00, '2026-02-10', 'Pendente', 6); -- Registra a mensalidade 7: parcela 1 da matrícula 6 (Pendente)

-- ----------------------------------------------------------------------------
-- Cenário de Preparação — Registros Inválidos/Teste para Exclusão (Etapa 2B)
-- Registra 3 cadastros isolados (sem vínculos em tabelas filhas) para validar
-- a investigação no DQL e a exclusão segura no DELETE.
-- ----------------------------------------------------------------------------

-- Registra um responsável de teste sem alunos vinculados.
INSERT INTO responsavel (nome, CPF, telefone, email) VALUES
('Responsavel Teste Exclusao', '99988877766', '84999999999', 'teste.exclusao@email.com');

-- Registra um professor de teste sem alocação em 'gradeturma'.
INSERT INTO professor (nome, CPF, formacao, email) VALUES
('Professor Teste Exclusao', '88877766655', 'Formacao de Teste', 'professor.teste@email.com');

-- Registra uma disciplina de teste sem vínculo em 'gradeturma'.
INSERT INTO disciplina (nome_disciplina, carga_horaria_anual, descricao) VALUES
('Disciplina Teste Exclusao', 40, 'Registro de teste para exclusao na auditoria');

-- ============================================================================
-- ETAPA 2 - PARTE A: CENÁRIO X — AUDITORIA E ATUALIZAÇÃO CADASTRAL/OPERACIONAL
-- Registra a atualização de 8 registros em 4 tabelas, filtrando pela chave
-- primária confirmada previamente nas consultas de investigação do script-dql.sql.
-- ============================================================================

-- Registra o novo telefone '84999110000' para o responsável 1.
UPDATE responsavel
SET telefone = '84999110000'
WHERE idResponsavel = 1;

-- Registra o novo telefone '84998220000' para a responsável 2.
UPDATE responsavel
SET telefone = '84998220000'
WHERE idResponsavel = 2;

-- Registra o bairro 'Petrópolis' e o número '125' no endereço do aluno 1.
UPDATE aluno
SET bairro = 'Petrópolis', numero = '125'
WHERE idAluno = 1;

-- Registra o bairro 'Candelária' e o número '48' no endereço do aluno 3.
UPDATE aluno
SET bairro = 'Candelária', numero = '48'
WHERE idAluno = 3;

-- Registra 10.00% de desconto na matrícula 1 (coluna adicionada na evolução DDL).
UPDATE matricula
SET desconto_percentual = 10.00
WHERE idMatricula = 1;

-- Registra 5.00% de desconto na matrícula 4 (coluna adicionada na evolução DDL).
UPDATE matricula
SET desconto_percentual = 5.00
WHERE idMatricula = 4;

-- Registra a data de pagamento '2026-02-08' e a observação de baixa na mensalidade 1.
UPDATE mensalidade
SET data_pagamento = '2026-02-08', observacao = 'Pagamento realizado em dia via PIX'
WHERE idMensalidade = 1;

-- Registra a observação de acompanhamento financeiro na mensalidade atrasada 4.
UPDATE mensalidade
SET observacao = 'Aguardando regularizacao com a secretaria financeira'
WHERE idMensalidade = 4;

-- ============================================================================
-- ETAPA 2 - PARTE B: CENÁRIO Y — EXPURGO DE REGISTROS INVÁLIDOS (3 DELETES)
-- Remove os 3 registros de teste após confirmar no script-dql.sql que não há
-- dependências em tabelas filhas que impeçam a exclusão.
-- ============================================================================

-- Remove da tabela 'disciplina' o registro de teste identificado pelo nome.
DELETE FROM disciplina
WHERE nome_disciplina = 'Disciplina Teste Exclusao';

-- Remove da tabela 'professor' o registro de teste identificado pelo e-mail.
DELETE FROM professor
WHERE email = 'professor.teste@email.com';

-- Remove da tabela 'responsavel' o registro de teste identificado pelo e-mail.
DELETE FROM responsavel
WHERE email = 'teste.exclusao@email.com';
