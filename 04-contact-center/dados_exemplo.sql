-- =====================================================================
--  DADOS DE EXEMPLO — Contact Center
--  Rodar DEPOIS do contact_center.sql (opcional, serve para testar).
--  Todos os nomes, CPFs e CNPJs são fictícios.
-- =====================================================================
USE contact_center;

-- ---------- Cargos ----------
INSERT INTO CARGO (nome, salario, tipo, percentual_comissao, carga_horaria, descricao) VALUES
    ('Operador de Cobrança',     1850.00, 'CLT',     2.00, 36, 'Realiza contatos ativos e receptivos com devedores'),
    ('Supervisor de Cobrança',   3900.00, 'CLT',     1.00, 44, 'Acompanha a equipe e aprova acordos especiais'),
    ('Estagiário',               1100.00, 'ESTAGIO', 0.00, 30, 'Apoio administrativo'),
    ('Analista Administrativo',  3500.00, 'CLT',     2.00, 40, 'Acompanha as atividades administrativas da empresa'),
    ('Consultor de vendas',      4000.00, 'CLT',     2.50, 38, 'Avalia as vendas e acompanha essas atividades'),
    ('Assistente Financeiro',    1200.00, 'CLT',     1.50, 28, 'Assiste na parte financeira da empresa'),
    ('Operador de Retenção',     2500.00, 'CLT',     2.00, 26, 'Focado em resolver reclamações ou reter contratos'),
    ('Operador de Backoffice',   2200.00, 'CLT',     1.50, 30, 'Faz baixa de pagamentos e trata assuntos não resolvidos durante a ligação'),
    ('Gerente de Operações',     5000.00, 'CLT',     1.00, 44, 'Acompanha toda operação, desde o estagiário até o supervisor'),
    ('Monitor de Qualidade',     2500.00, 'CLT',     1.50, 30, 'Ouve ligações gravadas e avalia se o operador seguiu conforme as diretrizes da empresa'),
    ('Instrutor de Treinamento', 3000.00, 'CLT',     1.00, 34, 'Capacita novos operadores sobre os sistemas e regras de cada credor'),
    ('Controlador de Tráfego',   2800.00, 'CLT',     1.50, 36, 'Monitora as filas de chamadas e o discador em tempo real'),
    ('Recuperador de Crédito',   2500.00, 'CLT',     2.00, 34, 'Focado em recuperar divídas antigas ou em atraso avançado'),
    ('Analista de BI',           3000.00, 'CLT',     1.50, 32, 'Monta relatórios, dashboards, visando aumentar a produtividade da empresa'),
    ('Analista de Sistemas',     2800.00,    'CLT',     1.50, 36, 'Configura filas, integrações de sistemas e parâmetros do discador');

    SELECT * FROM CARGO;

-- ---------- Funcionários ----------
INSERT INTO FUNCIONARIO (cpf_cnpj_funcionario, id_cargo, nome, data_nascimento, logradouro, numero, bairro, cidade, estado, cep, telefone, email) VALUES
    ('00000000001', 1, 'Ana Souza',         '1998-04-12', 'Rua da Bahia',       '1200', 'Centro',       'Belo Horizonte', 'MG', '30160011', '31988880001', 'ana.souza@contactcenter.com'),
    ('00000000002', 1, 'Bruno Lima',        '2000-09-03', 'Av. Afonso Pena',    '850',  'Centro',       'Belo Horizonte', 'MG', '30130002', '31988880002', 'bruno.lima@contactcenter.com'),
    ('00000000003', 2, 'Carla Mendes',      '1990-01-25', 'Rua Pernambuco',     '410',  'Funcionários', 'Belo Horizonte', 'MG', '30130150', '31988880003', 'carla.mendes@contactcenter.com'),
    ('00000000004', 10,'Lucas Silva',       '2001-05-18', 'Av. Mario Werneck',  '202',  'Buritis',      'Belo Horizonte', 'MG', '30303030', '31999999999', 'lucas.silva@contactcenter.com'),
    ('00000000005', 4, 'Rafael Costa',      '2004-09-19', 'Rua das Flores',     '45',   'Mangabeiras',  'Belo Horizonte', 'MG', '40404040', '31999999991', 'rafael.costa@contactcenter.com'),
    ('00000000006', 7, 'Thiago Ribeiro',    '2000-04-23', 'Rua Rio de Janeiro', '750',  'Centro',       'Belo Horizonte', 'MG', '50505050', '31999999992', 'thiago.ribeiro@contactcenter.com'),
    ('00000000007', 3, 'Beatriz Souza',     '2003-12-24', 'Rua dos Operários',  '42',   'Centro',       'Belo Horizonte', 'MG', '60606060', '31999999993', 'beatriz.souza@contactcenter.com'),
    ('00000000008', 6, 'Camila Carvalho',   '2006-05-04', 'Rua das Ostras',     '530',  'Buritis',      'Belo Horizonte', 'MG', '70707070', '31999999994', 'camila.carvalho@contactcenter.com'),
    ('00000000009', 5, 'Juliana Cardoso',   '2002-09-18', 'Rua das Margaridas', '105',  'Barreiro',     'Belo Horizonte', 'MG', '80808080', '31999999995', 'juliana.cardoso@contactcenter.com'),
    ('00000000010', 8, 'Bruno Nunes',       '2005-12-28', 'Rua Beija-Flor',     '49',   'Sion',         'Belo Horizonte', 'MG', '90909090', '31999999996', 'bruno.nunes@contactcenter.com'),
    ('00000000011', 9, 'Amanda Monteiro',   '2001-07-04', 'Rua do Ouro',        '109',  'Mangabeiras',  'Belo Horizonte', 'MG', '10101010', '31999999997', 'amanda.monteiro@contactcenter.com'),
    ('00000000012', 13,'Felipe Barbosa',    '1998-07-27', 'Av. Dom Pedro',      '801',  'Centro',       'Belo Horizonte', 'MG', '20202020', '31999999998', 'felipe.barbosa@contactcenter.com'),
    ('00000000013', 11,'Gabriel Lima',      '2004-09-12', 'Rua das Rosas',      '100',  'Buritis',      'Belo Horizonte', 'MG', '00000000', '31988888880', 'gabriel.lima@contactcenter.com'),
    ('00000000014', 14,'Maiara Santos',     '1997-04-18', 'Av. Afonso Pena',    '820',  'Centro',       'Belo Horizonte', 'MG', '11111111', '31988888881', 'maiara.santos@contactcenter.com'),
    ('00000000015', 12,'Larissa Gomes',     '2004-06-14', 'Rua da Liberdade',   '405',  'Mangabeiras',  'Belo Horizonte', 'MG', '22222222', '31988888882', 'larissa.gomes@contactcenter.com');

    SELECT * FROM FUNCIONARIO;

