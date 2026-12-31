-- Active: 1787401215980@@127.0.0.1@3306@contact_center
-- =====================================================================
--  BANCO DE DADOS — CONTACT CENTER (COBRANÇA)
--  Script de criação para MySQL / MariaDB (XAMPP + phpMyAdmin)
--
--  Como usar:
--    phpMyAdmin > aba "Importar" > escolher este arquivo > Importar
--    (ou, no terminal:  mysql -u root < contact_center.sql)
--
--  Convenções:
--    * CPF/CNPJ guardados SOMENTE com números (11 ou 14 dígitos).
--    * Valores em dinheiro: DECIMAL(12,2).
--    * Juros / multa / desconto da parcela = valores em R$ (não percentual).
--    * Motor InnoDB (necessário para chaves estrangeiras) e utf8mb4.
-- =====================================================================

DROP DATABASE IF EXISTS contact_center;
CREATE DATABASE contact_center
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;
USE contact_center;

SET FOREIGN_KEY_CHECKS = 0;

-- =====================================================================
-- 1. ESTRUTURA ORGANIZACIONAL
-- =====================================================================

CREATE TABLE CARGO (
    id_cargo             INT           NOT NULL AUTO_INCREMENT,
    nome                 VARCHAR(100)  NOT NULL,
    salario              DECIMAL(10,2) NOT NULL,
    tipo                 VARCHAR(30)   NOT NULL,                -- ex.: CLT, ESTAGIO, PJ
    percentual_comissao  DECIMAL(5,2)  NOT NULL DEFAULT 0.00,   -- ex.: 2.50 = 2,5 %
    carga_horaria        SMALLINT      NOT NULL,                -- horas por semana
    descricao            TEXT          NULL,
    CONSTRAINT pk_cargo PRIMARY KEY (id_cargo),
    CONSTRAINT uq_cargo_nome UNIQUE (nome),
    CONSTRAINT ck_cargo_salario   CHECK (salario >= 0),
    CONSTRAINT ck_cargo_comissao  CHECK (percentual_comissao BETWEEN 0 AND 100),
    CONSTRAINT ck_cargo_carga     CHECK (carga_horaria > 0)
) ENGINE=InnoDB;

CREATE TABLE FUNCIONARIO (
    cpf_cnpj_funcionario VARCHAR(14)  NOT NULL,
    id_cargo             INT          NOT NULL,
    nome                 VARCHAR(120) NOT NULL,
    data_nascimento      DATE         NOT NULL,
    logradouro           VARCHAR(150) NULL,
    numero               VARCHAR(10)  NULL,
    complemento          VARCHAR(60)  NULL,
    bairro               VARCHAR(80)  NULL,
    cidade               VARCHAR(80)  NULL,
    estado               CHAR(2)      NULL,
    cep                  CHAR(8)      NULL,
    telefone             VARCHAR(20)  NULL,
    email                VARCHAR(120) NULL,
    CONSTRAINT pk_funcionario PRIMARY KEY (cpf_cnpj_funcionario),
    CONSTRAINT fk_funcionario_cargo FOREIGN KEY (id_cargo)
        REFERENCES CARGO (id_cargo) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT ck_funcionario_doc CHECK (CHAR_LENGTH(cpf_cnpj_funcionario) IN (11, 14))
) ENGINE=InnoDB;
CREATE INDEX idx_funcionario_cargo ON FUNCIONARIO (id_cargo);

CREATE TABLE DEVEDOR (
    cpf_cnpj_devedor VARCHAR(14)  NOT NULL,
    nome_razao_social VARCHAR(150) NOT NULL,
    data_nascimento  DATE         NULL,                         -- só pessoa física
    logradouro       VARCHAR(150) NULL,
    numero           VARCHAR(10)  NULL,
    complemento      VARCHAR(60)  NULL,
    bairro           VARCHAR(80)  NULL,
    cidade           VARCHAR(80)  NULL,
    estado           CHAR(2)      NULL,
    cep              CHAR(8)      NULL,
    telefone         VARCHAR(20)  NULL,
    email            VARCHAR(120) NULL,
    CONSTRAINT pk_devedor PRIMARY KEY (cpf_cnpj_devedor),
    CONSTRAINT ck_devedor_doc CHECK (CHAR_LENGTH(cpf_cnpj_devedor) IN (11, 14))
) ENGINE=InnoDB;

