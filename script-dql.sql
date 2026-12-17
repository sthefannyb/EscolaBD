-- ============================================================================
-- PROJETO: EscolaBD - Sistema de Gestão Escolar
-- ARQUIVO: script-dql.sql
-- DESCRIÇÃO: Registra as consultas de investigação (pré-DML) e relatórios
--            gerenciais analíticos (DQL)
-- ============================================================================

-- Seleciona 'EscolaBD' como o banco ativo para execução das consultas.
USE EscolaBD;

-- ============================================================================
-- ETAPA 2 - PARTE A: INVESTIGAÇÃO PARA OS AJUSTES (UPDATES)
-- Registra as consultas prévias utilizadas para localizar os 8 registros
-- distribuídos em 4 tabelas antes de executar os comandos UPDATE no DML.
-- ============================================================================

-- 1 e 2. Localiza os responsáveis que precisam de atualização de telefone.
SELECT idResponsavel, nome, telefone, email
FROM responsavel
WHERE idResponsavel IN (1, 2);
-- Resultado encontrado:
-- | idResponsavel | nome                  | telefone    | email                    |
-- | 1             | Roberto Pereira Silva | 84999112233 | roberto.silva@email.com  |
-- | 2             | Patrícia Gomes Souza  | 84998223344 | patricia.souza@email.com |

-- 3 e 4. Localiza os alunos que precisam de atualização de bairro e número.
SELECT idAluno, nome, bairro, numero
FROM aluno
WHERE idAluno IN (1, 3);
-- Resultado encontrado:
-- | idAluno | nome                     | bairro     | numero |
-- | 1       | Lucas Gomes Silva        | Centro     | 120    |
-- | 3       | Gabriel Almeida Ferreira | Lagoa Nova | 42     |

-- 5 e 6. Localiza as matrículas que receberão percentual de desconto na Etapa 1.
SELECT idMatricula, idAluno, status, valor_anuidade, desconto_percentual
FROM matricula
WHERE idMatricula IN (1, 4);
-- Resultado encontrado:
-- | idMatricula | idAluno | status | valor_anuidade | desconto_percentual |
-- | 1           | 1       | Ativa  | 9600.00        | 0.00                |
-- | 4           | 4       | Ativa  | 10800.00       | 0.00                |

-- 7 e 8. Localiza as mensalidades que receberão data de pagamento ou observação.
SELECT idMensalidade, idMatricula, numero_parcela, status_pagamento, data_pagamento, observacao
FROM mensalidade
WHERE idMensalidade IN (1, 4);
-- Resultado encontrado:
-- | idMensalidade | idMatricula | numero_parcela | status_pagamento | data_pagamento | observacao |
-- | 1             | 1           | 1              | Pago             | NULL           | NULL       |
-- | 4             | 3           | 1              | Atrasado         | NULL           | NULL       |

-- ============================================================================
-- ETAPA 2 - PARTE B: INVESTIGAÇÃO PARA EXCLUSÃO (DELETES)
-- Registra a localização dos 3 cadastros de teste e a verificação de
-- dependências nas tabelas filhas antes da exclusão segura no script-dml.sql.
-- ============================================================================

-- 1. Localiza a disciplina de teste e verifica vínculos na tabela filha 'gradeturma'.
SELECT d.idDisciplina, d.nome_disciplina, gt.idAnoEscolar AS turma_vinculada
FROM disciplina d
LEFT JOIN gradeturma gt ON gt.idDisciplina = d.idDisciplina
WHERE d.nome_disciplina = 'Disciplina Teste Exclusao';
-- Resultado encontrado:
-- | idDisciplina | nome_disciplina           | turma_vinculada |
-- | 6            | Disciplina Teste Exclusao | NULL            |
-- Análise de impacto: sem vínculos em 'gradeturma'; exclusão segura.

-- 2. Localiza o professor de teste e verifica vínculos na tabela filha 'gradeturma'.
SELECT p.idProfessor, p.nome, p.email, gt.idDisciplina AS disciplina_vinculada
FROM professor p
LEFT JOIN gradeturma gt ON gt.idProfessor = p.idProfessor
WHERE p.email = 'professor.teste@email.com';
-- Resultado encontrado:
-- | idProfessor | nome                     | email                     | disciplina_vinculada |
-- | 6           | Professor Teste Exclusao | professor.teste@email.com | NULL                 |
-- Análise de impacto: sem vínculos em 'gradeturma'; exclusão segura.

-- 3. Localiza o responsável de teste e verifica vínculos na tabela filha 'aluno'.
SELECT r.idResponsavel, r.nome, r.email, a.idAluno AS aluno_vinculado
FROM responsavel r
LEFT JOIN aluno a ON a.idResponsavel = r.idResponsavel
WHERE r.email = 'teste.exclusao@email.com';
-- Resultado encontrado:
-- | idResponsavel | nome                       | email                    | aluno_vinculado |
-- | 6             | Responsavel Teste Exclusao | teste.exclusao@email.com | NULL            |
-- Análise de impacto: sem vínculos em 'aluno'; exclusão segura.

