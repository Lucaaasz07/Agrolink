ALTER SESSION SET "_ORACLE_SCRIPT" =TRUE;

CREATE USER ADMIN01 IDENTIFIED BY "ADMIN01"
DEFAULT TABLESPACE users
TEMPORARY TABLESPACE temp
QUOTA UNLIMITED ON users;



GRANT CREATE SESSION TO ADMIN01;

GRANT CREATE PROCEDURE TO ADMIN01;

GRANT CREATE TABLE, CREATE VIEW, CREATE SEQUENCE, ALTER ANY TABLE TO ADMIN01;


--===================================================================================
--CREACION BOVEDA
--===================================================================================


CREATE USER AGRO_BOVEDA IDENTIFIED BY "clave_boveda"
DEFAULT TABLESPACE users
TEMPORARY TABLESPACE temp
QUOTA UNLIMITED ON users;

GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW, CREATE PROCEDURE TO AGRO_BOVEDA;

-- Solo la boveda recibe permiso sobre DBMS_CRYPTO
GRANT EXECUTE ON SYS.DBMS_CRYPTO TO AGRO_BOVEDA;

--===================================================================================
--CREACION OPERATIVA
--===================================================================================

CREATE USER AGRO_OPERATIVA IDENTIFIED BY "clave_operativa"
DEFAULT TABLESPACE users
TEMPORARY TABLESPACE temp
QUOTA UNLIMITED ON users;

GRANT CREATE SESSION, CREATE TABLE, CREATE VIEW TO AGRO_OPERATIVA;

-- Verificar: debe mostrar los dos usuarios
SELECT username FROM dba_users WHERE username IN ('AGRO_OPERATIVA','AGRO_BOVEDA');



--=============================================================================
CREATE ROLE ROL_OPERATIVO;
CREATE ROLE ROL_AUTORIZADO;

CREATE USER USR_OPERATIVO  IDENTIFIED BY "clave_operativo";
CREATE USER USR_AUTORIZADO IDENTIFIED BY "clave_autorizado";

GRANT CREATE SESSION TO ROL_OPERATIVO;
GRANT CREATE SESSION TO ROL_AUTORIZADO;

GRANT ROL_OPERATIVO  TO USR_OPERATIVO;
GRANT ROL_AUTORIZADO TO USR_AUTORIZADO;

--==============================================================================

SELECT owner, table_name FROM dba_tables
WHERE table_name IN ('USUARIO','TRABAJADOR','EMPLEADOR') AND owner NOT IN ('SYS','SYSTEM');