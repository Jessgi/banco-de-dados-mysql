-- Criando o banco de dados
CREATE DATABASE db_rh;
USE db_rh;

-- Criando a tabela de colaboradores
CREATE TABLE colaboradores (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cargo VARCHAR(50),
    departamento VARCHAR(50),
    salario DECIMAL(10,2),
    data_admissao DATE
);

-- Inserindo dados na tabela
INSERT INTO colaboradores (nome, cargo, departamento, salario, data_admissao) VALUES
('Ana Silva', 'Analista', 'TI', 3500.00, '2022-03-15'),
('Bruno Costa', 'Auxiliar', 'RH', 1800.00, '2021-08-10'),
('Carla Souza', 'Gerente', 'Financeiro', 5200.00, '2020-01-20'),
('Diego Lima', 'Assistente', 'Marketing', 1900.00, '2023-02-01'),
('Fernanda Alves', 'Desenvolvedora', 'TI', 4200.00, '2022-06-30');

-- Colaboradores com salário maior que 2000
SELECT * FROM colaboradores
WHERE salario > 2000;

-- Colaboradores com salário menor que 2000
SELECT * FROM colaboradores
WHERE salario < 2000;

-- Atualizando um registro
UPDATE colaboradores
SET salario = 2500.00
WHERE id = 2;
