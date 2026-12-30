SELECT USER FROM dual;

-- debe mostrar los datos descifrados y legibles
SELECT * FROM AGRO_BOVEDA.v_usuario_autorizada FETCH FIRST 5 ROWS ONLY;

-- Debe dar ORA-00942 
SELECT * FROM AGRO_BOVEDA.USUARIO_BOV;