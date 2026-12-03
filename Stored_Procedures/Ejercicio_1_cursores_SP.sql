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

END