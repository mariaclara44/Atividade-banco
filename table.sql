CREATE DATABASE academiadb;

CREATE TABLE GRUPOS_MUSCULARES (
grupo_id SERIAL PRIMARY KEY,
nome_grupo VARCHAR (100) NOT NULL
);

INSERT INTO GRUPOS_MUSCULARES (nome_grupo)
VALUES 
('Peito'),
('Costas'),
('Pernas'),
('Bíceps'),
('Tríceps');

CREATE TABLE EXERCICIOS (
exercicios_id SERIAL PRIMARY KEY,
exercicios_nome VARCHAR (100) NOT NULL,
grupo_id INT,
series INT NOT NULL,

CONSTRAINT fk_exercicio_grupo
FOREIGN KEY (grupo_id) REFERENCES GRUPOS_MUSCULARES (grupo_id)
);

INSERT INTO EXERCICIOS (exercicios_nome, series, grupo_id)
VALUES
('Supino Reto', 4, 1),
('Agachamento', 5, 2),
('Remada Curvada', 4, 2),
('Rosca Bíceps', 3, 4),
('Tríceps Pulley', 3, 5);

CREATE TABLE TREINOS (
treinos_id SERIAL PRIMARY KEY,
exercicios_id INT NOT NULL,
aluno_nome VARCHAR (100) NOT NULL,
dia_treino DATE NOT NULL,

CONSTRAINT fk_treinos_exercicio FOREIGN KEY (exercicios_id) REFERENCES EXERCICIOS (exercicios_id)
);

INSERT INTO TREINOS (exercicios_id, aluno_nome, dia_treino)
VALUES
(1, 'João Silva', '2025-11-01'),
(2, 'Maria Souza', '2025-11-02'),
(3, 'Carlos Lima', '2025-11-01'),
(4, 'Ana Paula', '2025-11-03'),
(5, 'Lucas Santos', '2025-11-02'),
(1, 'Beatriz Costa', '2025-11-03'),
(3, 'Rafael Oliveira', '2025-11-04'),
(2, 'Fernanda Rocha', '2025-11-04');

SELECT 
T.aluno_nome,
E.exercicios_nome,
E.series,
G.nome_grupo,
T.dia_treino

FROM TREINOS AS T
INNER JOIN EXERCICIOS AS E ON T.exercicios_id = E.exercicios_id
INNER JOIN GRUPOS_MUSCULARES AS G ON E.grupo_id = G.grupo_id;

/* Exercicio 1*/
SELECT 
E.exercicios_nome AS "Exercicio",
G.nome_grupo AS "Grupo muscular"

FROM EXERCICIOS AS E 
INNER JOIN GRUPOS_MUSCULARES AS G
ON E.grupo_id = G.grupo_id;


/* Exercicios 2*/
SELECT
    E.exercicios_nome AS "Exercicio",
    G.nome_grupo AS "Grupo Muscular"

FROM EXERCICIOS AS E
INNER JOIN GRUPOS_MUSCULARES AS G
ON E.grupo_id = G.grupo_id
WHERE G.nome_grupo = 'Pernas';


/* Exercicios 3 */ 
SELECT 
    T.aluno_nome AS "Aluno",
    E.exercicios_nome AS "Exercicio",
    G.nome_grupo AS "Grupo Muscular",
    E.series AS "Series"
FROM TREINOS AS T
INNER JOIN EXERCICIOS AS E 
    ON T.exercicios_id = E.exercicios_id
INNER JOIN GRUPOS_MUSCULARES AS G 
    ON E.grupo_id = G.grupo_id
WHERE T.aluno_nome = 'Maria Souza';



/* Exercicios 4 */
SELECT 
E.exercicios_nome AS "Exercicios",
G.nome_grupo AS "Grupo Muscular"

FROM EXERCICIOS AS E 
LEFT JOIN GRUPOS_MUSCULARES AS G 
ON E.grupo_id = G.grupo_id;

/* Exercicio 5 */
 SELECT 
 E.exercicios_nome AS "Exercicios sem treino"

 FROM EXERCICIOS AS E 
 LEFT JOIN TREINOS AS T 
 ON E.exercicios_id = T.exercicios_id
 WHERE T.exercicios_id IS NULL;


 /* Exercicio 6 */ 
 SELECT 
 E.exercicios_nome AS "Exercicio",
 G.nome_grupo AS "Grupos Musculares",
 E.series AS "Series"

 FROM EXERCICIOS AS E 
 INNER JOIN GRUPOS_MUSCULARES AS G
 ON E.grupo_id = G.grupo_id;