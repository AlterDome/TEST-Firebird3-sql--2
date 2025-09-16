CREATE DATABASE './1.fdb'
USER 'SYSDBA' PASSWORD 'masterkey'
PAGE_SIZE 16384
DEFAULT CHARACTER SET UNICODE_FSS;

------------------------------
--- isql-fb -input 1.sql  Запуск из файла 

CONNECT "./1.fdb" user 'SYSDBA' password 'masterkey';

-------------------------------

CREATE TABLE kassa ( id BIGINT, name VARCHAR(20), surname VARCHAR(20), age INTEGER );
--------------------------------
INSERT INTO kassa ( id, name, surname, age ) VALUES 
(1,'xgrJHpAmjvcBktdguAm', 'qlihDwkwdBpjcwsDhHq', 1);

INSERT INTO kassa ( id, name, surname, age ) VALUES 
( 2, 'lcDnv.yr.eJkngluKHw', 'kKbzfehqzgjHrepwzoh', 2); 
   
 INSERT INTO kassa ( id, name, surname, age ) VALUES 
 ( 3, 'IedEhiKsCydlI.muKit', 'mAAotJkIsBbrw.mmKva', 3); 
    
 INSERT INTO kassa ( id, name, surname, age ) VALUES 
 ( 4, 'gbzjetajF.rlbJDhhqr', 'HAfAdtyiFmDxtEiCJuD', 4); 
    
 INSERT INTO kassa ( id, name, surname, age ) VALUES 
 ( 5, 'KdsfglbJtieCbEHuIee', 'IBqxlBftqGF.CJhIbsJ', 5);  
   
 INSERT INTO kassa ( id, name, surname, age ) VALUES (
  6, 'D.JHsCxlijqeddnsgay', 'siij..KexExktmfeEzt', 6); 
     
 INSERT INTO kassa ( id, name, surname, age ) VALUES 
 ( 7, 'IADcwy.BJeClwCtxAiu', 'wFkfbvk.zaqeAczCqcs', 7); 
    
 INSERT INTO kassa ( id, name, surname, age ) VALUES 
 ( 8, 'e.wyaKmttECFnlbknou', 'd.vtK.nnCEpgAeukeqw', 8); 
    
 INSERT INTO kassa ( id, name, surname, age ) VALUES 
 ( 9, 'qBfKtshmCmtjqkwBgvH', 'mbpt.bytluBzChEysay', 9); 
    
 INSERT INTO kassa ( id, name, surname, age ) VALUES 
 ( 10, 'wDKbEemmGkzzwtacsHs', 'EeEjvtqmJIetjHqkpuw', 10);    

   
SUSPEND;  -- Ждем завершения обработки.
---------------------------------

-- вывод на экран
Select * from kassa;



-----------------------------------
commit;  --сохраняем запись базы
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
