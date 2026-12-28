INSERT INTO participantes (id_participante, nome, nickname, email)
VALUES
(1, 'Ana Souza', 'AnaStorm', 'ana@example.com'),
(2, 'Carlos Lima', 'DarkCarlos', 'carlos@example.com'),
(3, 'Marina Alves', 'MarinaQuest', 'marina@example.com'),
(4, 'João Pereira', 'JPixel', 'joao@example.com'),
(5, 'Luiza Costa', 'LuhMage', 'luiza@example.com'),
(6, 'Pedro Rocha', 'PedroPlay', 'pedro@example.com');

INSERT INTO campeonato (id_campeonato, nome, jogo, taxa_inscricao, status_camp)
VALUES
(10, 'Arena Indie', 'Hollow Knight', 20.00, 'Inscrições abertas'),
(20, 'Copa Roguelike', 'Hades', 0.00, 'Inscrições abertas'),
(30, 'Desafio Plataforma', 'Celeste', 0.00, 'Planejado'),
(40, 'Copa Cuphead', 'Cuphead', 15.00, 'Inscrições encerradas');

INSERT INTO inscricao (id_inscricao, id_participante, id_campeonato, data_inscricao, status_inscricao)
VALUES
(101, 1, 10, '2026-08-28', 'Confirmada'),
(102, 2, 10, '2026-08-28', 'Confirmada'),
(103, 1, 20, '2026-08-29', 'Confirmada'),
(104, 3, 20, '2026-08-29', 'Cancelada'),
(105, 5, 20, '2026-08-30', 'Confirmada'),
(106, 2, 40, '2026-08-30', 'Confirmada'),
(107, 6, 40, '2026-08-31', 'Cancelada');
