# banco-de-dados-mysql 

# Atividade 01: RH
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


# Atividade 02: E-commerce
-- Criando o banco de dados
CREATE DATABASE db_ecommerce;
USE db_ecommerce;

-- Criando a tabela de produtos
CREATE TABLE produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    categoria VARCHAR(50),
    preco DECIMAL(10,2),
    estoque INT,
    marca VARCHAR(50)
);

-- Inserindo dados
INSERT INTO produtos (nome, categoria, preco, estoque, marca) VALUES
('Notebook Dell', 'Informática', 4500.00, 10, 'Dell'),
('Smartphone Samsung', 'Celulares', 3200.00, 15, 'Samsung'),
('Mouse Gamer', 'Acessórios', 150.00, 50, 'Redragon'),
('Teclado Mecânico', 'Acessórios', 600.00, 30, 'HyperX'),
('Monitor 27"', 'Informática', 1200.00, 20, 'LG'),
('Fone Bluetooth', 'Áudio', 300.00, 40, 'JBL'),
('Cadeira Gamer', 'Móveis', 950.00, 12, 'DXRacer'),
('Tablet', 'Eletrônicos', 1800.00, 18, 'Apple');

-- Produtos com valor maior que 500
SELECT * FROM produtos
WHERE preco > 500;

-- Produtos com valor menor que 500
SELECT * FROM produtos
WHERE preco < 500;

-- Atualizando um registro
UPDATE produtos
SET preco = 280.00
WHERE id = 6;


# Atividade 03: Escola

-- Criando o banco de dados
CREATE DATABASE db_escola;
USE db_escola;

-- Criando a tabela de estudantes
CREATE TABLE estudantes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    idade INT,
    turma VARCHAR(20),
    nota DECIMAL(4,2),
    status_matricula VARCHAR(20)
);

-- Inserindo dados
INSERT INTO estudantes (nome, idade, turma, nota, status_matricula) VALUES
('Lucas Martins', 15, '1A', 8.5, 'Ativo'),
('Mariana Costa', 16, '1A', 6.8, 'Ativo'),
('Pedro Santos', 15, '1B', 7.2, 'Ativo'),
('Julia Rocha', 16, '1B', 9.0, 'Ativo'),
('Rafael Lima', 17, '2A', 5.9, 'Ativo'),
('Beatriz Nogueira', 17, '2A', 7.8, 'Ativo'),
('Carlos Mendes', 16, '2B', 6.5, 'Ativo'),
('Amanda Pires', 15, '2B', 8.9, 'Ativo');

-- Estudantes com nota maior que 7
SELECT * FROM estudantes
WHERE nota > 7.0;

-- Estudantes com nota menor que 7
SELECT * FROM estudantes
WHERE nota < 7.0;

-- Atualizando um registro
UPDATE estudantes
SET nota = 7.5
WHERE id = 5;





