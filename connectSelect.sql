

------------------------------
--- isql-fb -input 1.sql  Запуск из файла 

CONNECT "./1.fdb" user 'SYSDBA' password 'masterkey';

-------------------------------
/*
CREATE TABLE kassa ( id BIGINT, name VARCHAR(20), surname VARCHAR(20), age INTEGER );
--------------------------------
INSERT INTO kassa ( id, name, surname, age ) VALUES 
(1,'xgrJHpAmjvcBktdguAm', 'qlihDwkwdBpjcwsDhHq', 1);

*/
   


-- вывод на экран
Select id, name, surname, age from kassa WHERE id > 35000;



-----------------------------------

--------------------------------------
/*
CREATE VIEW VI (
    id INTEGER NOT NULL,
    sklad  VARCHAR(30),
    adres VARCHAR(50))
SELECT CAST(adres) FROM SCLAD WHERE (ID=1) GROUP_BY adres;
                                           -- группирует по адресам
*/
-----------------------------------------