--------- Contato Alternativo Funcionario -------------
INSERT INTO CONTATO_ALTERNATIVO_FUNCIONARIO (cpf_cnpj_funcionario, tipo_contato, valor_contato, observacoes) VALUES
    ('00000000001', 'TELEFONE', '3132220001',                    'Ramal da equipe'),
    ('00000000003', 'EMAIL',    'carla.pessoal@email.com',       NULL),
    ('00000000001', 'WHATSAPP', '31988881001',                   'Contato de emergência (cônjuge)'),
    ('00000000002', 'TELEFONE', '3132220002',                    'Telefone residencial'),
    ('00000000002', 'EMAIL',    'bruno.lima.alt@email.com',      NULL),
    ('00000000003', 'TELEFONE', '31988881003',                   'Ramal supervisão'),
    ('00000000004', 'WHATSAPP', '31988881004',                   'Número secundário'),
    ('00000000005', 'EMAIL',    'rafael.costa.pessoal@email.com','E-mail pessoal'),
    ('00000000006', 'TELEFONE', '3132220006',                    'Recado com a mãe'),
    ('00000000007', 'WHATSAPP', '31988881007',                   NULL),
    ('00000000008', 'EMAIL',    'camila.fin@email.com',          'Contato fora do expediente'),
    ('00000000009', 'TELEFONE', '31988881009',                   'Contato de emergência (irmão)'),
    ('00000000010', 'WHATSAPP', '31988881010',                   'Ramal backoffice'),
    ('00000000011', 'EMAIL',    'amanda.gerencia@email.com',     NULL),
    ('00000000015', 'TELEFONE', '3132220015',                    'Ramal controle de tráfego');

    SELECT * FROM contato_alternativo_funcionario;

-- ---------- Credores ----------

