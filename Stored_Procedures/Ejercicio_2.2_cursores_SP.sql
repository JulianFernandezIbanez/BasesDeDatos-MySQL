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

END