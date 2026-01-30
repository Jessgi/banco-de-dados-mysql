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