INSERT INTO CREDOR (cpf_cnpj_credor, nome_razao_social, logradouro, numero, bairro, cidade, estado, cep, telefone, email) VALUES
    ('11222333000181', 'Banco Horizonte S.A.',          'Av. do Contorno',         '5000', 'Savassi',       'Belo Horizonte', 'MG', '30110100', '3130001000', 'cobranca@bancohorizonte.com'),
    ('44555666000199', 'Loja Eletro Minas Ltda.',       'Rua Curitiba',            '300',  'Centro',        'Belo Horizonte', 'MG', '30170120', '3130002000', 'financeiro@eletrominas.com'),
    ('77888999000110', 'CrediFácil Financeira S.A.',    'Av. Afonso Pena',         '1500', 'Centro',        'Belo Horizonte', 'MG', '30130005', '3130003000', 'recuperacao@credifacil.com'),
    ('22333444000155', 'Luz & Energia Minas Ltda.',     'Rua dos Aimorés',         '850',  'Funcionários',  'Belo Horizonte', 'MG', '30140070', '3130004000', 'cobranca@luzenergiaminas.com'),
    ('55666777000122', 'Vivo Telecomunicações S.A.',    'Av. Raja Gabaglia',       '2000', 'Estoril',       'Belo Horizonte', 'MG', '30350540', '3130005000', 'credito@vivotelecom.com'),
    ('88999000000133', 'Cartão Prisma Nacional Ltda.',  'Rua da Bahia',            '1200', 'Lourdes',       'Belo Horizonte', 'MG', '30160011', '3130006000', 'acordos@cartaoprisma.com'),
    ('33444555000166', 'Construtora Vale Verde S.A.',   'Av. Amazonas',            '4900', 'Nova Suíça',    'Belo Horizonte', 'MG', '30421169', '3130007000', 'financeiro@valeverdeeng.com'),
    ('66777888000177', 'Faculdade Nova Era Ltda.',      'Rua Sergipe',             '600',  'Savassi',       'Belo Horizonte', 'MG', '30130170', '3130008000', 'tesouraria@novaeraedu.com'),
    ('99000111000144', 'Seguros Proteger Brasil S.A.',  'Av. Olegário Maciel',     '1800', 'Lourdes',       'Belo Horizonte', 'MG', '30180110', '3130009000', 'cobranca@protegerbrasil.com'),
    ('12345678000190', 'Atacadão Central Ltda.',        'Av. Pedro II',            '2500', 'Carlos Prates', 'Belo Horizonte', 'MG', '30710010', '3130010000', 'faturamento@atacadaocentral.com'),
    ('23456789000101', 'Clínica Saúde Integral Ltda.',  'Rua Pernambuco',          '920',  'Funcionários',  'Belo Horizonte', 'MG', '30130150', '3130011000', 'recebiveis@saudeintegral.com'),
    ('34567890000112', 'Locadora Rota Sul Ltda.',       'Av. Cristiano Machado',   '4000', 'União',         'Belo Horizonte', 'MG', '31160380', '3130012000', 'frota@rotasullocadora.com'),
    ('45678901000123', 'Cooperativa Crédito Livre',     'Rua Gonçalves Dias',      '1400', 'Funcionários',  'Belo Horizonte', 'MG', '30140090', '3130013000', 'cobranca@creditolivrecoop.com'),
    ('56789012000134', 'Loja Casa & Conforto Ltda.',    'Av. do Contorno',         '7200', 'Gutierrez',     'Belo Horizonte', 'MG', '30110110', '3130014000', 'credito@casaconforto.com'),
    ('67890123000145', 'Internet Fibra BH Ltda.',       'Rua Tupis',               '450',  'Centro',        'Belo Horizonte', 'MG', '30190060', '3130015000', 'financeiro@fibrabh.com');

    SELECT * FROM CREDOR;

-- ---------- Devedores ----------

INSERT INTO DEVEDOR (cpf_cnpj_devedor, nome_razao_social, data_nascimento, logradouro, numero, bairro, cidade, estado, cep, telefone, email) VALUES
    ('55566677788',    'Diego Martins',             '1985-06-30', 'Rua Itambé',             '45',   'Floresta',       'Belo Horizonte', 'MG', '30150150', '31977770001', 'diego.m@email.com'),
    ('66677788899',    'Fernanda Rocha',            '1993-11-14', 'Rua Ceará',              '90',   'Santa Efigênia', 'Belo Horizonte', 'MG', '30150310', '31977770002', 'fernanda.r@email.com'),
    ('77788899000155', 'Padaria Pão Quente ME',     NULL,         'Av. Amazonas',           '2100', 'Barro Preto',    'Belo Horizonte', 'MG', '30180001', '3133330003',  'contato@paoquente.com'),
    ('11122233344',    'Lucas Ferreira da Silva',   '1990-03-12', 'Rua Pouso Alegre',       '1230', 'Floresta',       'Belo Horizonte', 'MG', '31110010', '31977770004', 'lucas.silva@email.com'),
    ('22233344455',    'Mariana Oliveira Santos',   '1988-09-25', 'Rua Padre Eustáquio',    '1850', 'Padre Eustáquio','Belo Horizonte', 'MG', '30720100', '31977770005', 'mariana.santos@email.com'),
    ('33344455566',    'Rafael Costa Almeida',      '1995-01-08', 'Av. Silva Lobo',         '740',  'Nova Granada',   'Belo Horizonte', 'MG', '30431262', '31977770006', 'rafael.almeida@email.com'),
    ('44455566677',    'Beatriz Souza Pereira',     '1979-12-03', 'Rua Rio de Janeiro',     '1100', 'Centro',         'Belo Horizonte', 'MG', '30160041', '31977770007', 'beatriz.pereira@email.com'),
    ('77788899900',    'Gabriel Rodrigues Lima',    '1998-07-19', 'Av. Portugal',           '3200', 'Santa Amélia',   'Belo Horizonte', 'MG', '31555000', '31977770008', 'gabriel.lima@email.com'),
    ('88899900011',    'Camila Carvalho Rocha',     '1983-04-27', 'Rua Grão Mogol',         '510',  'Sion',           'Belo Horizonte', 'MG', '30310010', '31977770009', 'camila.rocha@email.com'),
    ('99900011122',    'Thiago Martins Ribeiro',    '1991-08-15', 'Av. Francisco Sales',    '1420', 'Santa Efigênia', 'Belo Horizonte', 'MG', '30150221', '31977770010', 'thiago.ribeiro@email.com'),
    ('12312312312',    'Larissa Gomes Araújo',      '1996-02-21', 'Rua Platina',            '680',  'Prado',          'Belo Horizonte', 'MG', '30411131', '31977770011', 'larissa.araujo@email.com'),
    ('32132132132',    'Felipe Barbosa Melo',       '1981-10-09', 'Av. Guarapari',          '950',  'Santa Amélia',   'Belo Horizonte', 'MG', '31560300', '31977770012', 'felipe.melo@email.com'),
    ('45645645645',    'Juliana Cardoso Dias',      '1987-05-17', 'Rua Tamoios',            '820',  'Centro',         'Belo Horizonte', 'MG', '30120050', '31977770013', 'juliana.dias@email.com'),
    ('11222333000144', 'Auto Peças Horizonte Ltda', NULL,         'Av. Presidente Carlos Luz','1900','Caiçaras',      'Belo Horizonte', 'MG', '31230000', '3133330014',  'financeiro@autopecashorizonte.com'),
    ('22333444000166', 'Mercadinho Bom Preço ME',   NULL,         'Rua Jacuí',              '2750', 'Renascença',     'Belo Horizonte', 'MG', '31130220', '3133330015',  'contato@mercadinhobompreco.com');

    SELECT * FROM DEVEDOR;

