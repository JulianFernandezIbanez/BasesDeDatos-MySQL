/*
	Ejercicio 1:
    
    Escribe las sentencias SQL necesarias para crear una base de datos llamada cursores, una
	tabla llamada alumnos y 4 sentencias de inserción para inicializar la tabla. La tabla alumnos
	está formada por las siguientes columnas:
	● id (entero sin signo y clave primaria)
	● nombre (cadena de caracteres)
	● apellido1 (cadena de caracteres)
	● apellido2 (cadena de caracteres
	● fecha_nacimiento (fecha)
*/
DROP DATABASE IF EXISTS cursores;
CREATE DATABASE cursores;
USE cursores;

DROP TABLE IF EXISTS alumnos;
CREATE TABLE alumnos (
	`id` INT UNSIGNED,
    `nombre` VARCHAR(45),
    `apellido1` VARCHAR(45),
    `apellido2` VARCHAR(45),
    `fecha_nacimiento` DATE,
     PRIMARY KEY (`id`)
);

INSERT INTO alumnos VALUES (1,'Pepe','Perez','Rodriguez','2000-01-01');
INSERT INTO alumnos VALUES (2,'Jose','Ramon','Oliva Haba','1950-02-03');
INSERT INTO alumnos VALUES (3,'Victor','Rafael','Machado Arteaga','1978-10-11');
INSERT INTO alumnos VALUES (4,'Julian','Fernandez','Ibañez','2000-12-21');

table alumnos;

/*
	Una vez creada la tabla se decide añadir una nueva columna a la tabla llamada edad que
	será un valor calculado a partir de la columna fecha_nacimiento. Escriba la sentencia SQL
	necesaria para modificar la tabla y añadir la nueva columna.
*/

ALTER TABLE alumnos ADD COLUMN edad INT;


/*    
	Escriba una función llamada calcular_edad que reciba una fecha y devuelva el número de
	años que han pasado desde la fecha actual hasta la fecha pasada como parámetro:
	Función: calcular_edad
	Entrada: Fecha
	Salida: Número de años (entero)
    
    Funcion calcular_edad:
    
    DELIMITER $$
	CREATE DEFINER=`root`@`%` FUNCTION `calcular_edad`(fecha DATE) RETURNS int
    NO SQL
	BEGIN

		DECLARE numYears INT DEFAULT 0;
    
		SET numYears =  TIMESTAMPDIFF(YEAR,fecha, CURDATE());

		RETURN numYears;
	END$$
	DELIMITER ;
*/

SELECT calcular_edad('2000-12-21') `Resultado Funcion`;

/*
	Ahora escriba un procedimiento que permita calcular la edad de todos los alumnmos que ya
	existen en la tabla. Para esto será necesario crear un procedimiento llamado
	actualizar_columna_edad que calcule la edad de cada alumno y actualice la tabla. Este
	procedimiento hará uso de la función calcular_edad que hemos creado en el paso anterior
    
    SP actualizar_columna_table:
    
    DELIMITER $$
	CREATE DEFINER=`root`@`%` PROCEDURE `actualizar_columna_edad`()
	BEGIN

		DECLARE done INT DEFAULT FALSE;
		DECLARE fecha DATE;
		DECLARE idAlumno INT;
		DECLARE cur1 CURSOR FOR SELECT alumnos.id, alumnos.fecha_nacimiento FROM cursores.alumnos;
    
		DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
		OPEN cur1;
    
		WHILE done = FALSE DO
    
			FETCH cur1 INTO idAlumno,fecha;
			UPDATE alumnos SET edad = calcular_edad(fecha) WHERE (id = idAlumno);
        
		END WHILE;
    
		CLOSE cur1;

	END$$
	DELIMITER ;

*/
CALL actualizar_columna_edad();

/*
	
    Ejercicio 2:
    
    Modifica la tabla alumnos del ejercicio anterior (Cursores - Ejercicio 1) para añadir una
	nueva columna email. Una vez que hemos modificado la tabla necesitamos asignarle una
	dirección de correo electrónico de forma automática.
*/

ALTER TABLE alumnos ADD COLUMN email VARCHAR(50);

