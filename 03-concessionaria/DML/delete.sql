-- 1. Apaga as tabelas com dependências de nível mais alto (dependentes)
DROP TABLE IF EXISTS pagamentos;
DROP TABLE IF EXISTS historico;
DROP TABLE IF EXISTS telefone_comprador;
DROP TABLE IF EXISTS telefone_vendedor;
DROP TABLE IF EXISTS vendas;

-- 2. Apaga a tabela veiculos (que agora depende de modelo_veiculo)
DROP TABLE IF EXISTS veiculos;

-- 3. Apaga as tabelas com dependências intermediárias
DROP TABLE IF EXISTS modelo_veiculo;
DROP TABLE IF EXISTS tipo_veiculo;

-- 4. Apaga as tabelas base/independente (sem FKs para outras)
DROP TABLE IF EXISTS comprador;
DROP TABLE IF EXISTS vendedor;
DROP TABLE IF EXISTS estado_veiculo;
DROP TABLE IF EXISTS marca_veiculo;
DROP TABLE IF EXISTS cor_veiculo;
DROP TABLE IF EXISTS situacao_veiculo;
DROP TABLE IF EXISTS tipo_evento;
DROP TABLE IF EXISTS categoria;