CREATE DEFINER=`root`@`%` FUNCTION `Mostrar_dia_semana`(dia date) RETURNS varchar(50) CHARSET utf8mb4
    READS SQL DATA
BEGIN
	
	DECLARE msg VARCHAR(50);
    DECLARE diaSemana VARCHAR(50);
    
    SET diaSemana = (SELECT dayname(dia));
    
    CASE diaSemana
		
        WHEN 'lunes' THEN SET msg = 'Hoy es lunes';
        WHEN 'martes' THEN SET msg = 'Hoy es martes';
        WHEN 'miercoles' THEN SET msg = 'Hoy es miercoles';
        WHEN 'jueves' THEN SET msg = 'Hoy es jueves';
        WHEN 'viernes' THEN SET msg = 'Hoy es viernes';
        WHEN 'sabado' THEN SET msg = 'Hoy es sabado';
        WHEN 'domingo' THEN SET msg = 'Hoy es domingo';
        ELSE SET msg = 'Por favor introduce un dia de la semana';
    
    END CASE;

	RETURN msg;
END