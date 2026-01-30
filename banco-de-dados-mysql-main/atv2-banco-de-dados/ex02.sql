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
