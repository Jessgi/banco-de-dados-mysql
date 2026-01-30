DROP DATABASE IF EXISTS db_generation_game_online;
CREATE DATABASE db_generation_game_online;
USE db_generation_game_online;

CREATE TABLE tb_classes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    descricao VARCHAR(100) NOT NULL
);

CREATE TABLE tb_personagens (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(50) NOT NULL,
    nivel INT NOT NULL,
    poder_ataque INT NOT NULL,
    poder_defesa INT NOT NULL,
    arma VARCHAR(50) NOT NULL,
    classes_id BIGINT NOT NULL,
    CONSTRAINT fk_personagens_classes
        FOREIGN KEY (classes_id) REFERENCES tb_classes(id)
);

-- 5 registros em tb_classes
INSERT INTO tb_classes (nome, descricao) VALUES
('Arqueiro', 'Ataque à distância e precisão'),
('Guerreiro', 'Combate corpo a corpo e resistência'),
('Mago', 'Dano mágico e controle'),
('Assassino', 'Alta mobilidade e dano crítico'),
('Paladino', 'Defesa e suporte ao time');

-- 8 registros em tb_personagens
INSERT INTO tb_personagens (nome, nivel, poder_ataque, poder_defesa, arma, classes_id) VALUES
('Cassandra', 12, 3200, 900,  'Cajado Arcano', 3),
('Carlos',    10, 1800, 1500, 'Espada Longa',  2),
('Ciro',      15, 2600, 1700, 'Arco Élfico',    1),
('Luna',      18, 2100, 2200, 'Martelo Sagrado',5),
('Drake',     14, 2400, 1100, 'Adagas',         4),
('Clara',     9,  1500, 1300, 'Arco Curto',     1),
('Thor',      20, 2900, 2000, 'Machado',        2),
('Maya',      8,  1200, 1000, 'Orbe',           3);

-- 1) Ataque > 2000
SELECT * FROM tb_personagens
WHERE poder_ataque > 2000;

-- 2) Defesa entre 1000 e 2000
SELECT * FROM tb_personagens
WHERE poder_defesa BETWEEN 1000 AND 2000;

-- 3) Nome com letra C
SELECT * FROM tb_personagens
WHERE nome LIKE '%C%';

-- 4) INNER JOIN personagens + classes
SELECT p.*, c.nome AS classe, c.descricao
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.classes_id = c.id;

-- 5) INNER JOIN apenas classe específica (ex.: Arqueiro)
SELECT p.*, c.nome AS classe
FROM tb_personagens p
INNER JOIN tb_classes c
ON p.classes_id = c.id
WHERE c.nome = 'Arqueiro';