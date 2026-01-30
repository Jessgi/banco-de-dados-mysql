DROP DATABASE IF EXISTS db_cidade_das_carnes;
CREATE DATABASE db_cidade_das_carnes;
USE db_cidade_das_carnes;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    origem VARCHAR(30) NOT NULL   -- Bovina, Suína, Aves, etc.
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    unidade VARCHAR(10) NOT NULL, -- kg, un, bandeja
    estoque INT NOT NULL,
    validade DATE NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    categorias_id BIGINT NOT NULL,
    CONSTRAINT fk_produtos_categorias_carnes
        FOREIGN KEY (categorias_id) REFERENCES tb_categorias(id)
);

-- 5 categorias
INSERT INTO tb_categorias (nome, origem) VALUES
('Bovinos', 'Bovina'),
('Suínos',  'Suína'),
('Aves',    'Aves'),
('Peixes',  'Aquática'),
('Embutidos','Industrial');

-- 8 produtos
INSERT INTO tb_produtos (nome, unidade, estoque, validade, valor, categorias_id) VALUES
('Picanha',           'kg',  20, '2026-03-10', 129.90, 1),
('Alcatra',           'kg',  25, '2026-03-12',  89.90, 1),
('Costelinha Suína',  'kg',  18, '2026-03-11',  59.90, 2),
('Lombo Suíno',       'kg',  15, '2026-03-09',  54.90, 2),
('Coxa de Frango',    'kg',  30, '2026-03-08',  29.90, 3),
('Peito de Frango',   'kg',  28, '2026-03-08',  39.90, 3),
('Salmão',            'kg',  10, '2026-03-07', 149.90, 4),
('Calabresa',         'kg',  22, '2026-04-01',  45.00, 5);

-- 1) Valor > 50
SELECT * FROM tb_produtos
WHERE valor > 50.00;

-- 2) Valor entre 50 e 150
SELECT * FROM tb_produtos
WHERE valor BETWEEN 50.00 AND 150.00;

-- 3) Nome com letra C
SELECT * FROM tb_produtos
WHERE nome LIKE '%C%';

-- 4) INNER JOIN produtos + categorias
SELECT p.*, c.nome AS categoria, c.origem
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id;

-- 5) INNER JOIN por categoria específica (ex.: Aves)
SELECT p.*, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id
WHERE c.nome = 'Aves';