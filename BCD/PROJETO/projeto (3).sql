
-- =========================================================
-- BANCO DE DADOS: DEVSENTERPRISES - MANUTENÇÃO INDUSTRIAL
-- =========================================================

CREATE DATABASE IF NOT EXISTS `Devsenterprises_Manutenção_Industrial`;

USE `Devsenterprises_Manutenção_Industrial`;


-- =========================================================
-- 1. DDL - CRIAÇÃO DAS TABELAS
-- =========================================================

-- TABELA SETOR

CREATE TABLE setor (
    id_setor INT AUTO_INCREMENT PRIMARY KEY,
    taxa_rendimento INT,
    capacidade_setor INT NOT NULL,
    mural_aviso VARCHAR(120),
    funcao_setor VARCHAR(120) NOT NULL,
    turno VARCHAR(20) NOT NULL DEFAULT 'DIURNO',
    CHECK (turno IN ('NOTURNO', 'INTEGRAL', 'DIURNO'))
);


-- TABELA FORNECEDOR

CREATE TABLE fornecedor (
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    cnpj VARCHAR(14) NOT NULL UNIQUE,
    cpf_fornecedor VARCHAR(14) NOT NULL UNIQUE,
    email_fornecedor VARCHAR(120),
    nome_fornecedor VARCHAR(60) NOT NULL,
    cidade_fornecedor VARCHAR(30)
);


-- TABELA MAQUINA

CREATE TABLE maquina (
    id_maquina INT AUTO_INCREMENT PRIMARY KEY,
    nome_maquina VARCHAR(60) NOT NULL,
    numero_maquina INT NOT NULL UNIQUE,
    ultima_manutencao DATE,
    status_maquina VARCHAR(50) NOT NULL DEFAULT 'OPERANDO',
    horas_uso INT,
    id_setor INT NOT NULL,
    id_fornecedor INT NOT NULL,

    CHECK (status_maquina IN ('OPERANDO', 'EM MANUTENCAO', 'PARADA')),

    FOREIGN KEY (id_setor) REFERENCES setor(id_setor),
    FOREIGN KEY (id_fornecedor) REFERENCES fornecedor(id_fornecedor)
);


-- TABELA TECNICO

CREATE TABLE tecnico (
    id_tecnico INT AUTO_INCREMENT PRIMARY KEY,
    nome_tecnico VARCHAR(60) NOT NULL,
    telefone_tecnico VARCHAR(20) NOT NULL,
    email_tecnico VARCHAR(120) UNIQUE,
    funcao_tecnico VARCHAR(70) NOT NULL,
    cpf_tecnico VARCHAR(14) NOT NULL UNIQUE,
    id_setor INT NOT NULL,

    FOREIGN KEY (id_setor) REFERENCES setor(id_setor)
);


-- TABELA REQUISITANTE

CREATE TABLE requisitante (
    id_requisitante INT AUTO_INCREMENT PRIMARY KEY,
    nome_requisitante VARCHAR(60) NOT NULL,
    email_requisitante VARCHAR(120) UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    funcao_requisitante VARCHAR(70) NOT NULL,
    id_setor INT NOT NULL,

    FOREIGN KEY (id_setor) REFERENCES setor(id_setor)
);


-- TABELA SERVICO

CREATE TABLE servico (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    status_servico VARCHAR(20) NOT NULL DEFAULT 'ABERTO',
    prioridade_servico VARCHAR(20) NOT NULL DEFAULT 'BAIXA',
    possui_risco BOOLEAN NOT NULL DEFAULT TRUE,
    descricao_serivco VARCHAR(255) NOT NULL,
    data_servico DATETIME DEFAULT CURRENT_TIMESTAMP,
    id_setor INT NOT NULL,
    id_requisitante INT NOT NULL,
    id_tecnico INT NOT NULL,
    id_maquina INT NOT NULL,

    CHECK (status_servico IN ('ABERTO', 'FECHADO', 'ATRASADO')),
    CHECK (prioridade_servico IN ('BAIXA', 'MEDIA', 'ALTA')),

    FOREIGN KEY (id_setor) REFERENCES setor(id_setor),
    FOREIGN KEY (id_requisitante) REFERENCES requisitante(id_requisitante),
    FOREIGN KEY (id_tecnico) REFERENCES tecnico(id_tecnico),
    FOREIGN KEY (id_maquina) REFERENCES maquina(id_maquina)
);


-- =========================================================
-- 2. DML - INSERT INTO
-- INSERÇÃO DE 10 REGISTROS EM CADA TABELA
-- =========================================================


-- INSERTS SETOR

