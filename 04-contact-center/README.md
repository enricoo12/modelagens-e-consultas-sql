# Banco de Dados — Contact Center · MySQL + XAMPP

Script de criação do banco que segue o modelo descrito no README do projeto: **16 tabelas e 20 chaves estrangeiras**.

| Arquivo | O que faz |
|---|---|
| `contact_center.sql` | Cria o banco `contact_center`, todas as tabelas, chaves, índices e regras (CHECK). |
| `dados_exemplo.sql` | *(opcional)* Insere 15 registros fictícios em cada tabela (cargos, funcionários, devedores, credores, dívidas, negociações, tipos de pagamento, pagamentos e histórico), incluindo o exemplo de uma parcela de R$ 1.000,00 paga em duas partes (R$ 400,00 + R$ 600,00). | 
| `diagrama_contact_center.pdf` | Diagrama do banco: as 16 tabelas com colunas, tipos, chaves primárias (PK) e estrangeiras (FK), e os 20 relacionamentos 1:N. |

> ⚠️ O `contact_center.sql` começa com `DROP DATABASE IF EXISTS contact_center`. Se você importar de novo, **apaga tudo** e recria do zero.

---

## 1. Instalar o XAMPP

Baixe no site oficial: <https://www.apachefriends.org/download.html>

### Windows
1. Rode o instalador e deixe marcados pelo menos **Apache**, **MySQL** e **phpMyAdmin**.
2. Instale na pasta padrão `C:\xampp`. Evite `C:\Arquivos de Programas`, que dá problema de permissão.
3. Abra o **XAMPP Control Panel**.

### macOS (incluindo Mac com chip M1/M2/M3)
1. Baixe o instalador **nativo** (`.dmg`). **Não use a versão "VM"**, porque ela não funciona em Mac com chip Apple.
2. Se o macOS bloquear por ser de "desenvolvedor não identificado", vá em **Ajustes do Sistema → Privacidade e Segurança → Abrir Mesmo Assim**.
3. A versão para Mac é feita para Intel. Se o sistema pedir para instalar o **Rosetta**, aceite.
4. Abra `/Applications/XAMPP/manager-osx.app` e vá na aba **Manage Servers**.

> O "MySQL" do XAMPP na verdade é o **MariaDB**, que é compatível com MySQL. O script foi testado no MariaDB 10.11 e usa só recursos que também existem no MySQL 8.

---

## 2. Ligar os serviços

No painel do XAMPP, clique em **Start** no **Apache** e no **MySQL** (no Mac, *MySQL Database* e *Apache Web Server*). Os dois precisam ficar verdes.

O Apache só é necessário para abrir o phpMyAdmin no navegador. O banco em si roda no MySQL.

---

## 3. Criar o banco pelo phpMyAdmin

1. Abra no navegador: **<http://localhost/phpmyadmin>**
2. Clique na aba **Importar** (*Import*) no topo. Não precisa selecionar nenhum banco antes.
3. Em **Arquivo para importar**, escolha `contact_center.sql`.
4. Confirme que o conjunto de caracteres está em **utf-8** e clique em **Importar** (*Go*) no fim da página.
5. O banco **`contact_center`** vai aparecer na lista da esquerda, com 16 tabelas.
6. *(Opcional)* Clique no banco `contact_center`, vá em **Importar** de novo e envie `dados_exemplo.sql`.

**Dica para a apresentação:** com o banco selecionado, vá em **Mais → Designer**. O phpMyAdmin desenha o diagrama com todas as tabelas e relacionamentos.

### Alternativa: pelo terminal
O usuário padrão do XAMPP é `root`, sem senha.

```bash
# Windows (Prompt de Comando, dentro da pasta dos arquivos)
C:\xampp\mysql\bin\mysql.exe -u root < contact_center.sql
C:\xampp\mysql\bin\mysql.exe -u root < dados_exemplo.sql

# macOS (Terminal, dentro da pasta dos arquivos)
/Applications/XAMPP/xamppfiles/bin/mysql -u root < contact_center.sql
/Applications/XAMPP/xamppfiles/bin/mysql -u root < dados_exemplo.sql
```

---

## 4. Conferir se deu certo

Na aba **SQL** do banco `contact_center`, rode:

```sql
-- Deve retornar 16
SELECT COUNT(*) AS tabelas
FROM information_schema.tables
WHERE table_schema = 'contact_center';

-- Pagamento parcial: a parcela 6 deve somar 1000.00 em 2 pagamentos
SELECT p.id_parcela_divida, p.valor_atualizado,
       SUM(pg.valor_pago) AS total_pago, COUNT(*) AS qtd_pagamentos
FROM PARCELA_DIVIDA p
JOIN PAGAMENTO pg ON pg.id_parcela_divida = p.id_parcela_divida
                 AND pg.status = 'CONFIRMADO'
GROUP BY p.id_parcela_divida, p.valor_atualizado;

-- Dívidas com devedor, credor e o funcionário responsável no momento
SELECT d.id_divida, dv.nome_razao_social AS devedor,
       c.nome_razao_social AS credor, d.valor_original, f.nome AS responsavel
FROM DIVIDA d
JOIN DEVEDOR dv ON dv.cpf_cnpj_devedor = d.cpf_cnpj_devedor
JOIN CREDOR  c  ON c.cpf_cnpj_credor   = d.cpf_cnpj_credor
LEFT JOIN ATRIBUICAO_DIVIDA a ON a.id_divida = d.id_divida AND a.status = 'ATIVA'
LEFT JOIN FUNCIONARIO f       ON f.cpf_cnpj_funcionario = a.cpf_cnpj_funcionario;
```

---

## 5. Problemas comuns

| Problema | Solução |
|---|---|
| MySQL não liga / *"Port 3306 in use"* | Já existe outro MySQL rodando no PC. Pare esse outro serviço (Windows: `services.msc` → MySQL → Parar) ou mude a porta em **Config → my.ini** do XAMPP (ex.: `port=3307`). |
| *"MySQL shutdown unexpectedly"* (Windows) | Normalmente acontece quando o PC desligou com o XAMPP aberto. Feche o XAMPP, renomeie `C:\xampp\mysql\data` para `data_old` e faça uma cópia de `C:\xampp\mysql\backup` com o nome `data`. Ligue o MySQL e importe o `contact_center.sql` de novo. Como o script recria tudo, você não perde a estrutura. |
| Apache não liga (porta 80) | Skype ou IIS podem estar usando a porta 80. Feche-os ou mude a porta em **Config → httpd.conf** (`Listen 8080`) e acesse `http://localhost:8080/phpmyadmin`. |
| Acentos aparecem errados | Importe com conjunto de caracteres **utf-8**. O banco já é criado em `utf8mb4`. |
| Nomes das tabelas ficam em minúsculo no Windows | É normal (configuração `lower_case_table_names` do Windows). As consultas funcionam do mesmo jeito. |

---

## 6. Decisões de Modelagem

- **CPF/CNPJ** ficam guardados **só com números**: 11 dígitos para CPF, 14 para CNPJ. O banco recusa outro tamanho.
- **Endereço** foi dividido em logradouro, número, complemento, bairro, cidade, UF e CEP.
- **CONTATO_ALTERNATIVO_FUNCIONARIO**: o README não lista as colunas, então ela copia a estrutura da tabela do devedor (tipo, valor, observações).
- **Status com valores definidos no README** são validados por CHECK:
  - Atribuição: ATIVA / CONCLUIDA / TRANSFERIDA
  - Negociação: PENDENTE / ACEITA / RECUSADA / CANCELADA
  - Pagamento: PENDENTE / CONFIRMADO / RECUSADO
  - Tipo de parcela: O / A
  - Tipo de atendimento: ATIVO / RECEPTIVO
- **Status da DÍVIDA e da PARCELA** não tinham valores no README. Ficaram como texto livre, com padrão `ABERTA` e `PENDENTE`. Nos dados de exemplo usei ABERTA, EM_NEGOCIACAO, PAGA, PARCIAL e VENCIDA.
- **Juros, multa e desconto** da parcela são **valores em R$**, não percentuais.
- **Exclusões:**
  - Apagar um devedor, credor, dívida ou parcela que tenha movimentação é **bloqueado**, para não perder histórico financeiro.
  - Apagar um devedor ou funcionário apaga junto os contatos alternativos dele.
  - Apagar um atendimento ou uma negociação apaga só os vínculos com as dívidas.
  - Se um funcionário for apagado, o histórico da parcela continua existindo, mas o campo do funcionário fica `NULL`.