---------- Contato Alternativo Devedor ----------------

INSERT INTO CONTATO_ALTERNATIVO_DEVEDOR (cpf_cnpj_devedor, tipo_contato, valor_contato, observacoes) VALUES
    ('55566677788',    'WHATSAPP', '31966660001',                    'Prefere contato após as 18h'),
    ('55566677788',    'EMAIL',    'diego.trabalho@empresa.com',     NULL),
    ('66677788899',    'TELEFONE', '3134440002',                     'Telefone da mãe'),
    ('77788899000155', 'WHATSAPP', '31966660003',                    'Falar com o gerente (Sr. Antônio)'),
    ('77788899000155', 'EMAIL',    'financeiro@paoquente.com',       'E-mail para envio de boletos'),
    ('11122233344',    'WHATSAPP', '31966660004',                    'Número secundário'),
    ('22233344455',    'EMAIL',    'mariana.oliveira88@email.com',   NULL),
    ('33344455566',    'TELEFONE', '3134440006',                     'Telefone comercial'),
    ('44455566677',    'WHATSAPP', '31966660007',                    'Atende somente mensagens, não atende ligações'),
    ('77788899900',    'TELEFONE', '3134440008',                     'Recado com o pai'),
    ('88899900011',    'EMAIL',    'camila.rocha.fin@email.com',     NULL),
    ('99900011122',    'WHATSAPP', '31966660010',                    'Contato de trabalho'),
    ('12312312312',    'TELEFONE', '3134440011',                     'Telefone residencial'),
    ('11222333000144', 'WHATSAPP', '31966660014',                    'Setor de contas a pagar'),
    ('22333444000166', 'EMAIL',    'compras@mercadinhobompreco.com', 'Enviar proposta de acordo por e-mail');

    SELECT * FROM contato_alternativo_devedor;

-- ---------- Dívidas ----------

INSERT INTO `divida` (`id_divida`, `cpf_cnpj_devedor`, `cpf_cnpj_credor`, `titulo`, `numero_documento`, `valor_original`, `data_recebimento`, `data_devolucao`, `status`) VALUES
(1, '55566677788', '11222333000181', 'Cartão de crédito em atraso', 'CC-2026-0001', 3000.00, '2026-09-01', NULL, 'EM_NEGOCIACAO'),
(2, '55566677788', '44555666000199', 'Crediário geladeira', 'CRD-77812', 1200.00, '2026-09-10', NULL, 'EM_NEGOCIACAO'),
(3, '66677788899', '11222333000181', 'Empréstimo pessoal', 'EMP-55120', 5000.00, '2026-08-15', NULL, 'ABERTA'),
(4, '77788899000155', '44555666000199', 'Compra de equipamentos', 'NF-10045', 2000.00, '2026-10-01', NULL, 'ABERTA'),
(5, '11122233344', '77888999000110', 'Crédito consignado em atraso', 'CNS-30101', 4200.00, '2026-08-20', NULL, 'ABERTA'),
(6, '22233344455', '22333444000155', 'Faturas de energia acumuladas', 'ENE-88210', 950.00, '2026-07-15', NULL, 'PARCIAL'),
(7, '33344455566', '55666777000122', 'Plano empresarial de telefonia', 'TEL-44109', 1450.00, '2026-08-01', NULL, 'ABERTA'),
(8, '44455566677', '88999000000133', 'Fatura cartão Prisma', 'PRS-90012', 2800.00, '2026-07-10', NULL, 'EM_NEGOCIACAO'),
(9, '77788899900', '33444555000166', 'Saldo devedor de obra', 'OBR-11204', 8500.00, '2026-06-25', NULL, 'ABERTA'),
(10, '88899900011', '66777888000177', 'Mensalidades de pós-graduação', 'EDU-50432', 3600.00, '2026-07-05', NULL, 'PAGA'),
(11, '99900011122', '99000111000144', 'Seguro auto parcelado', 'SEG-66780', 1900.00, '2026-08-18', NULL, 'ABERTA'),
(12, '12312312312', '12345678000190', 'Compra atacado para revenda', 'ATC-73219', 6400.00, '2026-09-05', NULL, 'PARCIAL'),
(13, '32132132132', '23456789000101', 'Tratamento odontológico', 'CLN-22901', 2300.00, '2026-06-15', '2026-09-30', 'DEVOLVIDA'),
(14, '45645645645', '34567890000112', 'Locação de veículo com avaria', 'LOC-81500', 3100.00, '2026-09-12', NULL, 'ABERTA'),
(15, '11222333000144', '45678901000123', 'Capital de giro cooperativa', 'COOP-9901', 9200.00, '2026-08-28', NULL, 'EM_NEGOCIACAO');     

