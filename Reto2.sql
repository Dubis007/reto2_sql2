CREATE DATABASE IF NOT EXISTS Videoteca_DB;

USE Videoteca_DB;

CREATE TABLE IF NOT EXISTS peliculas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    edad_minima INT NOT NULL
);


INSERT INTO peliculas (id, titulo, edad_minima) VALUES 
(1, "Toy Story", 6),
(2, "Coco", 7),
(3, "Intensamente", 8),
(4, "Spider-Man: Sin camino a casa", 13),
(5, "Los juegos del hambre", 14),
(6, "Crepúsculo", 15),
(7, "Deadpool", 18),
(8, "El padrino", 18),
(9, "El conjuro", 20);


DELIMITER //

CREATE FUNCTION obtener_clasificacion(edad INT)
RETURNS VARCHAR(25)
DETERMINISTIC
BEGIN
    
    DECLARE categoria VARCHAR(25);

    
    CASE
        WHEN edad < 13 THEN
            SET categoria = 'Infantil';
        WHEN edad >= 13 AND edad < 18 THEN
            SET categoria = 'Adolescentes';
        ELSE
            SET categoria = 'Adultos';
    END CASE;

    
    RETURN categoria;
END//

DELIMITER ;

-- clasificacion de peliculas alfabeticamente
SELECT
    id,
    titulo,
    obtener_clasificacion(edad_minima) AS clasificacion
FROM
    peliculas
ORDER BY
    titulo ASC;

