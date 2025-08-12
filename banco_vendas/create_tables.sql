CREATE DATABASE banco_vendas;

USE banco_vendas;

-- Tabela de vendas da loja
create TABLE venda(
    id_livro INT AUTO_INCREMENT PRIMARY KEY, -- Identificador único do livro
    nome_registro VARCHAR(20) not null, -- Nome e sobrenome do comprador registrado
    nome_livro VARCHAR(30) not null, -- Nome do livro vendido
    valor DOUBLE not null -- Valor da venda
);

ALTER TABLE venda
add data_venda date not null; -- Adiciona data da venda