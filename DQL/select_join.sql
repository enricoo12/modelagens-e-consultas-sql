-- Active: 1787401215980@@127.0.0.1@3306@atividade2_bd
--DESAFIO 1
SELECT inscricao.id_inscricao AS inscricao, participantes.nome, inscricao.data_inscricao
FROM inscricao
INNER JOIN participantes
ON inscricao.id_participante = participantes.id_participante;

--DESAFIO 2
SELECT participantes.nome, participantes.nickname, campeonato.nome AS nome_camp, campeonato.jogo, inscricao.status_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato;

--1.Por que Ana aparece em mais de uma linha? Porque ela fez mais de uma inscrição em diferentes campeonatos
--2.Por que Carlos aparece em mais de uma linha? Porque ele também fez mais de uma inscrição em diferentes campeonatos
--3.Essas repetições indicam cadastros duplicados? Não, são em diferentes campeonatos
--4.O que cada linha dessa consulta representa? Representa os atributos relacioanados a cada pessoa: 
--nome, nickname, nome do campeonato, jogo e o status da inscrição

--SELECIONA O NOME, NICKNAME E DATA DA INSCRIÇÃO DO PARTICIPANTE, DIRETO DA TABELA PARTICIPANTE RELACIONADA A TABELA INSCRIÇÃO
--EM QUE O ID DO PARTICIPANTE NA TABELA PARTICIPANTES DEVE SER IGUAL AO ID DO PARTICIPANTE NA TABELA INSCRIÇÃO
SELECT participantes.nome, participantes.nickname, inscricao.data_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante;

--SELECIONA O NICKNAME, O NOME DO CAMPEONATO COMO (NOME_CAMPEONATO) E O STATUS DA INSCRIÇÃO, DIRETO DA TABELA PARTICIPANTES
--RELACIONADA A TABELA INSCRIÇÃO, EM QUE O ID DO PARTICIPANTES NA TABELA PARTICIPANTES DEVE SER IGUAL AO ID DO PARTICIPANTE NA TABELA INSCRIÇÃO,
--E TAMBÉM DEVE SER RELACIONADA A TABELA CAMPEONATO, EM QUE O ID DO CAMPEONATO NA TABELA INSCRIÇÃO DEVE SER IGUAL AO ID DO CAMPEONATO NA TABELA CAMPEONATO,
--ONDE O STATUS DA INSCRIÇÃO DEVE SER IGUAL A 'CONFIRMADA'
SELECT participantes.nickname, campeonato.nome AS nome_campeonato, inscricao.status_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE status_inscricao = 'Confirmada';

SELECT participantes.nome, campeonato.jogo, campeonato.taxa_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE taxa_inscricao > 0;

SELECT participantes.nome, participantes.nickname, campeonato.nome, inscricao.data_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE status_inscricao = 'Cancelada';

SELECT participantes.nome, inscricao.status_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE campeonato.nome = 'Arena Indie';

SELECT campeonato.nome, campeonato.jogo,
SUM(campeonato.taxa_inscricao) AS soma_taxas
FROM campeonato
INNER JOIN inscricao
ON campeonato.id_campeonato = inscricao.id_campeonato
WHERE status_inscricao = 'Confirmada'
GROUP BY campeonato.nome, campeonato.jogo;

SELECT participantes.nickname, COUNT(inscricao.id_inscricao) AS quantidade_inscricoes,
SUM(campeonato.taxa_inscricao) AS valor_total_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE status_inscricao = 'Confirmada'
GROUP BY participantes.nickname;

SELECT campeonato.nome, participantes.email
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE email LIKE '%@example.com%'
AND status_inscricao = 'Confirmada';

SELECT campeonato.nome, COUNT(inscricao.id_inscricao) AS quantidade_inscricao
FROM campeonato
INNER JOIN inscricao
ON inscricao.id_campeonato = campeonato.id_campeonato
GROUP BY campeonato.nome
HAVING COUNT(inscricao.id_inscricao) >= 2;

SELECT participantes.nickname, campeonato.nome, inscricao.data_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE status_inscricao != 'Cancelada'
ORDER BY inscricao.data_inscricao DESC;

SELECT AVG(DISTINCT campeonato.taxa_inscricao) AS valor_médio_inscricao
FROM campeonato
INNER JOIN inscricao
ON campeonato.id_campeonato = inscricao.id_campeonato
WHERE taxa_inscricao > 0;

