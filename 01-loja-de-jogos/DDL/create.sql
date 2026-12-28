-- Active: 1787401215980@@127.0.0.1@3306@atividadebd
-- TABELA DE JOGOS
CREATE TABLE jogos (
    id_jogo INTEGER PRIMARY KEY,
    titulo VARCHAR(150) NOT NULL,
    genero VARCHAR(50),
    desenvolvedora VARCHAR(100),
    ano_lancamento INTEGER,
    preco DECIMAL(10,2),
    estoque INTEGER DEFAULT 0
);

-- TABELA DE CLIENTES
CREATE TABLE clientes (
    id_cliente INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(30) NOT NULL,
    email VARCHAR(50) UNIQUE,
    cpf VARCHAR(11) NOT NULL UNIQUE
);

--TABELA DE PEDIDOS
CREATE TABLE pedidos (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    data_pedido DATE NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    id_cliente INT NOT NULL,
    FOREIGN KEY (id_cliente) REFERENCES clientes(id_cliente)
);

--TABELA DE ITENS PEDIDOS
CREATE TABLE itens_pedidos (
    id_item INTEGER AUTO_INCREMENT PRIMARY KEY,
    quantidade INTEGER DEFAULT 1,
    id_pedido INTEGER NOT NULL,
    id_jogo INTEGER NOT NULL,
    FOREIGN KEY (id_pedido) REFERENCES pedidos(id_pedido),
    FOREIGN KEY (id_jogo) REFERENCES jogos(id_jogo)
);