INSERT INTO setor
(taxa_rendimento, capacidade_setor, mural_aviso, funcao_setor, turno)
VALUES
(90, 30, 'Verificar equipamentos', 'Produção', 'DIURNO'),
(85, 20, 'Manutenção preventiva', 'Manutenção', 'INTEGRAL'),
(95, 40, 'Controle de qualidade', 'Qualidade', 'DIURNO'),
(80, 25, 'Controle de estoque', 'Almoxarifado', 'NOTURNO'),
(88, 15, 'Inspeção de segurança', 'Segurança', 'DIURNO'),
(92, 35, 'Controle de processos', 'Operações', 'INTEGRAL'),
(87, 20, 'Revisão elétrica', 'Elétrica', 'DIURNO'),
(91, 18, 'Revisão mecânica', 'Mecânica', 'NOTURNO'),
(89, 22, 'Planejamento industrial', 'Planejamento', 'DIURNO'),
(94, 28, 'Supervisão geral', 'Supervisão', 'INTEGRAL');


-- INSERTS FORNECEDOR

INSERT INTO fornecedor
(cnpj, cpf_fornecedor, email_fornecedor, nome_fornecedor, cidade_fornecedor)
VALUES
('12345678000101', '12345678901', 'contato@metalforte.com', 'Metal Forte', 'São Paulo'),
('23456789000102', '23456789012', 'vendas@maqtec.com', 'MaqTec', 'Campinas'),
('34567890000103', '34567890123', 'contato@industrialbr.com', 'Industrial BR', 'Santos'),
('45678901000104', '45678901234', 'vendas@tecnopecas.com', 'Tecno Peças', 'Sorocaba'),
('56789012000105', '56789012345', 'contato@eletromaq.com', 'EletroMaq', 'Jundiaí'),
('67890123000106', '67890123456', 'vendas@fortemaquinas.com', 'Forte Máquinas', 'São Paulo'),
('78901234000107', '78901234567', 'contato@usinagempro.com', 'Usinagem Pro', 'Guarulhos'),
('89012345000108', '89012345678', 'vendas@automatec.com', 'Automatec', 'Campinas'),
('90123456000109', '90123456789', 'contato@pecasul.com', 'Peçasul', 'Santos'),
('01234567000110', '01234567890', 'vendas@equipmax.com', 'EquipMax', 'Sorocaba');


-- INSERTS MAQUINA

INSERT INTO maquina
(nome_maquina, numero_maquina, ultima_manutencao, status_maquina, horas_uso, id_setor, id_fornecedor)
VALUES
('Torno CNC', 1001, '2026-01-10', 'OPERANDO', 1200, 1, 1),
('Fresadora Industrial', 1002, '2026-02-15', 'EM MANUTENCAO', 950, 2, 2),
('Prensa Hidráulica', 1003, '2026-03-20', 'OPERANDO', 1800, 1, 3),
('Esteira Transportadora', 1004, '2026-01-25', 'PARADA', 2100, 4, 4),
('Compressor de Ar', 1005, '2026-04-05', 'OPERANDO', 800, 2, 5),
('Máquina de Solda', 1006, '2026-02-28', 'OPERANDO', 650, 7, 6),
('Centro de Usinagem', 1007, '2026-03-12', 'EM MANUTENCAO', 1500, 8, 7),
('Robô Industrial', 1008, '2026-04-18', 'OPERANDO', 2300, 6, 8),
('Caldeira Industrial', 1009, '2026-01-30', 'PARADA', 3000, 5, 9),
('Gerador Elétrico', 1010, '2026-03-08', 'OPERANDO', 1100, 7, 10);


-- INSERTS TECNICO

INSERT INTO tecnico
(nome_tecnico, telefone_tecnico, email_tecnico, funcao_tecnico, cpf_tecnico, id_setor)
VALUES
('Carlos Almeida', '11987654321', 'carlos@empresa.com', 'Mecânico', '11111111111', 2),
('Marcos Santos', '11987654322', 'marcos@empresa.com', 'Eletricista', '22222222222', 7),
('João Oliveira', '11987654323', 'joao@empresa.com', 'Técnico CNC', '33333333333', 8),
('Pedro Costa', '11987654324', 'pedro@empresa.com', 'Soldador', '44444444444', 1),
('Lucas Ferreira', '11987654325', 'lucas@empresa.com', 'Mecânico', '55555555555', 2),
('Rafael Souza', '11987654326', 'rafael@empresa.com', 'Eletricista', '66666666666', 7),
('André Lima', '11987654327', 'andre@empresa.com', 'Automação', '77777777777', 6),
('Bruno Martins', '11987654328', 'bruno@empresa.com', 'Operador', '88888888888', 1),
('Felipe Rocha', '11987654329', 'felipe@empresa.com', 'Técnico Industrial', '99999999999', 8),
('Ricardo Alves', '11987654330', 'ricardo@empresa.com', 'Supervisor Técnico', '00000000000', 10);


