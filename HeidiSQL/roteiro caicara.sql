CREATE DATABASE roteiro-caicara
`roteiro-caicara`
USE roteiro-caicara;

CREATE TABLE usuarios (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    usuario VARCHAR(60) NOT NULL UNIQUE,
    email VARCHAR(150) NOT NULL UNIQUE,
    foto_perfil VARCHAR(80) DEFAULT 'avatar1',
    senha VARCHAR(255) NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE cidades (
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100) NOT NULL,
slogan VARCHAR(255),
imagem VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS atracoes (
    id VARCHAR(80) PRIMARY KEY,
    cidade_id INT NOT NULL,
    nome VARCHAR(150) NOT NULL,
    categoria VARCHAR(100),
    imagem VARCHAR(255),
    rua VARCHAR(150),
    numero VARCHAR(20),
    bairro VARCHAR(100),
    estado VARCHAR(100),
    horarios VARCHAR(255),
    historia TEXT,
    latitude DECIMAL(10, 8),
    longitude DECIMAL(11, 8),
    FOREIGN KEY (cidade_id)
    REFERENCES cidades(id)
    ON DELETE CASCADE
);

CREATE TABLE favoritos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    atracao_id VARCHAR(80) NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,

    UNIQUE KEY unique_fav (usuario_id, atracao_id),

    FOREIGN KEY (usuario_id)
    REFERENCES usuarios(id)
    ON DELETE CASCADE
);

CREATE TABLE recuperacao_senha (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    email VARCHAR(150) NOT NULL,
    codigo VARCHAR(6) NOT NULL,
    expira_em DATETIME NOT NULL,
    usado TINYINT(1) DEFAULT 0,
    FOREIGN KEY (usuario_id)
    REFERENCES usuarios(id)
    ON DELETE CASCADE
);

CREATE OR REPLACE VIEW vw_contador_favoritos AS
SELECT
    u.id AS usuario_id,
    u.nome,
    COUNT(f.id) AS total_favoritos
FROM usuarios u
LEFT JOIN favoritos f
    ON u.id = f.usuario_id
GROUP BY u.id, u.nome;

CREATE OR REPLACE VIEW vw_favoritos_globais AS
SELECT
    atracao_id,
    COUNT(*) AS total_favoritos
FROM favoritos
GROUP BY atracao_id;

SHOW TABLES;

SELECT * FROM vw_contador_favoritos;

SELECT * FROM vw_favoritos_globais;

SELECT * FROM cidades;