SELECT participantes.nome, participantes.nickname, campeonato.jogo, campeonato.status_camp
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE status_camp = 'Inscrições abertas';

SELECT participantes.nome, participantes.nickname, campeonato.nome, inscricao.id_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE nickname = 'AnaStorm'
AND status_inscricao = 'Confirmada';

SELECT campeonato.nome, COUNT(inscricao.status_inscricao) AS inscricao_cancelada
FROM campeonato
INNER JOIN inscricao
ON campeonato.id_campeonato = inscricao.id_campeonato
WHERE inscricao.status_inscricao = 'Cancelada'
GROUP BY campeonato.nome;

SELECT participantes.nickname, inscricao.data_inscricao, campeonato.jogo
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE jogo LIKE '%cup%';

SELECT participantes.nome, COUNT(inscricao.id_inscricao) AS quantidade_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
WHERE inscricao.status_inscricao = 'Confirmada'
GROUP BY participantes.nome
HAVING COUNT(inscricao.id_inscricao) >= 2;

SELECT participantes.nome, 
participantes.email, 
campeonato.nome AS nome_campeonato, 
campeonato.jogo, 
campeonato.taxa_inscricao, 
inscricao.data_inscricao, 
inscricao.status_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE status_inscricao = 'Confirmada'
AND taxa_inscricao > 0;

SELECT participantes.nome, campeonato.nome, campeonato.jogo, inscricao.data_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE status_inscricao = 'Confirmada'
AND status_camp = 'Inscrições abertas';

--DESAFIO 1 // CONSULTA 1
SELECT 
    campeonato.nome AS nome_campeonato, 
    participantes.nome,
    participantes.nickname, 
    campeonato.jogo,
    inscricao.data_inscricao,
    inscricao.status_inscricao 
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
ORDER BY campeonato.nome ASC;

--CONSULTA 2
SELECT 
    campeonato.nome AS nome_campeonato,
    participantes.nome,
    participantes.nickname,
    campeonato.jogo,
    inscricao.status_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE inscricao.status_inscricao = 'Confirmada'
ORDER BY campeonato.nome ASC;

--CONSULTA 3
SELECT 
    participantes.nome,
    campeonato.nome AS nome_campeonato,
    campeonato.jogo,
    campeonato.taxa_inscricao,
    inscricao.status_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE inscricao.status_inscricao = 'Confirmada'
AND campeonato.taxa_inscricao = 0;

--CONSULTA 4
SELECT DISTINCT
    participantes.id_participante,
    participantes.nome, 
    participantes.nickname
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante;

--CONSULTA 5
--1- A TABELA PARTICIPANTES
--2- PARTICIPANTES, INCRIÇÕES E CAMPEONATOS
--3- AS COLUNAS DE ID, CHAVES PRIMÁRIAS DAS RESPECTIVAS TABELAS
--4- UM RESULTADO ATRIBUIDO DEVIDO A RELAÇÃO ENTRE AS TABELAS
--5- PORQUE PODEM TER REALIZADO MAIS DE UMA INSCRIÇÃO
--6- O SISTEMA EXECUTARIA A CONSULTA DA MESMA FORMA, POIS HÁ
--COMPATIBILIDADE ENTRE OS TIPOS DOS DADOS, AMBOS SÃO INTEIROS.
--PORÉM, O RESULTADO SERÁ INCORRETO, POIS A SEMÂNTICA DA CONSULTA 
--NÃO ESTÁ CORRETA, APRESENTANDO DADOS FALSOS E SEM SENTIDOS.

--DESAFIO 2 // AUDITORIA // DEMANDA A
SELECT 
    participantes.nome,
    participantes.nickname,
    participantes.email,
    campeonato.nome AS nome_campeonato,
    campeonato.jogo
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE inscricao.status_inscricao = 'Confirmada'
ORDER BY participantes.nome ASC;

--DEMANDA B
SELECT
    participantes.nome, 
    participantes.nickname,
    inscricao.data_inscricao,
    inscricao.status_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE campeonato.nome = 'Arena Indie'
AND inscricao.status_inscricao = 'Confirmada'
ORDER BY participantes.nome ASC;

--DEMANDA C
SELECT 
    participantes.nome, 
    participantes.nickname,
    inscricao.data_inscricao,
    inscricao.status_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE campeonato.nome = 'Copa Roguelike';