CREATE TABLE CREDOR (
    cpf_cnpj_credor  VARCHAR(14)  NOT NULL,
    nome_razao_social VARCHAR(150) NOT NULL,
    logradouro       VARCHAR(150) NULL,
    numero           VARCHAR(10)  NULL,
    complemento      VARCHAR(60)  NULL,
    bairro           VARCHAR(80)  NULL,
    cidade           VARCHAR(80)  NULL,
    estado           CHAR(2)      NULL,
    cep              CHAR(8)      NULL,
    telefone         VARCHAR(20)  NULL,
    email            VARCHAR(120) NULL,
    CONSTRAINT pk_credor PRIMARY KEY (cpf_cnpj_credor),
    CONSTRAINT ck_credor_doc CHECK (CHAR_LENGTH(cpf_cnpj_credor) IN (11, 14))
) ENGINE=InnoDB;

CREATE TABLE CONTATO_ALTERNATIVO_DEVEDOR (
    id_contato_alt_devedor INT          NOT NULL AUTO_INCREMENT,
    cpf_cnpj_devedor       VARCHAR(14)  NOT NULL,
    tipo_contato           VARCHAR(30)  NOT NULL,               -- ex.: TELEFONE, EMAIL, WHATSAPP
    valor_contato          VARCHAR(150) NOT NULL,
    observacoes            TEXT         NULL,
    CONSTRAINT pk_contato_alt_devedor PRIMARY KEY (id_contato_alt_devedor),
    CONSTRAINT fk_contato_alt_devedor FOREIGN KEY (cpf_cnpj_devedor)
        REFERENCES DEVEDOR (cpf_cnpj_devedor) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE INDEX idx_contato_alt_devedor ON CONTATO_ALTERNATIVO_DEVEDOR (cpf_cnpj_devedor);

-- O README não lista as colunas desta tabela; foi espelhada da tabela do devedor.
CREATE TABLE CONTATO_ALTERNATIVO_FUNCIONARIO (
    id_contato_alt_funcionario INT         NOT NULL AUTO_INCREMENT,
    cpf_cnpj_funcionario       VARCHAR(14) NOT NULL,
    tipo_contato               VARCHAR(30)  NOT NULL,
    valor_contato              VARCHAR(150) NOT NULL,
    observacoes                TEXT         NULL,
    CONSTRAINT pk_contato_alt_funcionario PRIMARY KEY (id_contato_alt_funcionario),
    CONSTRAINT fk_contato_alt_funcionario FOREIGN KEY (cpf_cnpj_funcionario)
        REFERENCES FUNCIONARIO (cpf_cnpj_funcionario) ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;
CREATE INDEX idx_contato_alt_funcionario ON CONTATO_ALTERNATIVO_FUNCIONARIO (cpf_cnpj_funcionario);

-- =====================================================================
-- 2. CONTROLE DAS DÍVIDAS
-- =====================================================================

CREATE TABLE DIVIDA (
    id_divida         INT           NOT NULL AUTO_INCREMENT,
    cpf_cnpj_devedor  VARCHAR(14)   NOT NULL,
    cpf_cnpj_credor   VARCHAR(14)   NOT NULL,
    titulo            VARCHAR(150)  NOT NULL,
    numero_documento  VARCHAR(50)   NULL,
    valor_original    DECIMAL(12,2) NOT NULL,
    data_recebimento  DATE          NOT NULL,                   -- quando a dívida chegou à empresa
    data_devolucao    DATE          NULL,                       -- quando foi devolvida ao credor
    status            VARCHAR(20)   NOT NULL DEFAULT 'ABERTA',  -- ex.: ABERTA, EM_NEGOCIACAO, PAGA, DEVOLVIDA
    CONSTRAINT pk_divida PRIMARY KEY (id_divida),
    CONSTRAINT fk_divida_devedor FOREIGN KEY (cpf_cnpj_devedor)
        REFERENCES DEVEDOR (cpf_cnpj_devedor) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_divida_credor FOREIGN KEY (cpf_cnpj_credor)
        REFERENCES CREDOR (cpf_cnpj_credor) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT ck_divida_valor CHECK (valor_original > 0),
    CONSTRAINT ck_divida_datas CHECK (data_devolucao IS NULL OR data_devolucao >= data_recebimento)
) ENGINE=InnoDB;
CREATE INDEX idx_divida_devedor ON DIVIDA (cpf_cnpj_devedor);
CREATE INDEX idx_divida_credor  ON DIVIDA (cpf_cnpj_credor);
CREATE INDEX idx_divida_status  ON DIVIDA (status);

CREATE TABLE ATRIBUICAO_DIVIDA (
    id_atribuicao         INT         NOT NULL AUTO_INCREMENT,
    id_divida             INT         NOT NULL,
    cpf_cnpj_funcionario  VARCHAR(14) NOT NULL,
    data_atribuicao       DATE        NOT NULL,
    prazo_dias            SMALLINT    NOT NULL,
    data_limite           DATE        NOT NULL,
    status                VARCHAR(20) NOT NULL DEFAULT 'ATIVA',
    data_fim_atribuicao   DATE        NULL,
    CONSTRAINT pk_atribuicao_divida PRIMARY KEY (id_atribuicao),
    CONSTRAINT fk_atribuicao_divida FOREIGN KEY (id_divida)
        REFERENCES DIVIDA (id_divida) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_atribuicao_funcionario FOREIGN KEY (cpf_cnpj_funcionario)
        REFERENCES FUNCIONARIO (cpf_cnpj_funcionario) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT ck_atribuicao_status CHECK (status IN ('ATIVA', 'CONCLUIDA', 'TRANSFERIDA')),
    CONSTRAINT ck_atribuicao_prazo  CHECK (prazo_dias > 0),
    CONSTRAINT ck_atribuicao_datas  CHECK (data_limite >= data_atribuicao
                                           AND (data_fim_atribuicao IS NULL
                                                OR data_fim_atribuicao >= data_atribuicao))
) ENGINE=InnoDB;
CREATE INDEX idx_atribuicao_divida       ON ATRIBUICAO_DIVIDA (id_divida);
CREATE INDEX idx_atribuicao_funcionario  ON ATRIBUICAO_DIVIDA (cpf_cnpj_funcionario);

CREATE TABLE PARCELA_DIVIDA (
    id_parcela_divida  INT           NOT NULL AUTO_INCREMENT,
    id_divida          INT           NOT NULL,
    numero_parcela     SMALLINT      NOT NULL,
    tipo               CHAR(1)       NOT NULL DEFAULT 'O',      -- O = ORIGINAL, A = ACORDO
    data_vencimento    DATE          NOT NULL,
    valor_original     DECIMAL(12,2) NOT NULL,
    valor_atualizado   DECIMAL(12,2) NOT NULL,                  -- original + juros + multa - desconto
    status             VARCHAR(20)   NOT NULL DEFAULT 'PENDENTE',-- ex.: PENDENTE, PARCIAL, PAGA, VENCIDA, CANCELADA
    juros              DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    multa              DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    desconto           DECIMAL(12,2) NOT NULL DEFAULT 0.00,
    CONSTRAINT pk_parcela_divida PRIMARY KEY (id_parcela_divida),
    CONSTRAINT fk_parcela_divida FOREIGN KEY (id_divida)
        REFERENCES DIVIDA (id_divida) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT ck_parcela_tipo   CHECK (tipo IN ('O', 'A')),
    CONSTRAINT ck_parcela_numero CHECK (numero_parcela > 0),
    CONSTRAINT ck_parcela_valores CHECK (valor_original > 0 AND valor_atualizado >= 0
                                         AND juros >= 0 AND multa >= 0 AND desconto >= 0)
) ENGINE=InnoDB;
CREATE INDEX idx_parcela_divida     ON PARCELA_DIVIDA (id_divida);
CREATE INDEX idx_parcela_vencimento ON PARCELA_DIVIDA (data_vencimento);
CREATE INDEX idx_parcela_status     ON PARCELA_DIVIDA (status);

-- =====================================================================
-- 3. ATENDIMENTOS E NEGOCIAÇÕES
-- =====================================================================

CREATE TABLE ATENDIMENTO_COBRANCA (
    id_atendimento_cobranca INT          NOT NULL AUTO_INCREMENT,
    cpf_cnpj_funcionario    VARCHAR(14)  NOT NULL,
    cpf_cnpj_devedor        VARCHAR(14)  NOT NULL,
    data_hora_inicio        DATETIME     NOT NULL,
    data_hora_fim           DATETIME     NULL,
    canal                   VARCHAR(30)  NOT NULL,              -- ex.: TELEFONE, WHATSAPP, EMAIL, SMS
    tipo                    VARCHAR(10)  NOT NULL,              -- ATIVO (empresa liga) / RECEPTIVO (devedor liga)
    descricao               TEXT         NULL,
    resultado               VARCHAR(60)  NULL,                  -- ex.: PROMESSA_PAGAMENTO, SEM_CONTATO
    observacoes             TEXT         NULL,
    CONSTRAINT pk_atendimento_cobranca PRIMARY KEY (id_atendimento_cobranca),
    CONSTRAINT fk_atendimento_funcionario FOREIGN KEY (cpf_cnpj_funcionario)
        REFERENCES FUNCIONARIO (cpf_cnpj_funcionario) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_atendimento_devedor FOREIGN KEY (cpf_cnpj_devedor)
        REFERENCES DEVEDOR (cpf_cnpj_devedor) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT ck_atendimento_tipo  CHECK (tipo IN ('ATIVO', 'RECEPTIVO')),
    CONSTRAINT ck_atendimento_datas CHECK (data_hora_fim IS NULL OR data_hora_fim >= data_hora_inicio)
) ENGINE=InnoDB;
CREATE INDEX idx_atendimento_funcionario ON ATENDIMENTO_COBRANCA (cpf_cnpj_funcionario);
CREATE INDEX idx_atendimento_devedor     ON ATENDIMENTO_COBRANCA (cpf_cnpj_devedor);
CREATE INDEX idx_atendimento_inicio      ON ATENDIMENTO_COBRANCA (data_hora_inicio);

-- Associativa N:N — um atendimento pode tratar várias dívidas.
CREATE TABLE ATENDIMENTO_DIVIDA (
    id_atendimento_divida   INT NOT NULL AUTO_INCREMENT,
    id_atendimento_cobranca INT NOT NULL,
    id_divida               INT NOT NULL,
    CONSTRAINT pk_atendimento_divida PRIMARY KEY (id_atendimento_divida),
    CONSTRAINT uq_atendimento_divida UNIQUE (id_atendimento_cobranca, id_divida),
    CONSTRAINT fk_atdiv_atendimento FOREIGN KEY (id_atendimento_cobranca)
        REFERENCES ATENDIMENTO_COBRANCA (id_atendimento_cobranca) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_atdiv_divida FOREIGN KEY (id_divida)
        REFERENCES DIVIDA (id_divida) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE INDEX idx_atdiv_divida ON ATENDIMENTO_DIVIDA (id_divida);

CREATE TABLE NEGOCIACAO (
    id_negociacao         INT           NOT NULL AUTO_INCREMENT,
    cpf_cnpj_devedor      VARCHAR(14)   NOT NULL,
    cpf_cnpj_funcionario  VARCHAR(14)   NOT NULL,
    motivo                VARCHAR(255)  NULL,
    data_negociacao       DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    valor_original        DECIMAL(12,2) NOT NULL,               -- soma das dívidas negociadas
    valor_negociado       DECIMAL(12,2) NOT NULL,               -- valor combinado no acordo
    status                VARCHAR(20)   NOT NULL DEFAULT 'PENDENTE',
    observacoes           TEXT          NULL,
    CONSTRAINT pk_negociacao PRIMARY KEY (id_negociacao),
    CONSTRAINT fk_negociacao_devedor FOREIGN KEY (cpf_cnpj_devedor)
        REFERENCES DEVEDOR (cpf_cnpj_devedor) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_negociacao_funcionario FOREIGN KEY (cpf_cnpj_funcionario)
        REFERENCES FUNCIONARIO (cpf_cnpj_funcionario) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT ck_negociacao_status  CHECK (status IN ('PENDENTE', 'ACEITA', 'RECUSADA', 'CANCELADA')),
    CONSTRAINT ck_negociacao_valores CHECK (valor_original > 0 AND valor_negociado >= 0)
) ENGINE=InnoDB;
CREATE INDEX idx_negociacao_devedor     ON NEGOCIACAO (cpf_cnpj_devedor);
CREATE INDEX idx_negociacao_funcionario ON NEGOCIACAO (cpf_cnpj_funcionario);

-- Associativa N:N — quais dívidas entram em cada negociação.
CREATE TABLE NEGOCIACAO_DIVIDA (
    id_negociacao_divida INT NOT NULL AUTO_INCREMENT,
    id_negociacao        INT NOT NULL,
    id_divida            INT NOT NULL,
    CONSTRAINT pk_negociacao_divida PRIMARY KEY (id_negociacao_divida),
    CONSTRAINT uq_negociacao_divida UNIQUE (id_negociacao, id_divida),
    CONSTRAINT fk_negdiv_negociacao FOREIGN KEY (id_negociacao)
        REFERENCES NEGOCIACAO (id_negociacao) ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_negdiv_divida FOREIGN KEY (id_divida)
        REFERENCES DIVIDA (id_divida) ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE INDEX idx_negdiv_divida ON NEGOCIACAO_DIVIDA (id_divida);

-- =====================================================================
-- 4. PAGAMENTOS
-- =====================================================================

CREATE TABLE TIPO_PAGAMENTO (
    id_tipo_pagamento INT          NOT NULL AUTO_INCREMENT,
    nome              VARCHAR(40)  NOT NULL,                    -- ex.: PIX, CARTAO, BOLETO
    descricao         VARCHAR(255) NULL,
    CONSTRAINT pk_tipo_pagamento PRIMARY KEY (id_tipo_pagamento),
    CONSTRAINT uq_tipo_pagamento_nome UNIQUE (nome)
) ENGINE=InnoDB;

-- Uma parcela pode ter vários pagamentos (pagamento parcial).
-- Ex.: parcela de R$ 1.000,00 paga em dois pagamentos: R$ 400,00 + R$ 600,00.
CREATE TABLE PAGAMENTO (
    id_pagamento         INT           NOT NULL AUTO_INCREMENT,
    id_parcela_divida    INT           NOT NULL,
    id_tipo_pagamento    INT           NOT NULL,
    valor_pago           DECIMAL(12,2) NOT NULL,
    data_hora_pagamento  DATETIME      NOT NULL DEFAULT CURRENT_TIMESTAMP,
    descricao            VARCHAR(255)  NULL,
    status               VARCHAR(20)   NOT NULL DEFAULT 'PENDENTE',
    qtd_parcelas_cartao  TINYINT UNSIGNED NOT NULL DEFAULT 1,   -- só faz sentido no cartão; 1 nos demais
    CONSTRAINT pk_pagamento PRIMARY KEY (id_pagamento),
    CONSTRAINT fk_pagamento_parcela FOREIGN KEY (id_parcela_divida)
        REFERENCES PARCELA_DIVIDA (id_parcela_divida) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_pagamento_tipo FOREIGN KEY (id_tipo_pagamento)
        REFERENCES TIPO_PAGAMENTO (id_tipo_pagamento) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT ck_pagamento_status CHECK (status IN ('PENDENTE', 'CONFIRMADO', 'RECUSADO')),
    CONSTRAINT ck_pagamento_valor  CHECK (valor_pago > 0),
    CONSTRAINT ck_pagamento_qtd    CHECK (qtd_parcelas_cartao >= 1)
) ENGINE=InnoDB;
CREATE INDEX idx_pagamento_parcela ON PAGAMENTO (id_parcela_divida);
CREATE INDEX idx_pagamento_tipo    ON PAGAMENTO (id_tipo_pagamento);
CREATE INDEX idx_pagamento_data    ON PAGAMENTO (data_hora_pagamento);

-- =====================================================================
-- 5. HISTÓRICO E AUDITORIA
-- =====================================================================

CREATE TABLE HISTORICO_PARCELA (
    id_historico           INT         NOT NULL AUTO_INCREMENT,
    id_parcela_divida      INT         NOT NULL,
    cpf_cnpj_funcionario   VARCHAR(14) NULL,                    -- NULL = alteração automática do sistema
    status_anterior        VARCHAR(20) NULL,
    status_novo            VARCHAR(20) NOT NULL,
    data_hora_alteracao    DATETIME    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    observacao             VARCHAR(255) NULL,
    CONSTRAINT pk_historico_parcela PRIMARY KEY (id_historico),
    CONSTRAINT fk_historico_parcela FOREIGN KEY (id_parcela_divida)
        REFERENCES PARCELA_DIVIDA (id_parcela_divida) ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_historico_funcionario FOREIGN KEY (cpf_cnpj_funcionario)
        REFERENCES FUNCIONARIO (cpf_cnpj_funcionario) ON UPDATE CASCADE ON DELETE SET NULL
) ENGINE=InnoDB;
CREATE INDEX idx_historico_parcela     ON HISTORICO_PARCELA (id_parcela_divida);
CREATE INDEX idx_historico_funcionario ON HISTORICO_PARCELA (cpf_cnpj_funcionario);

SET FOREIGN_KEY_CHECKS = 1;
