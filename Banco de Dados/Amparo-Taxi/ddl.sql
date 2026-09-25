DROP DATABASE IF EXISTS amparo_taxi;
CREATE DATABASE amparo_taxi;
USE amparo_taxi;

CREATE TABLE motorista (
    id_motorista INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20),
    cnh VARCHAR(20) UNIQUE
);

CREATE TABLE passageiro (
    id_passageiro INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    telefone VARCHAR(20)
);

CREATE TABLE corrida (
    id_corrida INT PRIMARY KEY AUTO_INCREMENT,
    origem VARCHAR(200) NOT NULL,
    destino VARCHAR(200) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    data_corrida DATETIME,
    id_motorista INT,
    id_passageiro INT,
    FOREIGN KEY (id_motorista) REFERENCES motorista(id_motorista),
    FOREIGN KEY (id_passageiro) REFERENCES passageiro(id_passageiro)
);