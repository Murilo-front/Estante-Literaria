create database banco_funcionarios;

use banco_funcionarios;

-- Tabela de funcionários da loja
CREATE TABLE funcionario(
    id_funcionario INT AUTO_INCREMENT PRIMARY KEY, -- Identificador único do funcionário
    nome VARCHAR(20) not null, -- Nome e sobrenome
    email TEXT not null, -- Email para contato
    saldo_total DOUBLE not null -- Saldo disponivel para compras
);

ALTER TABLE funcionario
modify column nome VARCHAR(20) not null UNIQUE; -- Adiciona limitação unica de nome