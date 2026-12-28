-- Active: 1787401215980@@127.0.0.1@3306@revenda_veiculo_bd
CREATE TABLE comprador (
    id_comprador INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome_c VARCHAR(35) NOT NULL,
    cpf_cnpj_c VARCHAR(14) NOT NULL UNIQUE,
    endereco VARCHAR(60) NOT NULL,
    cep VARCHAR(8) NOT NULL,
    uf VARCHAR(2) NOT NULL
);

CREATE TABLE vendedor (
    id_vendedor INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome_v VARCHAR(35) NOT NULL,
    cpf_cnpj_v VARCHAR(14) NOT NULL UNIQUE,
    endereco VARCHAR(60) NOT NULL,
    cep VARCHAR(8) NOT NULL,
    uf VARCHAR(2) NOT NULL
);
 
CREATE TABLE estado_veiculo (
    id_estado_veiculo INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome_estado VARCHAR(25) NOT NULL
);

CREATE TABLE marca_veiculo (
    id_marca_veiculo INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome_marca VARCHAR(20) NOT NULL
    
);

CREATE TABLE cor_veiculo (
    id_cor_veiculo INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome_cor_predominante VARCHAR(30) NOT NULL
);

CREATE TABLE situacao_veiculo (
    id_situacao_veiculo INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome_situacao VARCHAR(30) NOT NULL
);

CREATE TABLE tipo_evento (
    id_tipo_evento INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome_evento VARCHAR(25) NOT NULL
);

CREATE TABLE categoria (
    id_categoria INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome_categoria VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE tipo_veiculo (
    id_tipo_veiculo INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome_tipo VARCHAR(20) NOT NULL,
    id_categoria INT NOT NULL,

    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

CREATE TABLE modelo_veiculo (
    id_modelo_veiculo INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome_modelo VARCHAR(20) NOT NULL,
    id_marca_veiculo INT NOT NULL,

    FOREIGN KEY (id_marca_veiculo) REFERENCES marca_veiculo(id_marca_veiculo)
);

CREATE TABLE veiculos (
    id_veiculo INTEGER AUTO_INCREMENT PRIMARY KEY,
    identificador_veiculo VARCHAR(17) NOT NULL UNIQUE,
    placa VARCHAR(10) UNIQUE,
    quilometragem DECIMAL(9,2) NOT NULL DEFAULT 0,
    horas_uso DECIMAL(8,2) NOT NULL DEFAULT 0,
    ano_modelo INT NOT NULL DEFAULT 2024,

    id_estado_veiculo INT,
    id_modelo_veiculo INT NOT NULL,
    id_tipo_veiculo INT NOT NULL,
    id_cor_veiculo INT,
    id_situacao_veiculo INT NOT NULL,

    FOREIGN KEY (id_estado_veiculo) REFERENCES estado_veiculo(id_estado_veiculo),
    FOREIGN KEY (id_modelo_veiculo) REFERENCES modelo_veiculo(id_modelo_veiculo),
    FOREIGN KEY (id_tipo_veiculo) REFERENCES tipo_veiculo(id_tipo_veiculo),
    FOREIGN KEY (id_cor_veiculo) REFERENCES cor_veiculo(id_cor_veiculo),
    FOREIGN KEY (id_situacao_veiculo) REFERENCES situacao_veiculo(id_situacao_veiculo)
);

CREATE TABLE vendas (
    id_venda INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_vendedor INT NOT NULL,
    id_comprador INT NOT NULL,
    id_veiculo INT NOT NULL,
    data_venda DATE NOT NULL,
    hora_venda TIME NOT NULL,
    valor_total DECIMAL(12,2) NOT NULL,

    FOREIGN KEY (id_vendedor) REFERENCES vendedor(id_vendedor),
    FOREIGN KEY (id_comprador) REFERENCES comprador(id_comprador),
    FOREIGN KEY (id_veiculo) REFERENCES veiculos(id_veiculo)
);

CREATE TABLE pagamentos (
    id_pagamento INTEGER AUTO_INCREMENT PRIMARY KEY,
    tipo_pagamento VARCHAR(30) NOT NULL,
    id_venda INT NOT NULL,
    valor_pago DECIMAL(12,2) NOT NULL,

    FOREIGN KEY (id_venda) REFERENCES vendas(id_venda)
);

CREATE TABLE historico (
    id_historico INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_veiculo INT NOT NULL,
    data_registo DATE NOT NULL,
    descricao VARCHAR(100),
    id_tipo_evento INT NOT NULL,

    FOREIGN KEY (id_tipo_evento) REFERENCES tipo_evento(id_tipo_evento),
    FOREIGN KEY (id_veiculo) REFERENCES veiculos(id_veiculo)
);

CREATE TABLE telefone_comprador (
    id_telefone_c INTEGER AUTO_INCREMENT PRIMARY KEY,
    numero_c VARCHAR(15) NOT NULL UNIQUE,
    tipo_c VARCHAR(14) DEFAULT 'Celular',
    id_comprador INT NOT NULL,

    FOREIGN KEY (id_comprador) REFERENCES comprador(id_comprador) ON DELETE CASCADE
);

CREATE TABLE telefone_vendedor (
    id_telefone_v INTEGER AUTO_INCREMENT PRIMARY KEY,
    numero_v VARCHAR(15) NOT NULL UNIQUE,
    tipo_v VARCHAR(14) DEFAULT 'Celular',
    id_vendedor INT NOT NULL,

    FOREIGN KEY (id_vendedor) REFERENCES vendedor(id_vendedor) ON DELETE CASCADE
);
