DROP DATABASE IF EXISTS db_farmacia_bem_estar;
CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100) NOT NULL
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    marca VARCHAR(40) NOT NULL,
    estoque INT NOT NULL,
    receita BOOLEAN NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    categorias_id BIGINT NOT NULL,
    CONSTRAINT fk_produtos_categorias
        FOREIGN KEY (categorias_id) REFERENCES tb_categorias(id)
);

-- 5 categorias
INSERT INTO tb_categorias (nome, descricao) VALUES
('Medicamentos', 'Remédios em geral'),
('Cosméticos',   'Cuidados com a pele e beleza'),
('Higiene',      'Itens de higiene pessoal'),
('Vitaminas',    'Suplementos e vitaminas'),
('Infantil',     'Produtos para crianças');

-- 8 produtos
INSERT INTO tb_produtos (nome, marca, estoque, receita, valor, categorias_id) VALUES
('Dipirona 500mg',           'Genérico',  50, false,  9.90,  1),
('Antialérgico Cetirizina',  'Genérico',  40, false,  19.90, 1),
('Creme Hidratante Corporal','CeraVe',    20, false,  89.90, 2),
('Protetor Solar FPS 60',    'Nivea',     15, false,  69.90, 2),
('Shampoo Anticaspa',        'Clear',     25, false,  34.90, 3),
('Vitamina C 1000mg',        'Sundown',   30, false,  55.00, 4),
('Pomada Infantil',          'Bepantol',  18, false,  49.90, 5),
('Colírio Lubrificante',     'Hyabak',    12, false,  59.90, 1);

-- 1) Valor > 50
SELECT * FROM tb_produtos
WHERE valor > 50.00;

-- 2) Valor entre 5 e 60
SELECT * FROM tb_produtos
WHERE valor BETWEEN 5.00 AND 60.00;

-- 3) Nome com letra C
SELECT * FROM tb_produtos
WHERE nome LIKE '%C%';

-- 4) INNER JOIN produtos + categorias
SELECT p.*, c.nome AS categoria, c.descricao
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id;

-- 5) INNER JOIN por categoria específica (ex.: Cosméticos)
SELECT p.*, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id
WHERE c.nome = 'Cosméticos';