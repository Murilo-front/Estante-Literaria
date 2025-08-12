CREATE DATABASE banco_status_saldo;

USE banco_status_saldo;

-- Tabela de compração do saldo total e vendas dos funcionários do mês 8
CREATE TABLE status_saldo(
    nome_funcionario VARCHAR(20) not NULL UNIQUE, -- Nome e sobrenome do funcionário cadastrado
    saldo_total DOUBLE not null, -- Saldo total do funcionário
    saldo_usado DOUBLE, -- Saldo gasto do funcionário no mês 8
    status_saldo VARCHAR(20) -- Retorno da situação do saldo do funcionário: 'saldo positivo' ou 'saldo negativo'
);