-- ---------- Atribuições ----------
INSERT INTO `atribuicao_divida` (`id_atribuicao`, `id_divida`, `cpf_cnpj_funcionario`, `data_atribuicao`, `prazo_dias`, `data_limite`, `status`, `data_fim_atribuicao`) VALUES
(1, 1, '00000000001', '2026-09-02', 30, '2026-10-02', 'TRANSFERIDA', '2026-09-20'),
(2, 1, '00000000002', '2026-09-20', 30, '2026-10-20', 'ATIVA', NULL),
(3, 2, '00000000002', '2026-09-11', 30, '2026-10-11', 'ATIVA', NULL),
(4, 3, '00000000001', '2026-08-16', 45, '2026-09-30', 'ATIVA', NULL),
(5, 4, '00000000001', '2026-10-02', 30, '2026-11-01', 'ATIVA', NULL),
(6, 5, '00000000003', '2026-08-21', 30, '2026-09-20', 'ATIVA', NULL),
(7, 6, '00000000004', '2026-07-16', 30, '2026-08-15', 'ATIVA', NULL),
(8, 7, '00000000005', '2026-08-02', 30, '2026-09-01', 'ATIVA', NULL),
(9, 8, '00000000006', '2026-07-12', 45, '2026-08-26', 'ATIVA', NULL),
(10, 9, '00000000007', '2026-06-26', 60, '2026-08-25', 'ATIVA', NULL),
(11, 10, '00000000008', '2026-07-06', 30, '2026-08-05', 'CONCLUIDA', '2026-08-02'),
(12, 11, '00000000009', '2026-08-19', 30, '2026-09-18', 'ATIVA', NULL),
(13, 12, '00000000010', '2026-09-06', 45, '2026-10-21', 'ATIVA', NULL),
(14, 13, '00000000011', '2026-06-16', 30, '2026-07-16', 'CONCLUIDA', '2026-09-30'),
(15, 14, '00000000012', '2026-09-13', 30, '2026-10-13', 'ATIVA', NULL);

-- ---------- Parcelas originais (tipo 'O') ----------
INSERT INTO `parcela_divida` (`id_parcela_divida`, `id_divida`, `numero_parcela`, `tipo`, `data_vencimento`, `valor_original`, `valor_atualizado`, `status`, `juros`, `multa`, `desconto`) VALUES
(1, 1, 1, 'O', '2026-07-10', 1500.00, 1590.00, 'VENCIDA', 60.00, 30.00, 0.00),
(2, 1, 2, 'O', '2026-08-10', 1500.00, 1560.00, 'VENCIDA', 30.00, 30.00, 0.00),
(3, 2, 1, 'O', '2026-08-05', 1200.00, 1260.00, 'VENCIDA', 36.00, 24.00, 0.00),
(4, 3, 1, 'O', '2026-07-20', 2500.00, 2500.00, 'PENDENTE', 0.00, 0.00, 0.00),
(5, 3, 2, 'O', '2026-08-20', 2500.00, 2500.00, 'PENDENTE', 0.00, 0.00, 0.00),
(6, 4, 1, 'O', '2026-09-15', 1000.00, 1000.00, 'PAGA', 0.00, 0.00, 0.00),
(7, 4, 2, 'O', '2026-10-15', 1000.00, 1000.00, 'PENDENTE', 0.00, 0.00, 0.00),
(8, 5, 1, 'O', '2026-09-20', 2100.00, 2142.00, 'VENCIDA', 22.00, 20.00, 0.00),
(9, 6, 1, 'O', '2026-08-15', 950.00, 950.00, 'PARCIAL', 0.00, 0.00, 0.00),
(10, 7, 1, 'O', '2026-09-01', 1450.00, 1450.00, 'PENDENTE', 0.00, 0.00, 0.00),
(11, 8, 1, 'O', '2026-08-10', 2800.00, 2660.00, 'PENDENTE', 0.00, 0.00, 140.00),
(12, 9, 1, 'O', '2026-07-25', 4250.00, 4377.50, 'VENCIDA', 85.00, 42.50, 0.00),
(13, 10, 1, 'O', '2026-08-05', 3600.00, 3600.00, 'PAGA', 0.00, 0.00, 0.00),
(14, 11, 1, 'O', '2026-09-18', 1900.00, 1900.00, 'PENDENTE', 0.00, 0.00, 0.00),
(15, 12, 1, 'A', '2026-10-05', 3200.00, 3200.00, 'PAGA', 0.00, 0.00, 0.00);  -- id 7

