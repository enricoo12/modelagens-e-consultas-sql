INSERT INTO comprador (nome_c, cpf_cnpj_c, endereco, cep, uf)
VALUES
('Richard', '15485978564', 'Rua das Tulipas', '30486719', 'SP'),
('João Assis', '57895462145', 'Rua Leblon', '48957648', 'RJ'),
('Caio Augusto', '46879582103', 'Rua Lauro Costa', '54986572', 'MG'),
('Caio Machado', '46297301654', 'Rua Rio de Janeiro', '46852103', 'MG'),
('Gabriel Lacerda', '46876521035', 'Rua das Pedras', '76549820', 'PR'),
('Lucas Hernandez', '16952305485', 'Rua das Flores', '01354985', 'SC'),
('Livia Lopes', '75469852015', 'Avenida Oscar', '74689520', 'GO'),
('Luísa Campos', '26549823015', 'Rua Ipanema', '35486952', 'SP');

INSERT INTO vendedor (nome_v, cpf_cnpj_v, endereco, cep, uf)
VALUES 
('Rogério Martins', '46859576581', 'Avenida Avantgarde', '54686502', 'MG'),
('Luciano Oliveira', '97854685321', 'Rua dos Pápeis', '34698520', 'SP'),
('Gabriel Machado', '16576954685', 'Avenida dos Lirios', '49759545', 'SC'),
('Roberto Justus', '16485679523', 'Rua das Margaridas', '46856795', 'RJ'),
('Flávio Junior', '75946812354', 'Avenida das Paixões', '24985624', 'SP'),
('Paulo Azevedo', '03495685214', 'Rua dos Beija-Flores', '06486578', 'MG'),
('Mateus Lince', '16859632458', 'Avenida da Música', '54685685', 'SP'),
('Cláudio César', '59864585626', 'Rua Luz Azul', '21658952', 'RJ');

INSERT INTO estado_veiculo (nome_estado)
VALUES
('Novo'),
('Excelente'),
('Bom'),
('Regular');

INSERT INTO marca_veiculo (nome_marca)
VALUES
('BMW'),
('MERCEDES-BENZ'),
('AUDI'),
('FERRARI'),
('VOLKSWAGEN'),
('FORD'),
('CHEVROLET'),
('TOYOTA'),
('NISSAN'),
('BYD'),
('HONDA'),
('VOLVO'),
('SEA RAY'),
('SUNSEEKER'),
('PRINCESS YACHTS'),
('SEA-DOO'),
('KAWASAKI'),
('BOMBARDIER'),
('AIRBUS HELICOPTERS');

INSERT INTO cor_veiculo (nome_cor_predominante)
VALUES
('Branco'),
('Preto'),
('Azul'),
('Vermelho'),
('Amarelo'),
('Verde'),
('Roxo'),
('Rosa'),
('Cinza'),
('Prata');

INSERT INTO situacao_veiculo (nome_situacao)
VALUES
('Em estoque'),
('Reservado'),
('Vendido'),
('Oficina'),
('Em Transporte');

INSERT INTO tipo_evento (nome_evento)
VALUES
('Manutenção Preventiva'),
('Troca de Óleo'),
('Laudo Cautelar/Vistoria'),
('Higienização/Detalhamento'),
('Reparo de Funilaria');

INSERT INTO categoria (nome_categoria)
VALUES
('Terrestre'),
('Aquático'),
('Aéreo');

INSERT INTO tipo_veiculo (nome_tipo, id_categoria)
VALUES
('SUV', 1),
('Moto', 1),
('Picape', 1),
('Caminhão', 1),
('Hatch', 1),
('Sedan', 1),
('Conversível', 1),
('Esportivo', 1),
('Superesportivo', 1),
('Jet Ski', 2),
('Lancha', 2),
('Iate', 2),
('Jato Executivo', 3),
('Helicóptero', 3),
('Avião Bimotor', 3);

INSERT INTO modelo_veiculo (nome_modelo, id_marca_veiculo)
VALUES
('320i', 1),
('X5', 1),
('G63', 2),
('Corolla', 8),
('F8 Tributo', 4),
('GTI SE 170', 16),
('Hilux', 8),
('AMG GT', 2),
('RS6 Avant', 3),
('Mustang', 6),
('Ranger', 6),
('M3 competition', 1),
('XC60', 12),
('Civic type r', 11),
('Vulcan S', 17),
('Princess F55', 15),
('H125(Esquilo)', 19),
('Global 7500', 18),
('S10', 7),
('GTR R35', 9),
('Jetta GLI', 5),
('Seal', 10),
('812 Superfast', 4),
('Sundancer 320', 13),
('Predator 65', 14),
('FH540', 12);

