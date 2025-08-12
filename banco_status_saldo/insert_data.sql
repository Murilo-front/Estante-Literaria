USE banco_status_saldo;

INSERT INTO banco_status_saldo.status_saldo  -- Insere valores referentes aos outros bancos de dados
    (nome_funcionario, saldo_total, saldo_usado, status_saldo)
SELECT 
    funcionarios.nome, -- Nome e sobrenome dos funcionários
    funcionarios.saldo_total, -- Saldo total dos mesmos
    SUM(
        CASE 
            WHEN vendas.data_venda BETWEEN '2025-08-01' AND '2025-08-30'
            THEN vendas.valor
            ELSE 0
        END
    ) AS saldo_usado, -- Soma o saldo usado, da tabela de vendas, se o mês de venda for 8
    CASE
        WHEN funcionarios.saldo_total >= SUM(
            CASE 
                WHEN vendas.data_venda BETWEEN '2025-08-01' AND '2025-08-30'
                THEN vendas.valor
                ELSE 0
            END
        ) THEN 'Saldo positivo'
        ELSE 'Saldo negativo'
    END as status_saldo -- Faz comparativo do saldo gasto, saldo usado, com o saldo total e retorna 'saldo positivo' ou 'saldo negativo'
FROM banco_funcionarios.funcionario AS funcionarios 
JOIN banco_vendas.venda AS vendas
    ON vendas.nome_registro = funcionarios.nome -- Cria intersecção das tabelas pelo nome dos funcionários registrados, ou seja, vendas que não são de funcionários não irão aparecer
GROUP BY funcionarios.nome, funcionarios.saldo_total; -- Agrupa resultados por nome e saldo total