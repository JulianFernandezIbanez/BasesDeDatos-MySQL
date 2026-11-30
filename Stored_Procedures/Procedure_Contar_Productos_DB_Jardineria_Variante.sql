CREATE DEFINER=`root`@`%` PROCEDURE `Contar_Producto_2`(in gama_p varchar(50), out total int)
BEGIN

	set total = (select count(*) from producto where gama = gama_p);

END