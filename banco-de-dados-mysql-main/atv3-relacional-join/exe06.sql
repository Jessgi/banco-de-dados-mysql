DROP DATABASE IF EXISTS db_curso_da_minha_vida;
CREATE DATABASE db_curso_da_minha_vida;
USE db_curso_da_minha_vida;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    nivel VARCHAR(20) NOT NULL -- Iniciante, Intermediário, Avançado
);

CREATE TABLE tb_cursos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    carga_horaria INT NOT NULL,
    modalidade VARCHAR(20) NOT NULL, -- EAD, Presencial, Híbrido
    certificado BOOLEAN NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    categorias_id BIGINT NOT NULL,
    CONSTRAINT fk_cursos_categorias
        FOREIGN KEY (categorias_id) REFERENCES tb_categorias(id)
);

-- 5 categorias
INSERT INTO tb_categorias (nome, nivel) VALUES
('Java',        'Intermediário'),
('JavaScript',  'Iniciante'),
('Banco de Dados','Intermediário'),
('Python',      'Iniciante'),
('Cloud',       'Avançado');

-- 8 cursos
INSERT INTO tb_cursos (nome, carga_horaria, modalidade, certificado, valor, categorias_id) VALUES
('Java POO Completo',          60,  'EAD', true,  799.90, 1),
('Java Spring Boot',           80,  'EAD', true,  999.90, 1),
('JavaScript do Zero',         40,  'EAD', true,  450.00, 2),
('Banco de Dados com MySQL',   50,  'EAD', true,  650.00, 3),
('Python para Iniciantes',     45,  'EAD', true,  520.00, 4),
('Jornada Java + Projetos',    90,  'EAD', true,  1200.00,1),
('Cloud Fundamentals',         70,  'EAD', true,  890.00, 5),
('DevOps na Nuvem',            75,  'EAD', true,  1100.00,5);

-- 1) Valor > 500
SELECT * FROM tb_cursos
WHERE valor > 500.00;

-- 2) Valor entre 600 e 1000
SELECT * FROM tb_cursos
WHERE valor BETWEEN 600.00 AND 1000.00;

-- 3) Nome com letra J
SELECT * FROM tb_cursos
WHERE nome LIKE '%J%';

-- 4) INNER JOIN cursos + categorias
SELECT c.*, cat.nome AS categoria, cat.nivel
FROM tb_cursos c
INNER JOIN tb_categorias cat
ON c.categorias_id = cat.id;

-- 5) INNER JOIN por categoria específica (ex.: Java)
SELECT c.*, cat.nome AS categoria
FROM tb_cursos c
INNER JOIN tb_categorias cat
ON c.categorias_id = cat.id
WHERE cat.nome = 'Java';