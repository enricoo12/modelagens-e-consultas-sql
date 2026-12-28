-- Active: 1787401215980@@127.0.0.1@3306@revenda_veiculo_bd
SELECT *
FROM historico;

SELECT veiculos.id_veiculo, modelo_veiculo.nome_modelo, situacao_veiculo.nome_situacao
FROM veiculos
INNER JOIN modelo_veiculo
ON veiculos.id_modelo_veiculo = modelo_veiculo.id_modelo_veiculo
INNER JOIN situacao_veiculo
ON veiculos.id_situacao_veiculo = situacao_veiculo.id_situacao_veiculo
WHERE nome_situacao = 'Vendido';

SELECT    
    vendedor.nome_v AS vendedor,
    comprador.nome_c AS comprador,
    modelo_veiculo.nome_modelo AS veículo,
    vendas.valor_total AS valor,
    vendas.data_venda,
    vendas.hora_venda
FROM veiculos
INNER JOIN vendas
ON veiculos.id_veiculo = vendas.id_veiculo
INNER JOIN vendedor
ON vendas.id_vendedor = vendedor.id_vendedor
INNER JOIN comprador
ON vendas.id_comprador = comprador.id_comprador
INNER JOIN modelo_veiculo
ON veiculos.id_modelo_veiculo = modelo_veiculo.id_modelo_veiculo;

SELECT 
    comprador.nome_c, 
    vendedor.nome_v, 
    modelo_veiculo.nome_modelo, 
    marca_veiculo.nome_marca, 
    veiculos.placa,
    vendas.valor_total
FROM vendas
INNER JOIN veiculos
ON vendas.id_veiculo = veiculos.id_veiculo
INNER JOIN vendedor
ON vendas.id_vendedor = vendedor.id_vendedor
INNER JOIN comprador
ON vendas.id_comprador = comprador.id_comprador
INNER JOIN modelo_veiculo
ON veiculos.id_modelo_veiculo = modelo_veiculo.id_modelo_veiculo
INNER JOIN marca_veiculo
ON marca_veiculo.id_marca_veiculo = modelo_veiculo.id_marca_veiculo
WHERE vendas.data_venda LIKE '2026%' ;


