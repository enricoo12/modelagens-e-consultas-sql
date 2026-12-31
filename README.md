# Modelagens e Consultas SQL (MySQL)

Repositório dedicado a projetos práticos de modelagem relacional, manipulação de dados e consultas SQL desenvolvidos durante a graduação em Ciência da Computação.

## 📂 Estrutura do Repositório

Cada projeto está organizado de acordo com as sublinguagens do SQL:
* **DDL (Data Definition Language):** criação e estruturação de tabelas, chaves primárias, estrangeiras e restrições (`CREATE`, `TRUNCATE`).
* **DML (Data Manipulation Language):** inserção, atualização e remoção de registros (`INSERT`, `UPDATE`, `DELETE`).
* **DQL (Data Query Language):** consultas simples e avançadas com agregações e junções (`SELECT`, `INNER JOIN`, `GROUP BY`, `SUM`, subconsultas).

---

### 1. Loja de Jogos (`01-loja-de-jogos`)
Modelagem de um e-commerce de jogos digitais/físicos com controle de estoque e registro de pedidos.
* **Tabelas:** `jogos`, `clientes`, `pedidos`, `itens_pedidos`.
* **Destaques:** consultas com `INNER JOIN` entre múltiplas tabelas para cálculo de faturamento por jogo, por gênero e por cliente, além de totalização de estoque.

### 2. Campeonatos de Esports (`02-campeonatos-esports`)
Banco de dados para gerenciamento de participantes, campeonatos e inscrições em torneios de jogos eletrônicos.
* **Tabelas:** `participante`, `campeonato`, `inscricao`.
* **Destaques:** relacionamentos com chaves estrangeiras, campos obrigatórios e controle de taxas/status de inscrição.

### 3. Concessionária / Revenda de Veículos (`03-concessionaria`)
Modelagem completa de um sistema de revenda de veículos cobrindo múltiplos domínios (veículos terrestres, aquáticos e aéreos), além de gestão comercial.
* **Destaques:** esquema relacional amplo com múltiplas tabelas e consultas utilizando `INNER JOIN` para cruzar informações entre categorias e registros.

### 4. Contact Center — Cobrança (`04-contact-center`)
Banco de dados relacional para gestão de cobrança, dívidas, negociações, atendimentos e pagamentos em um contact center.
* **Estrutura:** 16 tabelas e 20 chaves estrangeiras (incluindo schema DDL em `contact_center.sql`, carga DML com 15 registros por tabela em `dados_exemplo.sql` e diagrama DER em PDF).
* **Destaques:** validação de regras de negócio com `CHECK`, controle de pagamentos parciais, histórico/auditoria de parcelas e relacionamentos N:N (`ATENDIMENTO_DIVIDA`, `NEGOCIACAO_DIVIDA`).

---

## 🛠️ Tecnologias Utilizadas
* **SQL**
* **MySQL**
* **VS Code**
* **MariaDB (XAMPP / phpMyAdmin)**
* **MySQL Workbench**