-- INSERTS REQUISITANTE

INSERT INTO requisitante
(nome_requisitante, email_requisitante, telefone, cpf, funcao_requisitante, id_setor)
VALUES
('Ana Paula', 'ana@empresa.com', '11990000001', '10101010101', 'Supervisora', 1),
('Roberto Mendes', 'roberto@empresa.com', '11990000002', '20202020202', 'Operador', 1),
('Juliana Ribeiro', 'juliana@empresa.com', '11990000003', '30303030303', 'Analista', 3),
('Eduardo Gomes', 'eduardo@empresa.com', '11990000004', '40404040404', 'Almoxarife', 4),
('Patrícia Lima', 'patricia@empresa.com', '11990000005', '50505050505', 'Técnica', 2),
('Fernando Dias', 'fernando@empresa.com', '11990000006', '60606060606', 'Eletricista', 7),
('Camila Nunes', 'camila@empresa.com', '11990000007', '70707070707', 'Supervisora', 6),
('Gustavo Freitas', 'gustavo@empresa.com', '11990000008', '80808080808', 'Operador', 8),
('Letícia Castro', 'leticia@empresa.com', '11990000009', '90909090909', 'Inspetora', 5),
('Thiago Moreira', 'thiago@empresa.com', '11990000010', '01010101010', 'Coordenador', 10);


-- INSERTS SERVICO

INSERT INTO servico
(status_servico, prioridade_servico, possui_risco, descricao_serivco, data_servico,
 id_setor, id_requisitante, id_tecnico, id_maquina)
VALUES
('ABERTO', 'ALTA', TRUE, 'Falha no sistema hidráulico', '2026-05-01 08:30:00', 1, 1, 1, 3),
('FECHADO', 'MEDIA', FALSE, 'Troca de componente elétrico', '2026-05-02 09:00:00', 7, 2, 2, 6),
('ATRASADO', 'ALTA', TRUE, 'Reparo no sistema de transporte', '2026-05-03 10:15:00', 4, 4, 5, 4),
('FECHADO', 'BAIXA', FALSE, 'Lubrificação preventiva', '2026-05-04 11:00:00', 2, 5, 1, 2),
('ABERTO', 'MEDIA', TRUE, 'Ajuste no torno CNC', '2026-05-05 13:30:00', 1, 2, 3, 1),
('FECHADO', 'ALTA', FALSE, 'Revisão do robô industrial', '2026-05-06 14:00:00', 6, 7, 7, 8),
('ATRASADO', 'MEDIA', TRUE, 'Inspeção da caldeira', '2026-05-07 15:20:00', 5, 9, 9, 9),
('ABERTO', 'BAIXA', FALSE, 'Verificação do compressor', '2026-05-08 16:00:00', 2, 5, 5, 5),
('FECHADO', 'MEDIA', FALSE, 'Manutenção do gerador', '2026-05-09 08:45:00', 7, 6, 6, 10),
('ABERTO', 'ALTA', TRUE, 'Reparo no centro de usinagem', '2026-05-10 09:30:00', 8, 8, 3, 7);


-- =========================================================
-- 3. UPDATE - ATUALIZAÇÃO DE DADOS
-- =========================================================

UPDATE setor
SET taxa_rendimento = 20
WHERE id_setor = 1;

UPDATE fornecedor
SET nome_fornecedor = 'Justin Bieber'
WHERE id_fornecedor = 1;

UPDATE maquina
SET status_maquina = 'OPERANDO'
WHERE id_maquina = 3;

UPDATE servico
SET status_servico = 'FECHADO'
WHERE id_servico = 1;


-- =========================================================
-- 4. DELETE - EXCLUSÃO DE DADOS
-- =========================================================

DELETE FROM servico
WHERE id_servico = 10;


-- =========================================================
-- 5. DQL - CONSULTAS
-- =========================================================

-- CONSULTA 1:
-- Máquinas cadastradas, seus setores e fornecedores.

SELECT
    M.nome_maquina AS MAQUINA,
    M.numero_maquina AS NUMERO,
    M.status_maquina AS STATUS,
    SE.funcao_setor AS SETOR,
    F.nome_fornecedor AS FORNECEDOR
FROM maquina AS M
    INNER JOIN setor AS SE ON M.id_setor = SE.id_setor
    INNER JOIN fornecedor AS F ON M.id_fornecedor = F.id_fornecedor
ORDER BY M.nome_maquina;


