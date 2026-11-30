CREATE DEFINER=`root`@`%` FUNCTION `Contar_Producto_Function`(gama_p VARCHAR(50)) RETURNS int
    DETERMINISTIC
BEGIN
	
    DECLARE total INT unsigned Default 0;
    
    SET total = (SELECT count(*) from producto where gama = gama_p);

	RETURN total;
    
END