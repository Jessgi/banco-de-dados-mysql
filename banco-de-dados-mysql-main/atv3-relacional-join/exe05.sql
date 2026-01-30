DROP DATABASE IF EXISTS db_construindo_vidas;
CREATE DATABASE db_construindo_vidas;
USE db_construindo_vidas;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    setor VARCHAR(40) NOT NULL
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(60) NOT NULL,
    marca VARCHAR(40) NOT NULL,
    estoque INT NOT NULL,
    unidade VARCHAR(15) NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    categorias_id BIGINT NOT NULL,
    CONSTRAINT fk_construcao_categorias
        FOREIGN KEY (categorias_id) REFERENCES tb_categorias(id)
);

-- 5 categorias
INSERT INTO tb_categorias (nome, setor) VALUES
('Hidráulica',   'Instalações'),
('Elétrica',     'Instalações'),
('Acabamento',   'Revestimentos'),
('Ferramentas',  'Obras'),
('Estrutura',    'Base');

-- 8 produtos
INSERT INTO tb_produtos (nome, marca, estoque, unidade, valor, categorias_id) VALUES
('Tinta Acrílica 18L',      'Suvinil',  10, 'lata',   189.90, 3),
('Cimento 50kg',            'Votoran',  50, 'saco',    42.90, 5),
('Chuveiro Elétrico',       'Lorenzetti',20,'un',     129.90, 2),
('Furadeira',               'Bosch',    8,  'un',     399.90, 4),
('Torneira Cozinha',        'Docol',    12, 'un',     159.90, 1),
('Cano PVC 25mm',           'Tigre',    60, 'barra',   29.90, 1),
('Cabo Flexível 2,5mm',     'Prysmian', 40, 'rolo',   119.90, 2),
('Cerâmica Piso',           'Portobello',25,'caixa',  145.00, 3);

-- 1) Valor > 100
SELECT * FROM tb_produtos
WHERE valor > 100.00;

-- 2) Valor entre 70 e 150
SELECT * FROM tb_produtos
WHERE valor BETWEEN 70.00 AND 150.00;

-- 3) Nome com letra C
SELECT * FROM tb_produtos
WHERE nome LIKE '%C%';

-- 4) INNER JOIN produtos + categorias
SELECT p.*, c.nome AS categoria, c.setor
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id;

-- 5) INNER JOIN por categoria específica (ex.: Hidráulica)
SELECT p.*, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c
ON p.categorias_id = c.id
WHERE c.nome = 'Hidráulica';
