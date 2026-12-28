-- Active: 1787401215980@@127.0.0.1@3306@atividade2_bd
CREATE TABLE participantes (
    id_participante INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome TEXT NOT NULL,
    nickname VARCHAR(20) NOT NULL UNIQUE,
    email VARCHAR(60) NOT NULL UNIQUE
);

CREATE TABLE campeonato (
    id_campeonato INTEGER AUTO_INCREMENT PRIMARY KEY,
    nome TEXT NOT NULL,
    jogo TEXT NOT NULL,
    taxa_inscricao REAL NOT NULL DEFAULT 0,
    status_camp TEXT NOT NULL
);

CREATE TABLE inscricao (
    id_inscricao INTEGER AUTO_INCREMENT PRIMARY KEY,
    id_participante INTEGER NOT NULL,
    id_campeonato INTEGER NOT NULL,
    data_inscricao DATE NOT NULL,
    status_inscricao TEXT NOT NULL,

    FOREIGN KEY (id_participante) REFERENCES participantes(id_participante),
    FOREIGN KEY (id_campeonato) REFERENCES campeonato(id_campeonato),

    UNIQUE (id_participante, id_campeonato)
);