CREATE DEFINER=`root`@`%` PROCEDURE `crear_email`(in nombre VARCHAR(50),in apellido1 VARCHAR(50),in apellido2 VARCHAR(50),in dominio VARCHAR(50),out email VARCHAR(50))
BEGIN
	
	SET email = CONCAT(
		LEFT(nombre,1),
        LEFT(apellido1,3),
        LEFT(apellido2,3),
        '@',
        dominio
    );

END