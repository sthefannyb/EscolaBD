-- ============================================================================
-- PROJETO: EscolaBD - Sistema de Gestão Escolar
-- ARQUIVO: script-dml.sql
-- DESCRIÇÃO: Povoamento inicial orientado a cenários cronológicos (DML)
-- ============================================================================

USE EscolaBD;

-- ----------------------------------------------------------------------------
-- Cenário 1 — Estruturação Pedagógica e Oferta de Turmas (Dados Base):
-- Antes do início do período de matrículas, a direção pedagógica cadastrou
-- as turmas disponíveis (incluindo a turma de 2025 para histórico escolar)
-- e a matriz curricular com as disciplinas obrigatórias e cargas horárias.
-- ----------------------------------------------------------------------------

INSERT INTO anoescolar (serie, turma, turno, ano_letivo) VALUES
('1º Ano Ensino Médio', 'A', 'Matutino', 2026),         -- id 1
('1º Ano Ensino Médio', 'B', 'Vespertino', 2026),       -- id 2
('2º Ano Ensino Médio', 'A', 'Matutino', 2026),         -- id 3
('3º Ano Ensino Médio', 'A', 'Matutino', 2026),         -- id 4
('9º Ano Ensino Fundamental', 'A', 'Vespertino', 2026), -- id 5
('9º Ano Ensino Fundamental', 'A', 'Matutino', 2025);   -- id 6

INSERT INTO disciplina (nome_disciplina, carga_horaria_anual, descricao) VALUES
('Matemática', 160, 'Álgebra, geometria plana, trigonometria e funções.'),
('Língua Portuguesa', 160, 'Gramática normativa, interpretação textual e redação.'),
('Física', 120, 'Mecânica clássica, termodinâmica e eletromagnetismo.'),
('História', 80, 'História geral e do Brasil contemporâneo.'),
('Biologia', 120, 'Citologia, genética, ecologia e fisiologia humana.');

-- ----------------------------------------------------------------------------
-- Cenário 2 — Contratação do Corpo Docente e Montagem da Grade Horária:
-- Em janeiro de 2026, cinco professores especialistas foram efetivados e
-- alocados na grade curricular das turmas abertas, definindo a carga horária
-- semanal de cada disciplina por turma.
-- ----------------------------------------------------------------------------

INSERT INTO professor (nome, CPF, formacao, email) VALUES
('Carlos Eduardo Mendes', '11122233344', 'Licenciatura em Matemática', 'carlos.mendes@escolabd.edu.br'),
('Fernanda Lima Duarte', '22233344455', 'Letras - Português e Literatura', 'fernanda.duarte@escolabd.edu.br'),
('Ricardo Alves Nogueira', '33344455566', 'Licenciatura em Física', 'ricardo.nogueira@escolabd.edu.br'),
('Juliana Castro Rocha', '44455566677', 'Licenciatura em História', 'juliana.rocha@escolabd.edu.br'),
('Marcelo Tavares Costa', '55566677788', 'Ciências Biológicas', 'marcelo.costa@escolabd.edu.br');

INSERT INTO gradeturma (idAnoEscolar, idDisciplina, idProfessor, carga_horaria_semanal) VALUES
(1, 1, 1, 4), -- 1º Ano A | Matemática | Prof. Carlos
(1, 2, 2, 4), -- 1º Ano A | Português  | Prof. Fernanda
(1, 3, 3, 3), -- 1º Ano A | Física     | Prof. Ricardo
(3, 4, 4, 2), -- 2º Ano A | História   | Prof. Juliana
(4, 5, 5, 3); -- 3º Ano A | Biologia   | Prof. Marcelo

-- ----------------------------------------------------------------------------
-- Cenário 3 — Cadastro de Responsáveis Financeiros e Discentes:
-- Durante o período de inscrições, cinco famílias compareceram à secretaria
-- para cadastrar os responsáveis financeiros e os dados pessoais e
-- residenciais de seus filhos.
-- ----------------------------------------------------------------------------