-- ============================================================================
-- ETAPA 3: RELATÓRIOS GERENCIAIS E ANÁLISES CRUZADAS
-- Registra as consultas analíticas para apoio à tomada de decisão após
-- o saneamento e a atualização da base.
-- ============================================================================

-- 3.1. Relatório de Cruzamento Completo (INNER JOIN + ORDER BY com 2 critérios)
-- Pergunta de negócio: Quais são as mensalidades registradas por aluno e turma,
-- ordenadas do vencimento mais recente para o mais antigo e do maior valor para o menor?
SELECT
    a.nome AS aluno,
    ae.serie,
    ae.turma,
    ae.ano_letivo,
    me.numero_parcela,
    me.valor,
    me.data_vencimento,
    me.status_pagamento
FROM mensalidade me
INNER JOIN matricula m   ON m.idMatricula = me.idMatricula
INNER JOIN aluno a       ON a.idAluno = m.idAluno
INNER JOIN anoescolar ae ON ae.idAnoEscolar = m.idAnoEscolar
ORDER BY me.data_vencimento DESC, me.valor DESC;
-- Resultado encontrado:
-- | aluno                     | serie                     | turma | ano_letivo | numero_parcela | valor  | data_vencimento | status_pagamento |
-- | Lucas Gomes Silva         | 1º Ano Ensino Médio       | A     | 2026       | 2              | 800.00 | 2026-03-10      | Pendente         |
-- | Beatriz Oliveira Costa    | 3º Ano Ensino Médio       | A     | 2026       | 1              | 900.00 | 2026-02-10      | Pago             |
-- | Gabriel Almeida Ferreira  | 2º Ano Ensino Médio       | A     | 2026       | 1              | 850.00 | 2026-02-10      | Atrasado         |
-- | Lucas Gomes Silva         | 1º Ano Ensino Médio       | A     | 2026       | 1              | 800.00 | 2026-02-10      | Pago             |
-- | Mariana Souza Santos      | 1º Ano Ensino Médio       | B     | 2026       | 1              | 800.00 | 2026-02-10      | Pago             |
-- | Pedro Henrique Nascimento | 1º Ano Ensino Médio       | A     | 2026       | 1              | 800.00 | 2026-02-10      | Pendente         |
-- | Pedro Henrique Nascimento | 9º Ano Ensino Fundamental | A     | 2025       | 12             | 700.00 | 2025-12-10      | Pago             |

-- 3.2. Relatório de Ociosidade ou Pendências (LEFT JOIN + WHERE ... IS NULL)
-- Pergunta de negócio: Quais turmas cadastradas ainda não possuem nenhum aluno
-- matriculado, ordenadas por ano letivo e série?
SELECT
    ae.idAnoEscolar,
    ae.serie,
    ae.turma,
    ae.turno,
    ae.ano_letivo
FROM anoescolar ae
LEFT JOIN matricula m ON m.idAnoEscolar = ae.idAnoEscolar
LEFT JOIN aluno a     ON a.idAluno = m.idAluno
WHERE m.idMatricula IS NULL
ORDER BY ae.ano_letivo ASC, ae.serie ASC;
-- Resultado encontrado:
-- | idAnoEscolar | serie                     | turma | turno      | ano_letivo |
-- | 5            | 9º Ano Ensino Fundamental | A     | Vespertino | 2026       |

-- 3.3. Relatório de Indicadores e Agrupamento (INNER JOIN + GROUP BY + Agregações)
-- Pergunta de negócio: Qual é a quantidade de parcelas e o valor total financeiro
-- gerado por turma e ano letivo, ordenado do maior volume financeiro para o menor?
SELECT
    ae.serie,
    ae.turma,
    ae.ano_letivo,
    COUNT(me.idMensalidade) AS total_parcelas,
    SUM(me.valor)           AS valor_total_parcelas
FROM mensalidade me
INNER JOIN matricula m   ON m.idMatricula = me.idMatricula
INNER JOIN anoescolar ae ON ae.idAnoEscolar = m.idAnoEscolar
GROUP BY ae.idAnoEscolar, ae.serie, ae.turma, ae.ano_letivo
ORDER BY valor_total_parcelas DESC;
-- Resultado encontrado:
-- | serie                     | turma | ano_letivo | total_parcelas | valor_total_parcelas |
-- | 1º Ano Ensino Médio       | A     | 2026       | 3              | 2400.00              |
-- | 3º Ano Ensino Médio       | A     | 2026       | 1              | 900.00               |
-- | 2º Ano Ensino Médio       | A     | 2026       | 1              | 850.00               |
-- | 1º Ano Ensino Médio       | B     | 2026       | 1              | 800.00               |
-- | 9º Ano Ensino Fundamental | A     | 2025       | 1              | 700.00               |


