CREATE DEFINER=`root`@`%` FUNCTION `calcular_edad`(fecha DATE) RETURNS int
    NO SQL
BEGIN

	DECLARE numYears INT DEFAULT 0;
    
    SET numYears =  year(curdate()) - year(fecha);

	RETURN numYears;
END