--EXLUIR INSCRIÇÕES CANCELADAS ALTERARIA A DEMANDA PORQUE MESMO CANCELADA, 
--A INSCRIÇÃO É IMPORTANTE PRO SISTEMA, PARA SE TER UM CONTROLE DO CAMPEONATO

--DEMANDA D
--1- NÃO EXISTE ERROS DE SINTAXE, PORÉM DE EXISTE ERROS DE SEMÂNTICAS
--2- PODE, PORÉM DE FORMA INCORRETA
--3- O INNER JOIN participante ON i.id_campeonato = p.id_participante. DEVERIA SER i.id_participante = p.id_participante
--4- ESTÁ COMPARANDO INSCRIÇÃO COM PARTICIPANTE, E INSCRIÇÃO COM CAMPEONATO
--5- 
SELECT
    participantes.nome,
    campeonato.nome,
    inscricao.id_inscricao
FROM inscricao 
INNER JOIN participantes
ON inscricao.id_participante = participantes.id_participante
INNER JOIN campeonato 
ON inscricao.id_campeonato = campeonato.id_campeonato;
--6- OBTER UM RESULTADO NÃO SIGNIFICA QUE A CONSULTA ESTEJA CORRETA, POIS, PODE HAVER ERROS DE SEMÂNTICA, MESMO ESTANDO COM SINTAXE CORRETA
--APRESENTANDO DADOS INCORRETOS E ATÉ MESMO SEM SENTIDO

--DEMANDA E
SELECT 
    campeonato.nome AS nome_campeonato,
    participantes.nome AS nome_participante,
    campeonato.jogo,
    participantes.nickname,
    participantes.email AS email_participante,
    inscricao.data_inscricao,
    inscricao.status_inscricao
FROM participantes
INNER JOIN inscricao
ON participantes.id_participante = inscricao.id_participante
INNER JOIN campeonato
ON inscricao.id_campeonato = campeonato.id_campeonato
WHERE campeonato.status_camp = 'Inscrições abertas'
AND inscricao.status_inscricao = 'Confirmada';

--ATIVIDADE 2
--1) UNION - REMOVE DUPLICADAS EM CONSULTAS COM DADOS TOTALMENTE IGUAIS (id participante no SELECT nas duas consultas)
SELECT
id_participante
FROM inscricao
WHERE id_campeonato = 10
AND status_inscricao = 'Confirmada'
UNION 
SELECT
id_participante
FROM inscricao
WHERE id_campeonato = 20
AND status_inscricao = 'Confirmada'
ORDER BY id_participante;

--2) UNION ALL - JUNTA TODOS OS DADOS, SEM SE PREOCUPAR COM INFORMAÇÕES DUPLICADAS
SELECT                             
id_participante                    
FROM inscricao                     
WHERE id_campeonato = 10           
AND status_inscricao = 'Confirmada'
UNION ALL                          
SELECT                             
id_participante                    
FROM inscricao                     
WHERE id_campeonato = 20           
AND status_inscricao = 'Confirmada'
ORDER BY id_participante;    

--3) INTERSECT - PRESERVA OS DADOS QUE EXISTEM TANTO NA PRIMEIRA QUANTO NA SEGUNDA CONSULTA
SELECT                             
id_participante                    
FROM inscricao                     
WHERE id_campeonato = 10           
AND status_inscricao = 'Confirmada'
INTERSECT                              
SELECT                             
id_participante                    
FROM inscricao                     
WHERE id_campeonato = 20           
AND status_inscricao = 'Confirmada'
ORDER BY id_participante; 

--4) EXCEPT - RETORNA APENAS AS LINHAS DA PRIMEIRA CONSULTA 
---- QUE NÃO ESTÃO PRESENTES NO RESULTADO DA SEGUNDA CONSULTA
SELECT                             
id_participante                    
FROM inscricao                     
WHERE id_campeonato = 10           
AND status_inscricao = 'Confirmada'
EXCEPT                              
SELECT                             
id_participante                    
FROM inscricao                     
WHERE id_campeonato = 20           
AND status_inscricao = 'Confirmada'
ORDER BY id_participante;

--5) SUBQUERY
SELECT                             
participantes.nome,
participantes.nickname                  
FROM participantes                    
WHERE id_participante IN(
SELECT                              
id_participante                     
FROM inscricao                      
WHERE id_campeonato = 10            
AND status_inscricao = 'Confirmada' 
EXCEPT                              
SELECT                              
id_participante                     
FROM inscricao                      
WHERE id_campeonato = 20            
AND status_inscricao = 'Confirmada' 
);  
