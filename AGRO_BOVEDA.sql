CREATE TABLE USUARIO_BOV (
    id_usu           RAW(16)       NOT NULL,
    rut_hu           RAW(32)       NOT NULL,
    rut_cif          RAW(400)      NOT NULL,
    nom_usu_cif      RAW(400)      NOT NULL,
    seg_nom_cif      RAW(400),
    ape_usu_cif      RAW(400)      NOT NULL,
    seg_ape_usu_cif  RAW(400),
    cor_ele_hue      RAW(32)       NOT NULL,
    cor_ele_usu_cif  RAW(400)      NOT NULL,
    tel_usu_cif      RAW(400)      NOT NULL,
    fec_nac_usu_cif  RAW(400)      NOT NULL,
    con_usu_hash     VARCHAR2(200) NOT NULL,
    CONSTRAINT USUARIO_BOV_PK     PRIMARY KEY (id_usu),
    CONSTRAINT USUARIO_BOV_RUT_UK UNIQUE (rut_hu),
    CONSTRAINT USUARIO_BOV_COR_UK UNIQUE (cor_ele_hue)
);

CREATE TABLE EMPLEADOR_BOV (
    id_emp       RAW(16)  NOT NULL,
    id_usu       RAW(16)  NOT NULL,
    nom_emp_cif  RAW(400) NOT NULL,
    tel_emp_cif  RAW(400) NOT NULL,
    CONSTRAINT EMPLEADOR_BOV_PK PRIMARY KEY (id_emp),
    CONSTRAINT EMPLEADOR_BOV_USUARIO_FK FOREIGN KEY (id_usu)
        REFERENCES USUARIO_BOV (id_usu)
);

-- Verificar
SELECT table_name FROM user_tables WHERE table_name LIKE '%\_BOV' ESCAPE '\';

INSERT INTO USUARIO_BOV (id_usu, rut_hu, rut_cif, nom_usu_cif, seg_nom_cif, ape_usu_cif,
                         seg_ape_usu_cif, cor_ele_hue, cor_ele_usu_cif, tel_usu_cif,
                         fec_nac_usu_cif, con_usu_hash)
SELECT id_usu,
       pkg_cifrado.huella_rut(rut_usu),
       pkg_cifrado.cifrar(rut_usu),
       pkg_cifrado.cifrar(nom_usu),
       pkg_cifrado.cifrar(seg_nom),
       pkg_cifrado.cifrar(ape_usu),
       pkg_cifrado.cifrar(seg_ape_usu),
       pkg_cifrado.huella_correo(cor_ele_usu),
       pkg_cifrado.cifrar(cor_ele_usu),
       pkg_cifrado.cifrar(TO_CHAR(tel_usu)),
       pkg_cifrado.cifrar(TO_CHAR(fec_nac_usu, 'YYYY-MM-DD')),
       pkg_cifrado.hash_clave(con_usu)
FROM ADMIN01.USUARIO;

INSERT INTO EMPLEADOR_BOV (id_emp, id_usu, nom_emp_cif, tel_emp_cif)
SELECT id_emp, id_usu,
       pkg_cifrado.cifrar(nom_emp),
       pkg_cifrado.cifrar(TO_CHAR(tel_emp))
FROM ADMIN01.EMPLEADOR;

COMMIT;

-- Verificar conteos
SELECT 'USUARIO_BOV' AS tabla,
       (SELECT COUNT(*) FROM USUARIO_BOV) - (SELECT COUNT(*) FROM ADMIN01.USUARIO) AS diferencia FROM dual
UNION ALL SELECT 'EMPLEADOR_BOV',
       (SELECT COUNT(*) FROM EMPLEADOR_BOV) - (SELECT COUNT(*) FROM ADMIN01.EMPLEADOR) FROM dual;

-- Verificar cifrado
SELECT RAWTOHEX(id_usu) AS id_usu, RAWTOHEX(rut_cif) AS rut_cif, con_usu_hash
FROM USUARIO_BOV FETCH FIRST 3 ROWS ONLY;

-- Verificar descifrado
SELECT RAWTOHEX(id_usu) AS id_usu,
       pkg_cifrado.descifrar(rut_cif)         AS rut,
       pkg_cifrado.descifrar(nom_usu_cif)     AS nombre,
       pkg_cifrado.descifrar(fec_nac_usu_cif) AS fec_nac
FROM USUARIO_BOV FETCH FIRST 3 ROWS ONLY;

--========================================================================


CREATE OR REPLACE VIEW v_usuario_autorizada AS
SELECT RAWTOHEX(id_usu)                      AS id_usu,
       pkg_cifrado.descifrar(rut_cif)        AS rut,
       pkg_cifrado.descifrar(nom_usu_cif)    AS nombre,
       pkg_cifrado.descifrar(seg_nom_cif)    AS segundo_nombre,
       pkg_cifrado.descifrar(ape_usu_cif)    AS apellido,
       pkg_cifrado.descifrar(seg_ape_usu_cif) AS segundo_apellido,
       pkg_cifrado.descifrar(cor_ele_usu_cif) AS correo,
       pkg_cifrado.descifrar(tel_usu_cif)    AS telefono,
       pkg_cifrado.descifrar(fec_nac_usu_cif) AS fecha_nacimiento
FROM USUARIO_BOV;

CREATE OR REPLACE VIEW v_empleador_autorizada AS
SELECT RAWTOHEX(id_emp)                   AS id_emp,
       RAWTOHEX(id_usu)                   AS id_usu,
       pkg_cifrado.descifrar(nom_emp_cif) AS nombre_empresa,
       pkg_cifrado.descifrar(tel_emp_cif) AS telefono_empresa
FROM EMPLEADOR_BOV;


GRANT SELECT ON v_usuario_autorizada   TO ROL_AUTORIZADO;
GRANT SELECT ON v_empleador_autorizada TO ROL_AUTORIZADO;


--==============================================================================


SELECT USER FROM dual;

-- Prueba : las columnas sensibles deben verse como RAW ilegible
SELECT RAWTOHEX(id_usu) AS id_usu, RAWTOHEX(rut_cif) AS rut_cif,
       RAWTOHEX(nom_usu_cif) AS nombre_cif, con_usu_hash
FROM USUARIO_BOV FETCH FIRST 3 ROWS ONLY;

-- Prueba: buscar por RUT usando la huella, sin descifrar la tabla
SELECT RAWTOHEX(id_usu) AS id_usu
FROM USUARIO_BOV
WHERE rut_hu = pkg_cifrado.huella_rut('17.783.312-6');

-- Lo mismo con otro formato de RUT: 
SELECT RAWTOHEX(id_usu) AS id_usu
FROM USUARIO_BOV
WHERE rut_hu = pkg_cifrado.huella_rut('177833126');


DELETE FROM USUARIO_BOV WHERE id_usu = HEXTORAW('5E814AA501D4452EB431C4CB1542C1F3');
COMMIT;

-- Verificar:
SELECT COUNT(*) AS en_boveda FROM USUARIO_BOV
WHERE rut_hu = pkg_cifrado.huella_rut('17.783.312-6');