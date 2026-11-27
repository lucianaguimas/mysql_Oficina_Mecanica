insert into cliente ( Nome_completo, NomeSocial, CPF, CNPJ, Telefone, email, Endereço) values 
('João Carlos Silva', 'João Silva', '12345678901', NULL, '21998765432', 'joao.silva@email.com', 'Rua das Flores, 123, Centro'),
('Maria Fernanda Costa', 'Maria Costa', '23456789012', NULL, '21987654321', 'maria.costa@email.com', 'Av. Brasil, 456, Tijuca'),
('Pedro Henrique Souza', 'Pedro Souza', '34567890123', NULL, '21976543210', 'pedro.souza@email.com', 'Rua Visconde, 789, Copacabana'),
('Carlos Eduardo Mendes', 'Auto Peças Carioca LTDA', NULL, '12345678000199', '2133221100', 'contato@autopecas.com.br', 'Av. Presidente Vargas, 1000, Centro'),
('Ricardo Almeida Rocha', 'Transportadora Rio Sul LTDA', NULL, '98765432000188', '2133445566', 'financeiro@riosul.com.br', 'Rua do Mercado, 250, Centro'),
('Ana Beatriz Oliveira', 'Ana Oliveira', '45678901234', NULL, '21965432109', 'ana.oliveira@email.com', 'Rua Niterói, 321, Méier'),
('Lucas Martins Pereira', 'Lucas Pereira', '56789012345', NULL, '21954321098', 'lucas.pereira@email.com', 'Rua das Laranjeiras, 500, Laranjeiras'),
('Marcos Vinícius Ferreira', 'Oficina Parceira Mecânica LTDA', NULL, '11222333000144', '2133557788', 'atendimento@parceira.com.br', 'Rua das Oficinas, 700, Benfica');


insert into mecanico (Nome, CPF, Data_nascimento, Especialidade, Telefone) values
('Roberto Carlos Mendes', '11122233344', '1985-03-15', 'Motor e Injeção Eletrônica', '21991234567'),
('André Luiz Ferreira', '22233344455', '1990-07-22', 'Suspensão e Direção', '21992345678'),
('Marcelo Henrique Souza', '33344455566', '1988-11-10', 'Freios', '21993456789'),
('Paulo Ricardo Gomes', '44455566677', '1982-01-05', 'Alinhamento e Balanceamento', '21994567890'),
('Carlos Eduardo Silva', '55566677788', '1995-09-18', 'Ar Condicionado Automotivo', '21995678901'),
('Fábio Martins Oliveira', '66677788899', '1987-06-30', 'Câmbio Manual e Automático', '21996789012'),
('Leandro Augusto Costa', '77788899900', '1992-12-12', 'Eletricista Automotivo', '21997890123'),
('Thiago Pereira Santos', '88899900011', '1989-04-25', 'Diagnóstico Computadorizado', '21998901234');

insert into veiculo  (id_Cliente, placa, marca, modelo, ano, cor, quilometragem) values
(1, 'ABC1D23', 'Volkswagen', 'Gol', 2018, 'Branco', 85000),
(2, 'DEF4G56', 'Fiat', 'Uno', 2016, 'Prata', 120500),
(3, 'GHI7J89', 'Chevrolet', 'Onix', 2020, 'Preto', 45000),
(4, 'JKL2M34', 'Ford', 'Ka', 2019, 'Vermelho', 67000),
(5, 'NOP5Q67', 'Toyota', 'Corolla', 2022, 'Cinza', 28000),
(6, 'RST8U90', 'Honda', 'Civic', 2021, 'Azul', 39000),
(7, 'VWX1Y23', 'Hyundai', 'HB20', 2023, 'Branco', 15000),
(8, 'ZAB4C56', 'Renault', 'Kwid', 2022, 'Prata', 22000),
(4, 'CDE7F89', 'Volkswagen', 'Saveiro', 2017, 'Preto', 96000),
(5, 'FGH2I34', 'Fiat', 'Strada', 2024, 'Cinza', 5000);