table alumnos;

/*
	Escriba un procedimiento llamado crear_email que dados los parámetros de entrada:
	nombre, apellido1, apellido2 y dominio, cree una dirección de email y la devuelva como salida.
	Procedimiento: crear_email
    
	Entrada:
	nombre (cadena de caracteres)
	apellido1 (cadena de caracteres)
	apellido2 (cadena de caracteres)
	dominio (cadena de caracteres)
    
	Salida:
	email (cadena de caracteres)
	devuelva una dirección de correo electrónico con el siguiente formato:
	El primer carácter del parámetro nombre.
	Los tres primeros caracteres del parámetro apellido1.
	Los tres primeros caracteres del parámetro apellido2.
	El carácter @.
	El dominio pasado como parámetro.
    
    Procedimiento creado:
    
    DELIMITER $$
	CREATE DEFINER=`root`@`%` PROCEDURE `crear_email`(in nombre VARCHAR(50),in apellido1 VARCHAR(50),in apellido2 VARCHAR(50),in dominio VARCHAR(50),out email VARCHAR(50))
	BEGIN
	
		SET email = CONCAT(
			LEFT(nombre,1),
			LEFT(apellido1,3),
			LEFT(apellido2,3),
			'@',
			dominio
		);

	END$$
	DELIMITER ;

*/

/*    
	Ahora escriba un procedimiento que permita crear un email para todos los alumnmos que ya
	existen en la tabla. Para esto será necesario crear un procedimiento llamado
	actualizar_columna_email que actualice la columna email de la tabla alumnos. Este
	procedimiento hará uso del procedimiento crear_email que hemos creado en el paso
	anterior.
    
    Procedimiento creado:
    
    DELIMITER $$
	CREATE DEFINER=`root`@`%` PROCEDURE `actualizar_columna_email`(in dominio VARCHAR(50))
	BEGIN

		DECLARE done INT DEFAULT FALSE;
		DECLARE nombre_Alumno VARCHAR(50);
		DECLARE apellido1_Alumno VARCHAR(50);
		DECLARE apellido2_Alumno VARCHAR(50);
		DECLARE email_alumno VARCHAR(50);
		DECLARE idAlumno INT;
		DECLARE cur1 CURSOR FOR SELECT alumnos.id, alumnos.nombre,alumnos.apellido1,alumnos.apellido2 FROM cursores.alumnos;
    
		DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
		OPEN cur1;
    
		WHILE done = FALSE DO
    
			FETCH cur1 INTO idAlumno,nombre_alumno,apellido1_alumno,apellido2_alumno;
        
			CALL crear_email(nombre_alumno,apellido1_alumno,apellido2_alumno,dominio,email_alumno);
        
			UPDATE alumnos SET email = email_alumno WHERE (id = idAlumno);
        
		END WHILE;
    
		CLOSE cur1;

	END$$
	DELIMITER ;

*/
CALL actualizar_columna_email('academia.org');

/*

	Ejercicio 3:
    Escribe un procedimiento llamado crear_lista_emails_alumnos que devuelva la lista de
	emails de la tabla alumnos separados por un punto y coma.
    
	Ejemplo: juan@iescelia.org;maria@iescelia.org;pepe@iescelia.org;lucia@iescelia.org
    
    Procedimiento creado:
    
    DELIMITER $$
	CREATE DEFINER=`root`@`%` PROCEDURE `crear_lista_emails_alumnos`(out lista TEXT)
	BEGIN

		DECLARE done INT DEFAULT FALSE;
		DECLARE email VARCHAR(50);
		DECLARE cur1 CURSOR FOR SELECT alumnos.email FROM cursores.alumnos;
    
		DECLARE CONTINUE HANDLER FOR NOT FOUND SET done = TRUE;
    
		SET lista = '';
    
		OPEN cur1;
    
		WHILE done = FALSE DO
    
			FETCH cur1 INTO email;
			SET lista = CONCAT(lista, email,';');
        
		END WHILE;
    
		CLOSE cur1;

	END$$
	DELIMITER ;
*/
CALL crear_lista_emails_alumnos(@lista);

SELECT @lista;