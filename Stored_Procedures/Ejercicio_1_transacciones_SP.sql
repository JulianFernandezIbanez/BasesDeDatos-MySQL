CREATE DEFINER=`root`@`%` PROCEDURE `comprar_entrada`(IN nif VARCHAR(9),IN id_c INT,IN butaca INT, OUT fail INT)
BEGIN
	
    DECLARE saldo_cuenta REAL;
    DECLARE precio REAL DEFAULT 5;
    DECLARE EXIT HANDLER FOR 1264, 1026
    BEGIN
		
        SET fail = 1;
        ROLLBACK;
    
    END;
	SET fail = 0;
    SET saldo_cuenta = (SELECT saldo FROM cuentas WHERE id_cuenta = id_c);
    
    START TRANSACTION;
		
        UPDATE cuentas SET saldo = saldo_cuenta - precio WHERE cuentas.id_cuenta = id_c;
        INSERT INTO entradas VALUES (butaca,nif);
	
    COMMIT;
        
END