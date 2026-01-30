DROP DATABASE IF EXISTS db_pizzaria_legal;
CREATE DATABASE db_pizzaria_legal;
USE db_pizzaria_legal;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    tipo VARCHAR(30) NOT NULL
);

CREATE TABLE tb_pizzas (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    tamanho VARCHAR(10) NOT NULL,        -- P, M, G
    borda_recheada BOOLEAN NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    ingredientes VARCHAR(200) NOT NULL,
    categorias_id BIGINT NOT NULL,
    CONSTRAINT fk_pizzas_categorias
        FOREIGN KEY (categorias_id) REFERENCES tb_categorias(id)
);

-- 5 categorias
INSERT INTO tb_categorias (nome, tipo) VALUES
('Tradicional', 'Salgada'),
('Especial',    'Salgada'),
('Premium',     'Salgada'),
('Doce',        'Doce'),
('Vegetariana', 'Salgada');

-- 8 pizzas
INSERT INTO tb_pizzas (nome, tamanho, borda_recheada, valor, ingredientes, categorias_id) VALUES
('Margherita',           'M', false, 49.90, 'Molho, mussarela, tomate, manjericão', 1),
('Calabresa',            'G', true,  59.90, 'Calabresa, cebola, mussarela',        1),
('Frango com Catupiry',  'G', true,  79.90, 'Frango, catupiry, milho',             2),
('Quatro Queijos',       'M', false, 54.90, 'Mussarela, gorgonzola, provolone, parmesão', 2),
('Portuguesa',           'G', false, 89.90, 'Presunto, ovo, cebola, azeitona',     3),
('Chocolate com Morango','M', true,  65.00, 'Chocolate, morango, leite condensado',4),
('Banana com Canela',    'M', false, 52.00, 'Banana, canela, açúcar',              4),
('Mussarela de Bufala',  'G', false, 105.00,'Mussarela de búfala, rúcula, tomate seco', 3);

-- 1) Valor > 45
SELECT * FROM tb_pizzas
WHERE valor > 45.00;

-- 2) Valor entre 50 e 100
SELECT * FROM tb_pizzas
WHERE valor BETWEEN 50.00 AND 100.00;

-- 3) Nome com letra M
SELECT * FROM tb_pizzas
WHERE nome LIKE '%M%';

-- 4) INNER JOIN pizzas + categorias
SELECT p.*, c.nome AS categoria, c.tipo
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id;

-- 5) INNER JOIN por categoria específica (ex.: Doce)
SELECT p.*, c.nome AS categoria
FROM tb_pizzas p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id
WHERE c.nome = 'Doce';