-- ---------- Atendimentos ----------
INSERT INTO `atendimento_cobranca` (`id_atendimento_cobranca`, `cpf_cnpj_funcionario`, `cpf_cnpj_devedor`, `data_hora_inicio`, `data_hora_fim`, `canal`, `tipo`, `descricao`, `resultado`, `observacoes`) VALUES
(1, '00000000001', '55566677788', '2026-09-05 08:30:00', '2026-09-05 08:45:00', 'Telefone', 'ATIVO', 'Contato sobre fatura de cartao em atraso', 'Contato realizado', 'Cliente solicitou proposta'),
(2, '00000000002', '55566677788', '2026-09-12 10:00:00', '2026-09-12 10:20:00', 'WhatsApp', 'ATIVO', 'Envio de proposta para crediario', 'Proposta enviada', 'Aguardar resposta'),
(3, '00000000001', '66677788899', '2026-09-15 10:30:00', '2026-09-15 10:50:00', 'Telefone', 'ATIVO', 'Contato para tratar emprestimo em aberto', 'Em negociacao', 'Cliente pediu desconto'),
(4, '00000000003', '77788899000155', '2026-10-03 13:30:00', '2026-10-03 13:50:00', 'Email', 'ATIVO', 'Envio de cobranca referente a equipamentos', 'Email enviado', 'Enviar retorno em cinco dias'),
(5, '00000000004', '11122233344', '2026-09-02 09:00:00', '2026-09-02 09:25:00', 'Telefone', 'ATIVO', 'Contato sobre credito consignado', 'Sem acordo', 'Cliente solicitou prazo'),
(6, '00000000005', '22233344455', '2026-09-18 12:30:00', '2026-09-18 12:45:00', 'WhatsApp', 'ATIVO', 'Aviso sobre faturas de energia pendentes', 'Mensagem enviada', 'Cliente confirmou recebimento'),
(7, '00000000006', '33344455566', '2026-09-20 14:30:00', '2026-09-20 14:50:00', 'Telefone', 'ATIVO', 'Cobranca de plano empresarial de telefonia', 'Aguardando retorno', 'Solicitado contato com financeiro'),
(8, '00000000007', '44455566677', '2026-09-22 09:30:00', '2026-09-22 09:50:00', 'Presencial', 'RECEPTIVO', 'Atendimento sobre fatura de cartao', 'Acordo realizado', 'Desconto autorizado'),
(9, '00000000008', '77788899900', '2026-09-25 15:30:00', '2026-09-25 15:55:00', 'Telefone', 'ATIVO', 'Contato sobre saldo devedor de obra', 'Em analise', 'Cliente pediu revisao dos valores'),
(10, '00000000009', '88899900011', '2026-08-02 11:00:00', '2026-08-02 11:20:00', 'Email', 'ATIVO', 'Comunicado sobre mensalidades em aberto', 'Pagamento tratado', 'Quitacao informada pelo cliente'),
(11, '00000000010', '99900011122', '2026-09-19 08:30:00', '2026-09-19 08:50:00', 'WhatsApp', 'ATIVO', 'Envio de lembrete sobre seguro automotivo', 'Mensagem enviada', 'Aguardar comprovante'),
(12, '00000000011', '12312312312', '2026-09-08 14:00:00', '2026-09-08 14:25:00', 'Telefone', 'ATIVO', 'Negociacao de compra para revenda', 'Proposta enviada', 'Proposta encaminhada para aprovacao'),
(13, '00000000012', '32132132132', '2026-09-28 09:45:00', '2026-09-28 10:05:00', 'Presencial', 'RECEPTIVO', 'Atendimento sobre tratamento odontologico', 'Cancelado', 'Cliente desistiu da negociacao'),
(14, '00000000013', '45645645645', '2026-09-14 13:00:00', '2026-09-14 13:20:00', 'Telefone', 'ATIVO', 'Cobranca referente a locacao de veiculo', 'Aguardando retorno', 'Solicitados documentos'),
(15, '00000000014', '11222333000144', '2026-09-01 08:15:00', '2026-09-01 08:35:00', 'Email', 'ATIVO', 'Envio de proposta para capital de giro', 'Acordo realizado', 'Proposta aprovada');                                  -- id 3

-- Um atendimento tratando várias dívidas (N:N)
INSERT INTO `atendimento_divida` (`id_atendimento_divida`, `id_atendimento_cobranca`, `id_divida`) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10),
(11, 11, 11),
(12, 12, 12),
(13, 13, 13),
(14, 14, 14),
(15, 15, 15);