INSERT INTO responsavel (nome, CPF, telefone, email) VALUES
('Roberto Pereira Silva', '60170280399', '84999112233', 'roberto.silva@email.com'),
('Patrícia Gomes Souza', '70280390411', '84998223344', 'patricia.souza@email.com'),
('Antônio Marcos Ferreira', '80390410522', '84997334455', 'antonio.ferreira@email.com'),
('Cláudia Regina Oliveira', '90410520633', '84996445566', 'claudia.oliveira@email.com'),
('Sérgio Luiz Nascimento', '10520630744', '84995556677', 'sergio.nascimento@email.com');

INSERT INTO aluno (nome, CPF, data_nascimento, logradouro, numero, bairro, cidade, uf, cep, idResponsavel) VALUES
('Lucas Gomes Silva', '12345678901', '2011-03-14', 'Rua das Acácias', '120', 'Centro', 'Natal', 'RN', '59010000', 1),
('Mariana Souza Santos', '23456789012', '2010-07-22', 'Av. Hermes da Fonseca', '845', 'Tirol', 'Natal', 'RN', '59020000', 2),
('Gabriel Almeida Ferreira', '34567890123', '2009-11-05', 'Rua São José', '42', 'Lagoa Nova', 'Natal', 'RN', '59056000', 3),
('Beatriz Oliveira Costa', '45678901234', '2008-01-30', 'Rua Ponta Negra', '310', 'Ponta Negra', 'Natal', 'RN', '59090000', 4),
('Pedro Henrique Nascimento', '56789012345', '2011-09-18', 'Av. Ayrton Senna', '1500', 'Capim Macio', 'Natal', 'RN', '59080000', 5);

-- ----------------------------------------------------------------------------
-- Cenário 4 — Efetivação de Matrículas e Geração de Mensalidades:
-- Com os cadastros aprovados, a secretaria efetivou as matrículas dos alunos
-- (incluindo histórico de conclusão do ano anterior, trancamento e rematrícula)
-- e gerou as respectivas parcelas no módulo financeiro.
-- ----------------------------------------------------------------------------

INSERT INTO matricula (data_matricula, status, valor_anuidade, idAluno, idAnoEscolar) VALUES
('2026-01-15', 'Ativa', 9600.00, 1, 1),       -- Lucas no 1º Ano A (2026 - Ativa)
('2026-01-16', 'Ativa', 9600.00, 2, 2),       -- Mariana no 1º Ano B (2026 - Ativa)
('2026-01-18', 'Trancada', 10200.00, 3, 3),   -- Gabriel no 2º Ano A (2026 - Trancada)
('2026-01-20', 'Ativa', 10800.00, 4, 4),      -- Beatriz no 3º Ano A (2026 - Ativa)
('2025-01-15', 'Concluída', 8400.00, 5, 6),   -- Pedro concluiu o 9º Ano em 2025 (idMatricula = 5)
('2026-01-22', 'Ativa', 9600.00, 5, 1);       -- Pedro avançou para o 1º Ano A em 2026 (idMatricula = 6)

INSERT INTO mensalidade (numero_parcela, valor, data_vencimento, status_pagamento, idMatricula) VALUES
(1, 800.00, '2026-02-10', 'Pago', 1),
(2, 800.00, '2026-03-10', 'Pendente', 1),
(1, 800.00, '2026-02-10', 'Pago', 2),
(1, 850.00, '2026-02-10', 'Atrasado', 3),
(1, 900.00, '2026-02-10', 'Pago', 4),
(12, 700.00, '2025-12-10', 'Pago', 5),        -- Última parcela de 2025 quitada (Matrícula Concluída)
(1, 800.00, '2026-02-10', 'Pendente', 6);     -- Primeira parcela de 2026 (Nova Matrícula Ativa)