INSERT INTO veiculos (identificador_veiculo, placa, quilometragem, horas_uso, ano_modelo, id_estado_veiculo, id_modelo_veiculo, id_tipo_veiculo, id_cor_veiculo, id_situacao_veiculo)
VALUES
('WBA33AY010FK12345', 'FEP5L76', '1250.0', 0, '2021', 2, 1, 8, 9, 1),
('5UXCR6C050LP98765', 'EST7O85', '0.0', 0, '2026', 1, 2, 1, 2, 2),
('W1N4632761X234567', 'PES5Q16', '150.0', 0, '2025', 1, 3, 1, 9, 3),
('9BRBD3HE20E045678', 'RGS5A94', '25625.0', 0, '2019', 3, 4, 6, 10, 4),
('ZFF92NHE400234567', 'JDE6R18', '650.0', 0, '2023', 1, 5, 9, 4, 3), 
('YDV12345A42400000', NULL, 0, 25, '2022', 1, 6, 10, 6, 5),
('8AJBA3CD700345678', 'KDE5F86', '26750.0', 0, '2017', 3, 7, 3, 10, 4),
('WDD1903771A456789', 'AMG7T57', '15.0', 0, '2026', 1, 8, 9, 2, 3),
('WAUZZZF280N567890', 'RSA4V52', '5250.0', 0, '2024', 2, 9, 9, 2, 2),
('1FA6P8CF50R678901', 'MUS7T46', '35450.0', 0, '2020', 3, 10, 8, 4, 4),
('8AFFR22C50J789012', 'RAN6G35', '41050.0', 0, '2022', 2, 11, 3, 10, 3),
('WBS23AY030FK89012', 'BMW4M37', '1295.0', 0, '2025', 1, 12, 9, 7, 2),
('YV1UZ10C50M901234', 'XCR6A19', '3250.0', 0, '2023', 2, 13, 1, 1, 3),
('JHMFL5G400C012345', 'CIV8T49', '18050.0', 0, '2022', 3, 14, 8, 10, 5),
('JKAVN650J0A123456', 'MOT7O10', '11650.0', 0, '2019', 3, 15, 2, 4, 1),
('GB-PRNF5501A4240', NULL, 0, 260, '2024', 2, 16, 12, 2, 3),
('AH-H125-2024-0001', NULL, 0, 20, '2025', 1, 17, 14, 9, 5),
('BD-G7500-2024-001', NULL, 0, 190, '2021', 2, 18, 13, 1, 4),
('9BGKS48U0MG234567', 'SUP5R10', '45250.0', 0, '2017', 3, 19, 3, 10, 4),
('JN1AR3EF40M345678', 'GTR1R35', '2450.0', 0, '2022', 2, 20, 8, 7, 3),
('3VW5B7BU50M456789', 'JET5T44', '5520.0', 0, '2019', 2, 21, 6, 2, 5),
('LGXCE4C050P567890', 'BYD5T48', '125.0', 0, '2025', 1, 22, 6, 1, 1),
('ZFF83NHE000678901', 'FER5A51', '20.0', 0, '2026', 1, 23, 9, 4, 3),
('SERV1234K32400000', NULL, 0, 45, '2025', 1, 24, 11, 9, 5),
('GB-XSKP6501A4240', NULL, 0, 160, '2022', 2, 25, 12, 2, 3);

INSERT INTO vendas (id_vendedor, id_comprador, id_veiculo, data_venda, hora_venda, valor_total)
VALUES
(7, 2, 11, '2026-10-09', '16:29:50', 290000.00),
(2, 4, 16, '2026-10-01', '08:56:15', 18000000.00),
(1, 6, 13, '2025-09-19', '19:06:09', 420000.00),
(5, 8, 20, '2026-10-07', '15:25:54', 1200000.00),
(4, 7, 8, '2026-05-29', '14:38:16', 1500000.00),
(3, 1, 25, '2024-12-25', '22:49:35', 28000000.00),
(6, 3, 3, '2026-05-19', '09:45:46', 1950000),
(8, 5, 5, '2025-12-09', '11:58:37', 3800000.00),
(8, 8, 23, '2026-10-05', '16:49:52', 5500000.00);