-- CONSULTA 2:
-- Serviços, status, prioridades, técnicos e máquinas envolvidas.

SELECT
    S.id_servico,
    S.descricao_serivco,
    S.status_servico,
    S.prioridade_servico,
    S.data_servico,
    R.nome_requisitante,
    T.nome_tecnico,
    M.nome_maquina,
    SE.funcao_setor
FROM servico AS S
    INNER JOIN requisitante AS R ON S.id_requisitante = R.id_requisitante
    INNER JOIN tecnico AS T ON S.id_tecnico = T.id_tecnico
    INNER JOIN maquina AS M ON S.id_maquina = M.id_maquina
    INNER JOIN setor AS SE ON S.id_setor = SE.id_setor
WHERE
    S.status_servico IN ('ABERTO', 'ATRASADO')
ORDER BY S.data_servico;


-- CONSULTA 3:
-- Quantidade de serviços por status.

SELECT
    status_servico,
    COUNT(*) AS quantidade_servicos
FROM servico
GROUP BY status_servico
ORDER BY quantidade_servicos DESC;


-- =========================================================
-- 6. PARTE E - DESAFIO GERENCIAL
-- =========================================================

-- 21. Informe quantos serviços FINALIZADOS cada requisitante
-- realizou e ordene do maior número para o menor.

SELECT
    R.nome_requisitante AS REQUISITANTE,
    COUNT(S.id_servico) AS QTDE_SERVICOS
FROM requisitante AS R
    INNER JOIN servico AS S ON S.id_requisitante = R.id_requisitante
WHERE
    S.status_servico = 'FECHADO'
GROUP BY
    R.id_requisitante,
    R.nome_requisitante
ORDER BY QTDE_SERVICOS DESC;


-- 22. Mostre a quantidade de máquinas cadastradas em cada setor.

SELECT
    SE.funcao_setor AS SETOR,
    COUNT(M.id_maquina) AS QTDE_MAQUINAS
FROM setor AS SE
    INNER JOIN maquina AS M ON M.id_setor = SE.id_setor
GROUP BY
    SE.id_setor,
    SE.funcao_setor
ORDER BY QTDE_MAQUINAS DESC;


-- =========================================================
-- 7. TCL - TRANSAÇÃO COM COMMIT
-- =========================================================

START TRANSACTION;

INSERT INTO servico
(status_servico, prioridade_servico, possui_risco, descricao_serivco,
 id_setor, id_requisitante, id_tecnico, id_maquina)
VALUES
('ABERTO', 'MEDIA', TRUE, 'Manutenção preventiva da máquina A',
 1, 1, 1, 1);

-- Verificar o serviço cadastrado.

SELECT *
FROM servico
ORDER BY id_servico DESC
LIMIT 1;

-- Confirmar a transação.

COMMIT;


-- =========================================================
-- 8. TCL - TESTE COM ROLLBACK
-- =========================================================

START TRANSACTION;

INSERT INTO servico
(status_servico, prioridade_servico, possui_risco, descricao_serivco,
 id_setor, id_requisitante, id_tecnico, id_maquina)
VALUES
('ABERTO', 'BAIXA', FALSE, 'TESTE DE CANCELAMENTO',
 1, 1, 1, 1);

-- Cancelar a operação.

ROLLBACK;

-- Verificar se o registro de teste não foi salvo.

SELECT *
FROM servico
WHERE descricao_serivco = 'TESTE DE CANCELAMENTO';


-- =========================================================
-- 9. INDEX - CRIAÇÃO DE ÍNDICE
-- =========================================================

CREATE INDEX idx_servico_consulta
ON servico (
    status_servico,
    id_tecnico,
    id_requisitante,
    id_maquina
);

-- Visualizar os índices da tabela.

SHOW INDEX FROM servico;


-- =========================================================
-- 10. EXPLAIN - ANÁLISE DE CONSULTA
-- =========================================================

EXPLAIN
SELECT
    S.id_servico,
    S.status_servico,
    T.nome_tecnico,
    R.nome_requisitante,
    M.nome_maquina
FROM servico AS S
    INNER JOIN tecnico AS T ON S.id_tecnico = T.id_tecnico
    INNER JOIN requisitante AS R ON S.id_requisitante = R.id_requisitante
    INNER JOIN maquina AS M ON S.id_maquina = M.id_maquina
WHERE
    S.status_servico = 'ABERTO';


-- =========================================================
-- 11. VISUALIZAÇÃO FINAL DAS TABELAS
-- =========================================================

SELECT * FROM setor;

SELECT * FROM fornecedor;

SELECT * FROM maquina;

SELECT * FROM tecnico;

SELECT * FROM requisitante;

SELECT * FROM servico;
