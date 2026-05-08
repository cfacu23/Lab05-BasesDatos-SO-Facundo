DROP TABLE IF EXISTS materias;

CREATE TABLE materias (
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    semestre INT NOT NULL,
    area VARCHAR(100) NOT NULL,
    estado VARCHAR(50) NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO materias (nombre, semestre, area, estado) VALUES
('Sistemas Operativos', 3, 'Infraestructura', 'En curso'),
('Programacion II', 3, 'Desarrollo', 'En curso'),
('Matematica Discreta', 2, 'Matematica', 'Aprobada');

SELECT * FROM materias;

UPDATE materias
SET estado = 'Finalizada'
WHERE nombre = 'Matematica Discreta';

SELECT * FROM materias;

DELETE FROM materias
WHERE nombre = 'Programacion II';

SELECT * FROM materias;