-- ---------- Negociação (agrupa as dívidas 1 e 2 do Diego) ----------
INSERT INTO `negociacao` (`id_negociacao`, `cpf_cnpj_devedor`, `cpf_cnpj_funcionario`, `motivo`, `data_negociacao`, `valor_original`, `valor_negociado`, `status`, `observacoes`) VALUES
(1, '55566677788', '00000000001', 'Atraso no pagamento do cartao', '2026-09-05 09:00:00', 3000.00, 2700.00, 'ACEITA', 'Devedor aceitou desconto e novo acordo'),
(2, '55566677788', '00000000002', 'Renegociacao do crediario', '2026-09-12 10:30:00', 1200.00, 1100.00, 'ACEITA', 'Pagamento dividido em parcelas'),
(3, '66677788899', '00000000001', 'Negociacao de emprestimo pessoal', '2026-09-15 11:00:00', 5000.00, 4500.00, 'PENDENTE', 'Aguardando confirmacao do devedor'),
(4, '77788899000155', '00000000003', 'Debito de compra de equipamentos', '2026-10-03 14:00:00', 2000.00, 1850.00, 'ACEITA', 'Acordo aceito pelo representante'),
(5, '11122233344', '00000000004', 'Renegociacao de credito consignado', '2026-09-02 09:30:00', 4200.00, 3900.00, 'PENDENTE', 'Solicitado prazo para avaliacao'),
(6, '22233344455', '00000000005', 'Negociacao de faturas de energia', '2026-09-18 13:00:00', 950.00, 900.00, 'ACEITA', 'Proposta aceita pelo cliente'),
(7, '33344455566', '00000000006', 'Debito de telefonia empresarial', '2026-09-20 15:00:00', 1450.00, 1300.00, 'PENDENTE', 'Aguardando retorno do setor financeiro'),
(8, '44455566677', '00000000007', 'Renegociacao de fatura de cartao', '2026-09-22 10:00:00', 2800.00, 2500.00, 'ACEITA', 'Desconto concedido para quitacao'),
(9, '77788899900', '00000000008', 'Negociacao de saldo devedor de obra', '2026-09-25 16:00:00', 8500.00, 8000.00, 'PENDENTE', 'Cliente solicitou revisao da proposta'),
(10, '88899900011', '00000000009', 'Regularizacao de mensalidades', '2026-08-02 11:30:00', 3600.00, 3400.00, 'ACEITA', 'Acordo registrado para pagamento'),
(11, '99900011122', '00000000010', 'Negociacao de seguro automotivo', '2026-09-19 09:00:00', 1900.00, 1750.00, 'ACEITA', 'Cliente aceitou o valor atualizado'),
(12, '12312312312', '00000000011', 'Debito de compra para revenda', '2026-09-08 14:30:00', 6400.00, 6000.00, 'PENDENTE', 'Proposta encaminhada para aprovacao'),
(13, '32132132132', '00000000012', 'Negociacao de tratamento odontologico', '2026-09-28 10:15:00', 2300.00, 2100.00, 'CANCELADA', 'Negociacao cancelada pelo solicitante'),
(14, '45645645645', '00000000013', 'Debito de locacao de veiculo', '2026-09-14 13:45:00', 3100.00, 2900.00, 'PENDENTE', 'Aguardando envio de comprovantes'),
(15, '11222333000144', '00000000014', 'Renegociacao de capital de giro', '2026-09-01 08:45:00', 9200.00, 8500.00, 'ACEITA', 'Acordo aprovado e registrado');                                                                -- id 1

INSERT INTO `negociacao_divida` (`id_negociacao_divida`, `id_negociacao`, `id_divida`) VALUES
(1, 1, 1),
(2, 2, 2),
(3, 3, 3),
(4, 4, 4),
(5, 5, 5),
(6, 6, 6),
(7, 7, 7),
(8, 8, 8),
(9, 9, 9),
(10, 10, 10),
(11, 11, 11),
(12, 12, 12),
(13, 13, 13),
(14, 14, 14),
(15, 15, 15);


-- Tipo de Pagamentos---                                                            
INSERT INTO `tipo_pagamento` (`id_tipo_pagamento`, `nome`, `descricao`) VALUES      
(1, 'PIX', 'Transferência instantânea via Pix'),                                    
(2, 'CARTAO', 'Cartão de crédito (permite parcelamento)'),                          
(3, 'BOLETO', 'Boleto bancário'),                                                   
(4, 'DEBITO', 'Pagamento via cartão de débito'),                                    
(5, 'TED', 'Transferência eletrônica disponível (TED)'),                            
(6, 'DOC', 'Documento de ordem de crédito'),                                        
(7, 'DINHEIRO', 'Pagamento em espécie no caixa ou correspondente'),                 
(8, 'CHEQUE', 'Pagamento por cheque compensado'),                                   
(9, 'TRANSFERENCIA', 'Transferência bancária entre contas'),                        
(10, 'DEPOSITO', 'Depósito bancário identificado'),                                 
(11, 'CARTEIRA_DIG', 'Pagamento via carteira digital'),                             
(12, 'LINK_PAGTO', 'Pagamento por link de cobrança online'),                        
(13, 'DEBITO_AUTO', 'Débito automático em conta'),                                  
(14, 'ESTORNO', 'Ajuste ou estorno de lançamento financeiro'),                      
(15, 'CREDITO_LOJA', 'Abatimento por crédito ou vale na loja');                     

