-- Recuperações simples com SELECT Statement
select count(*) from cliente;

-- Filtros com WHERE Statement
select * from cliente c, veiculo v where c.idCliente = v.id_Cliente;

-- Clientes que gastaram mais de R$ 800
SELECT *
FROM pagamento
WHERE valor_total > 800;

-- Total recebido por forma de pagamento
SELECT tipo_Pagamento, SUM(valor_total) AS total_recebido
FROM pagamento
GROUP BY tipo_Pagamento;

-- Valor médio (AVG) por forma de pagamento
SELECT tipo_Pagamento, round(AVG(valor_total),2)  AS valor_medio
FROM pagamento
GROUP BY tipo_Pagamento;

-- recuperação das informações dos nomes dos cliente, tipo de pagamentos e valor
select c.idCliente, Nome_completo, idpagamento, tipo_Pagamento, Valor_total
from cliente c, pagamento p
where c.idCliente = p.idClientes
order by idCliente;

-- Condições de filtros aos grupos – HAVING Statement
-- Obtenção do status da ordem de serviço que não esteja concluído
select o.id_os,
       o.status,
       v.placa,
       v.marca,
       v.modelo,
       c.idCliente,
       c.Nome_completo
from  ordem_servico o
inner join veiculo v
on v.id_Veiculo= o.id_veiculo
inner join cliente c
on c.idCliente = v.id_Cliente
group by o.id_OS
having status <> 'Concluída';

-- recuperação da quantidade de serviços cada mecânico realizou, ordenando por quem mais trabalhou para o que menos trabalhou
SELECT
    m.id_mecanico,
    m.Nome,
    SUM(se.Quantidade) AS total_servicos
FROM servicos_executados se
INNER JOIN mecanico m
    ON m.id_mecanico = se.idMecanico
GROUP BY m.id_mecanico, m.Nome
ORDER BY total_servicos DESC;

-- Recuperar quantos serviços foram solicitado pelos clientes
SELECT
c.idCliente,
c.Nome_completo,
COUNT(se.idServico) AS quantidade_servicos
FROM cliente c
INNER JOIN veiculo v
ON v.id_Cliente = c.idCliente
INNER JOIN ordem_servico os
ON os.id_veiculo = v.id_Veiculo
INNER JOIN servicos_executados se
ON se.id_os = os.id_os
GROUP BY c.idCliente, c.Nome_completo
ORDER BY quantidade_servicos DESC;

-- Relação de quantos veículos de cada cliente já passaram por serviço
SELECT
    c.idCliente,
    c.Nome_completo,
    COUNT(DISTINCT v.id_Veiculo) AS veiculos_em_servico
FROM cliente c
INNER JOIN veiculo v
    ON v.id_Cliente = c.idCliente
INNER JOIN ordem_servico os
    ON os.id_veiculo = v.id_Veiculo
GROUP BY c.idCliente, c.Nome_completo;