insert into ordem_servico  (id_veiculo, data_abertura, data_fechamento, status, observacoes, valor_total) values
(1, '2024-01-10 08:30:00', '2024-01-10 16:45:00', 'Concluída','Troca de óleo e filtro.', 180.00),
(2, '2024-02-15 09:00:00', '2024-02-16 11:30:00', 'Concluída','Revisão completa dos freios dianteiros.', 650.00),
(3, '2024-03-20 10:15:00', '2024-03-21 17:00:00', 'Concluída','Troca de amortecedores e alinhamento.', 1250.00),
(4, '2024-05-08 07:45:00', '2024-05-09 15:20:00', 'Concluída','Substituição da embreagem.', 2100.00),
(5, '2024-07-12 14:00:00', '2024-07-15 10:00:00', 'Concluída','Manutenção preventiva da frota.', 3200.00),
(6, '2024-09-03 08:10:00', NULL, 'Em andamento','Diagnóstico de falha na injeção eletrônica.', 0.00),
(7, '2024-10-21 13:30:00', '2024-10-21 17:45:00', 'Concluída','Recarga e limpeza do sistema de ar-condicionado.', 380.00),
(8, '2024-11-14 09:20:00', NULL, 'Aberta','Veículo aguardando aprovação do orçamento.', 0.00),
(9, '2024-12-02 08:00:00', '2024-12-02 12:30:00', 'Concluída','Troca de bateria e revisão do sistema elétrico.', 550.00),
(10, '2024-12-05 09:15:00', '2024-12-06 16:00:00', 'Concluída','Troca de correia dentada, tensionadores e revisão geral.', 1450.00);

insert into peca (Descricao, Fabricante, Preco, Estoque) values
('Filtro de Óleo', 'Mann Filter', 35.90, 25),
('Filtro de Ar', 'Tecfil', 42.50, 18),
('Pastilha de Freio Dianteira', 'Cobreq', 129.90, 12),
('Disco de Freio', 'Fremax', 189.90, 10),
('Amortecedor Dianteiro', 'Monroe', 349.90, 8),
('Bateria 60Ah', 'Moura', 489.90, 6),
('Correia Dentada', 'Gates', 119.90, 15),
('Kit Embreagem', 'Luk', 799.90, 5),
('Vela de Ignição', 'NGK', 29.90, 40),
('Bobina de Ignição', 'Bosch', 249.90, 10),
('Óleo Lubrificante 5W30', 'Mobil', 54.90, 50),
('Radiador', 'Valeo', 649.90, 4),
('Bomba de Combustível', 'Bosch', 389.90, 7),
('Coxim do Motor', 'Axios', 159.90, 12),
('Terminal de Direção', 'Nakata', 99.90, 14);


insert into pecas_utilizadas_os (id_os, id_Peca, quantidade, valor_unitario) values 
(1, 1, 1, 35.90),
(1, 11, 4, 54.90),
(2, 3, 1, 129.90),
(2, 4, 2, 189.90),
(3, 5, 2, 349.90),
(4, 8, 1, 799.90),
(5, 1, 5, 35.90),
(5, 2, 5, 42.50),
(5, 9, 20, 29.90),
(6, 10, 1, 249.90),
(7, 11, 2, 54.90),
(8, 13, 1, 389.90),
(9, 6, 1, 489.90),
(10, 7, 1, 119.90),
(10, 14, 2, 159.90);


insert into serviço (descricao, valor_mao_obra) values 
('Troca de óleo e filtro', 80.00),
('Revisão de freios', 250.00),
('Troca de amortecedores', 400.00),
('Substituição de embreagem', 850.00),
('Alinhamento e balanceamento', 120.00),
('Recarga de ar-condicionado', 150.00),
('Diagnóstico eletrônico', 180.00),
('Troca de correia dentada', 350.00),
('Troca de bateria', 60.00),
('Revisão completa do sistema de suspensão', 300.00),
('Troca de velas de ignição', 90.00),
('Troca de bomba de combustível', 220.00),
('Troca de discos e pastilhas de freio', 320.00),
('Revisão preventiva', 450.00),
('Reparo no sistema elétrico', 280.00);


insert into servicos_executados  (id_os, idServico, idMecanico, Quantidade, valor_servico) values
(1, 1, 1, 1, 80.00),
(2, 2, 3, 1, 250.00),
(3, 3, 2, 1, 400.00),
(3, 5, 4, 1, 120.00),
(4, 4, 6, 1, 850.00),
(5, 14, 1, 1, 450.00),
(5, 5, 4, 1, 120.00),
(6, 7, 8, 1, 180.00),
(7, 6, 5, 1, 150.00),
(8, 12, 7, 1, 220.00),
(9, 9, 7, 1, 60.00),
(10, 8, 6, 1, 350.00),
(10, 14, 2, 1, 450.00),
(10, 15, 7, 1, 280.00);


insert into pagamento (idClientes, tipo_Pagamento, Valor_total) values
(1, 'Pix', 180.00),
(2, 'Cartão', 650.00),
(3, 'Dinheiro', 1250.00),
(4, 'Boleto', 2100.00),
(5, 'Cartão', 3200.00),
(6, 'Cartão', 180.00),
(7, 'Pix', 380.00),
(8, 'Boleto', 1450.00),
(1, 'Cartão', 550.00),
(3, 'Pix', 350.00),
(5, 'Boleto', 890.00);