-- ---------- Pagamentos ----------
-- Parcela 6 (R$ 1.000,00) paga em duas partes: R$ 400,00 + R$ 600,00 (exemplo do README)
INSERT INTO `pagamento` (`id_pagamento`, `id_parcela_divida`, `id_tipo_pagamento`, `valor_pago`, `data_hora_pagamento`, `descricao`, `status`, `qtd_parcelas_cartao`) VALUES
(1, 6, 1, 400.00, '2026-09-14 09:15:00', 'Primeira parte via PIX', 'CONFIRMADO', 1),
(2, 6, 2, 600.00, '2026-09-15 16:40:00', 'Restante via boleto', 'CONFIRMADO', 1),
(3, 9, 3, 500.00, '2026-08-14 10:20:00', 'Pagamento parcial energia PIX', 'CONFIRMADO', 1),
(4, 10, 4, 1450.00, '2026-09-01 14:05:00', 'Telefonia no cartão', 'PENDENTE', 2),
(5, 13, 5, 3600.00, '2026-08-02 11:30:00', 'Quitação pós-graduação via PIX', 'CONFIRMADO', 1),
(6, 15, 6, 3200.00, '2026-10-04 15:10:00', '1ª parcela acordo via boleto', 'CONFIRMADO', 1),
(7, 1, 7, 500.00, '2026-07-12 08:45:00', 'Entrada parcial cartão', 'CONFIRMADO', 1),
(8, 2, 8, 780.00, '2026-08-11 17:00:00', 'Pagamento parcial no cartão', 'CONFIRMADO', 2),
(9, 3, 9, 1260.00, '2026-08-06 13:20:00', 'Boleto crediário geladeira', 'PENDENTE', 1),
(10, 4, 10, 1000.00, '2026-07-21 09:50:00', 'Parcial empréstimo via PIX', 'CONFIRMADO', 1),
(11, 5, 11, 800.00, '2026-08-22 12:10:00', 'Parcial 2ª parcela empréstimo', 'RECUSADO', 1),
(12, 7, 12, 1000.00, '2026-10-15 18:00:00', 'Pagamento parcela 2 equipamento', 'PENDENTE', 1),
(13, 8, 13, 600.00, '2026-09-21 10:00:00', 'Abatimento consignado via PIX', 'CONFIRMADO', 1),
(14, 11, 14, 1900.00, '2026-09-18 16:25:00', 'Boleto seguro auto', 'PENDENTE', 1),
(15, 12, 15, 1500.00, '2026-07-26 11:15:00', 'Parcial obra no cartão', 'CONFIRMADO', 3);    

-- ---------- Histórico das parcelas ----------
INSERT INTO `historico_parcela` (`id_historico`, `id_parcela_divida`, `cpf_cnpj_funcionario`, `status_anterior`, `status_novo`, `data_hora_alteracao`, `observacao`) VALUES
(1, 1, NULL, 'PENDENTE', 'VENCIDA', '2026-07-11 00:00:00', 'Alteração automática por vencimento'),
(2, 2, NULL, 'PENDENTE', 'VENCIDA', '2026-08-11 00:00:00', 'Alteração automática por vencimento'),
(3, 3, NULL, 'PENDENTE', 'VENCIDA', '2026-08-06 00:00:00', 'Alteração automática por vencimento'),
(4, 6, '00000000001', 'PENDENTE', 'PARCIAL', '2026-09-14 09:16:00', 'Recebido R$ 400,00 via PIX'),
(5, 6, '00000000001', 'PARCIAL', 'PAGA', '2026-09-15 16:41:00', 'Recebido restante R$ 600,00 via boleto'),
(6, 8, NULL, 'PENDENTE', 'VENCIDA', '2026-09-21 00:00:00', 'Vencimento de parcela consignado'),
(7, 9, '00000000004', 'PENDENTE', 'PARCIAL', '2026-08-14 10:25:00', 'Pagamento parcial de R$ 500,00'),
(8, 10, '00000000005', NULL, 'PENDENTE', '2026-08-02 14:10:00', 'Parcela gerada para cobrança'),
(9, 11, '00000000006', NULL, 'PENDENTE', '2026-07-12 09:00:00', 'Parcela registrada com desconto'),
(10, 12, NULL, 'PENDENTE', 'VENCIDA', '2026-07-26 00:00:00', 'Parcela em atraso na obra'),
(11, 13, '00000000008', 'PENDENTE', 'PAGA', '2026-08-02 11:35:00', 'Quitada integralmente via PIX'),
(12, 14, '00000000009', NULL, 'PENDENTE', '2026-08-19 10:00:00', 'Parcela de seguro agendada'),
(13, 15, '00000000010', 'PENDENTE', 'PAGA', '2026-10-04 15:15:00', 'Parcela de acordo confirmada'),
(14, 4, '00000000001', NULL, 'PENDENTE', '2026-08-16 08:30:00', '1ª parcela original cadastrada'),
(15, 5, '00000000001', NULL, 'PENDENTE', '2026-08-16 08:31:00', '2ª parcela original cadastrada');
