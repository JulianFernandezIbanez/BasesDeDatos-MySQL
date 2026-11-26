CREATE DEFINER=`root`@`%` PROCEDURE `Listar_Productos`(in gama_p VARCHAR (50))
BEGIN
	
    select * from producto where gama = gama_p;

END