INSERT INTO pagamentos (tipo_pagamento, id_venda, valor_pago)
VALUES
('Crédito', 8, 3700000.00),
('Pix', 2, 17200000.00),
('Débito', 3, 420000.00),
('Crédito', 7, 1900000.00),
('Pix', 4, 1200000.00),
('Pix', 5, 1425000.00),
('Crédito', 9, 5500000.00),
('Crédito', 6, 27500000.00),
('Pix', 1, 285000.00);

INSERT INTO historico (id_veiculo, data_registo, descricao, id_tipo_evento)
VALUES
(1, '2026-01-10', 'Vistoria cautelar de entrada e checagem de pintura.', 3),
(1, '2026-01-12', 'Higienização interna completa e polimento técnico.', 4),
(2, '2026-02-01', 'Revisão de entrega e laudo de transferência.', 3),
(3, '2026-05-10', 'Laudo cautelar aprovado sem restrições.', 3),
(3, '2026-05-15', 'Detalhamento de pintura e aplicação de vitrificação.', 4),
(4, '2026-02-18', 'Troca de óleo, substituição de filtros e alinhamento.', 2),
(5, '2025-11-20', 'Troca de óleo sintético e filtros de alta performance.', 2),
(5, '2025-11-25', 'Vistoria completa de sistemas eletrônicos e suspensão.', 3),
(6, '2026-03-05', 'Revisão de horas de uso na turbina e substituição de velas.', 1),
(7, '2026-04-12', 'Higienização completa de estofados e higienização do ar-condicionado.', 4),
(8, '2026-05-20', 'Alinhamento, balanceamento e troca de óleo de motor.', 2),
(8, '2026-05-22', 'Higienização pré-entrega para o comprador.', 4),
(9, '2026-06-01', 'Laudo cautelar para emissão de nota fiscal de venda.', 3),
(10, '2026-01-15', 'Reparo de funilaria e pintura do para-choque dianteiro.', 5),
(11, '2026-09-15', 'Reparo de funilaria no para-choque traseiro.', 5),
(11, '2026-10-02', 'Laudo cautelar para emissão de nota fiscal de venda.', 3),
(12, '2026-07-08', 'Vistoria cautelar completa para estoque.', 3),
(13, '2025-08-30', 'Troca preventiva de fluido de freio e óleo do motor.', 2),
(14, '2026-03-22', 'Higienização interna e aplicação de película de proteção solar.', 4),
(15, '2026-02-10', 'Revisão geral de suspensão, relação e troca de óleo.', 1),
(16, '2026-08-10', 'Manutenção preventiva nos motores marítimos e geradores.', 1),
(16, '2026-09-20', 'Vistoria naval e inspeção de itens de segurança.', 3),
(17, '2026-05-14', 'Inspeção de rotina de aviônica e turbina.', 1),
(18, '2026-04-02', 'Revisão técnica do sistema de pressurização e laudo aéreo.', 3),
(19, '2026-01-20', 'Troca de amortecedores e pastilhas de freio.', 1),
(20, '2026-09-28', 'Troca de óleo do câmbio de dupla embreagem e motor.', 2),
(21, '2026-03-11', 'Laudo cautelar e higienização de cabine.', 3),
(22, '2026-08-05', 'Vistoria de recepção e atualização de software de bordo.', 3),
(23, '2026-09-10', 'Vistoria cautelar e checagem do histórico de revisões.', 3),
(23, '2026-10-01', 'Higienização detalhada do interior em couro.', 4),
(24, '2026-07-19', 'Polimento de casco e revisão técnica dos motores de popa.', 4),
(25, '2024-11-15', 'Polimento de casco e revisão técnica de pré-venda.', 4);

INSERT INTO telefone_comprador (numero_c, tipo_c, id_comprador)
VALUES
('11985476210', 'Celular', 1),
('21974685210', 'Celular', 2),
('31965487210', 'Celular', 3),
('31954687210', 'Telefone-Fixo', 4), 
('41945687210', 'Celular', 5),
('47934568721', 'Celular', 6),
('62923456872', 'Telefone-Fixo', 7),
('11912345687', 'Celular', 8);

INSERT INTO telefone_vendedor (numero_v, tipo_v, id_vendedor)
VALUES
('31987654321', 'Celular', 1),
('11976543210', 'Celular', 2),
('47965432109', 'Celular', 3),
('21954321098', 'Celular', 4),
('11943210987', 'Telefone-Fixo', 5),
('31932109876', 'Celular', 6),
('11921098765', 'Celular', 7),
('21910987654', 'Telefone-Fixo', 8);