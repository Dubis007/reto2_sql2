# Reto 2 - Videoteca_DB

En este reto se creó la base de datos `Videoteca_DB` con la tabla `peliculas` (`id`, `titulo`, `edad_minima`) y se insertaron 9 películas de ejemplo para clasificarlas según su edad mínima recomendada mediante una función almacenada en MySQL (`Reto2.sql`).

## Reglas de clasificación

- Menor de 13 años (`edad < 13`): `Infantil`
- De 13 a 17 años (`edad >= 13 AND edad < 18`): `Adolescentes`
- 18 años o más (`ELSE`): `Adultos`

## Función almacenada

Se definió la función `obtener_clasificacion(edad INT)` (`RETURNS VARCHAR(25)`, `DETERMINISTIC`), la cual evalúa el parámetro `edad` con una estructura `CASE` y retorna la categoría correspondiente.

```sql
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
```

## Cómo ejecutarla

1. Abrir MySQL (Workbench o terminal) y ejecutar el script completo `Reto2.sql`:

```sql
SOURCE Reto2.sql;
```

2. Para probar la función directamente sobre un valor o una columna:

```sql
SELECT obtener_clasificacion(14);
```

## Consulta principal

Lista todas las películas ordenadas alfabéticamente por `titulo` junto con su clasificación:

```sql
SELECT
    id,
    titulo,
    obtener_clasificacion(edad_minima) AS clasificacion
FROM
    peliculas
ORDER BY
    titulo ASC;
```
