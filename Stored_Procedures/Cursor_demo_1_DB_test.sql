CREATE PROCEDURE `cursor_demo_1` ()
BEGIN

	DECLARE a char(16);
    DECLARE b, c int;
    DECLARE cur1 cursor for select id, data from test.t_cursor_1;
    DECLARE cur2 cursor for select i from test.t_cursor_2;
    

END
