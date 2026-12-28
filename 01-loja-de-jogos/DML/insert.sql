-- POVOANDO TABELA JOGOS
INSERT INTO jogos
(id_jogo, titulo, genero, desenvolvedora, ano_lancamento, preco, estoque)
VALUES
(1, 'Hollow Knight', 'Metroidvania', 'Team Cherry', 2017, 46.99, 12),
(2, 'Hades', 'Roguelike', 'Supergiant Games', 2020, 73.99, 8),
(3, 'Celeste', 'Plataforma', 'Maddy Makes Games', 2018, 36.99, 15),
(4, 'Stardew Valley', 'Simulação', 'ConcernedApe', 2016, 24.99, 20),
(5, 'Dead Cells', 'Roguelike', 'Motion Twin', 2018, 47.49, 5),
(6, 'Cuphead', 'Plataforma', 'Studio MDHR', 2017, 36.99, 9),
(7, 'Grand Theft Auto VI', 'Mundo Aberto', 'RockstarGames', 2026, 549.99, 25);

INSERT INTO jogos
(id_jogo, titulo, genero, desenvolvedora, ano_lancamento, preco, estoque)
VALUES
(6, 'Red Dead Redemption 2', 'Mundo Aberto', 'RockstarGames', 2018, 259.99, 25);

-- POVOANDO TABELA CLIENTES
INSERT INTO clientes
(nome, email, cpf) 
VALUES
('João', 'joao.example@gmail.com', '15458789648'),
('Ana', 'ana.example@gmail.com', '15785219764'),
('Richard', 'richard.example@gmail.com', '34975154875');

INSERT INTO clientes
(nome, email, cpf)
VALUES
('Pedro', 'pedro.example@gmail.com', '24985475684');

-- POVOANDO TABELA PEDIDOS
INSERT INTO pedidos 
(data_pedido, valor_total, id_cliente) 
VALUES
('2026-08-22', 549.99, 3),
('2026-02-18', 259.99, 2);

INSERT INTO pedidos
(data_pedido, valor_total, id_cliente)
VALUES
('2026-08-23', 19.99, 3);

-- POVOANDO TABELA ITENS PEDIDOS
INSERT INTO itens_pedidos
(id_jogo, id_pedido, quantidade)
VALUES
(6, 1, 1),
(7, 2, 1);

INSERT INTO itens_pedidos
(id_jogo, id_pedido, quantidade)
VALUES
(4, 3, 1);