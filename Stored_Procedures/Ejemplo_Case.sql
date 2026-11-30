CREATE DEFINER=`root`@`%` PROCEDURE `Ejemplo_case`(in diaSemana varchar(50), out mensaje varchar(100))
BEGIN
	
	DECLARE dia varchar(50) default '';
	
	SET dia = diaSemana;

	CASE dia
		
        WHEN 'Lunes' THEN SET mensaje = 'Hoy es lunes';
        WHEN 'Martes' THEN SET mensaje = 'Hoy es martes';
        WHEN 'Miercoles' THEN SET mensaje = 'Hoy es miercoles';
        WHEN 'Jueves' THEN SET mensaje = 'Hoy es jueves';
        WHEN 'Viernes' THEN SET mensaje = 'Hoy es viernes';
        WHEN 'Sabado' THEN SET mensaje = 'Hoy es sabado';
        WHEN 'Domingo' THEN SET mensaje = 'Hoy es domingo';
        ELSE SET mensaje = 'Por favor introduce un dia de la semana';
    
    END CASE;

END