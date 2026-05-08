CREATE DATABASE IF NOT EXISTS laboratorio;
USE laboratorio;

DROP TABLE IF EXISTS estudiantes;

CREATE TABLE estudiantes (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    carrera VARCHAR(100) NOT NULL,
    edad INT NOT NULL,
    ciudad VARCHAR(100) NOT NULL,
    creado_en TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO estudiantes (nombre, carrera, edad, ciudad) VALUES
('Facundo Rodriguez', 'Licenciatura en Informatica', 19, 'Maldonado'),
('Ana Perez', 'Ingenieria en Sistemas', 20, 'Montevideo'),
('Juan Lopez', 'Tecnologias de la Informacion', 21, 'Punta del Este');

SELECT * FROM estudiantes;

UPDATE estudiantes
SET ciudad = 'San Carlos'
WHERE nombre = 'Juan Lopez';

SELECT * FROM estudiantes;

DELETE FROM estudiantes
WHERE nombre = 'Ana Perez';

SELECT * FROM estudiantes;
