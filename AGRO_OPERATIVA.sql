CREATE TABLE PAIS (
    id_pai   VARCHAR2(12) NOT NULL,
    nom_pai  VARCHAR2(30) NOT NULL,
    CONSTRAINT PAIS_PK PRIMARY KEY (id_pai)
);

CREATE TABLE CATEGORIA (
    id_cat   VARCHAR2(20) NOT NULL,
    nom_cat  VARCHAR2(20) NOT NULL,
    CONSTRAINT CATEGORIA_PK PRIMARY KEY (id_cat)
);

CREATE TABLE CLIMA (
    id_cli       VARCHAR2(12) NOT NULL,
    nom_cli      VARCHAR2(50) NOT NULL,
    est_act_cli  NUMBER(1)    NOT NULL,
    CONSTRAINT CLIMA_PK PRIMARY KEY (id_cli),
    CONSTRAINT CLIMA_EST_CHK CHECK (est_act_cli IN (0,1))
);

CREATE TABLE CULTIVO (
    id_cul       VARCHAR2(12) NOT NULL,
    nom_cul      VARCHAR2(30) NOT NULL,
    est_act_cul  NUMBER(1)    NOT NULL,
    CONSTRAINT CULTIVO_PK PRIMARY KEY (id_cul),
    CONSTRAINT CULTIVO_EST_CHK CHECK (est_act_cul IN (0,1))
);

CREATE TABLE REGION (
    id_reg   VARCHAR2(20) NOT NULL,
    nom_reg  VARCHAR2(50) NOT NULL,
    id_pai   VARCHAR2(12) NOT NULL,
    CONSTRAINT REGION_PK PRIMARY KEY (id_reg),
    CONSTRAINT REGION_PAIS_FK FOREIGN KEY (id_pai) REFERENCES PAIS (id_pai)
);


CREATE TABLE PROVINCIA (
    id_pro   VARCHAR2(12) NOT NULL,
    nom_pro  VARCHAR2(30) NOT NULL,
    id_reg   VARCHAR2(20) NOT NULL,
    CONSTRAINT PROVINCIA_PK PRIMARY KEY (id_pro),
    CONSTRAINT PROVINCIA_REGION_FK FOREIGN KEY (id_reg) REFERENCES REGION (id_reg)
);

CREATE TABLE COMUNA (
    id_com   VARCHAR2(20) NOT NULL,
    id_reg   VARCHAR2(20) NOT NULL,
    id_pro   VARCHAR2(12) NOT NULL,
    nom_com  VARCHAR2(50) NOT NULL,
    CONSTRAINT COMUNA_PK PRIMARY KEY (id_com),
    CONSTRAINT COMUNA_REGION_FK FOREIGN KEY (id_reg) REFERENCES REGION (id_reg),
    CONSTRAINT COMUNA_PROVINCIA_FK FOREIGN KEY (id_pro) REFERENCES PROVINCIA (id_pro)
);

CREATE TABLE ESPECIALIDAD (
    id_esp       VARCHAR2(20) NOT NULL,
    nom_esp      VARCHAR2(50) NOT NULL,
    est_act_esp  NUMBER(1)    NOT NULL,
    id_cat       VARCHAR2(20) NOT NULL,
    CONSTRAINT ESPECIALIDAD_PK PRIMARY KEY (id_esp),
    CONSTRAINT ESPECIALIDAD_EST_CHK CHECK (est_act_esp IN (0,1)),
    CONSTRAINT ESPECIALIDAD_CATEGORIA_FK FOREIGN KEY (id_cat) REFERENCES CATEGORIA (id_cat)
);


CREATE TABLE USUARIO (
    id_usu         RAW(16) DEFAULT SYS_GUID() NOT NULL,
    anio_nac_usu   NUMBER(4) NOT NULL,
    CONSTRAINT USUARIO_PK PRIMARY KEY (id_usu)
);

CREATE TABLE TRABAJADOR (
    id_tra    RAW(16) DEFAULT SYS_GUID() NOT NULL,
    id_usu    RAW(16) NOT NULL,
    exp_tra   VARCHAR2(30),
    disp_tra  VARCHAR2(50) NOT NULL,
    CONSTRAINT TRABAJADOR_PK PRIMARY KEY (id_tra),
    CONSTRAINT TRABAJADOR_USUARIO_FK FOREIGN KEY (id_usu) REFERENCES USUARIO (id_usu)
);

CREATE TABLE EMPLEADOR (
    id_emp  RAW(16) DEFAULT SYS_GUID() NOT NULL,
    id_usu  RAW(16) NOT NULL,
    CONSTRAINT EMPLEADOR_PK PRIMARY KEY (id_emp),
    CONSTRAINT EMPLEADOR_USUARIO_FK FOREIGN KEY (id_usu) REFERENCES USUARIO (id_usu)
);

CREATE TABLE OFERTA_TRABAJO (
    id_ofe       RAW(16) DEFAULT SYS_GUID() NOT NULL,
    id_emp       RAW(16)       NOT NULL,
    id_com       VARCHAR2(20)  NOT NULL,
    id_cat       VARCHAR2(20)  NOT NULL,
    id_cul       VARCHAR2(12),
    id_cli       VARCHAR2(12),
    tit_ofe      VARCHAR2(30)  NOT NULL,
    desc_ofe     VARCHAR2(200) NOT NULL,
    sal_ofe      NUMBER(14)    NOT NULL,
    fec_pub_ofe  DATE          NOT NULL,
    hor_ofe      VARCHAR2(20)  NOT NULL,
    fec_ini_ofe  DATE          NOT NULL,
    fec_ter_ofe  DATE          NOT NULL,
    cup_ofe      NUMBER(4)     NOT NULL,
    est_ofe      CHAR(1)       NOT NULL,
    CONSTRAINT OFERTA_TRABAJO_PK PRIMARY KEY (id_ofe),
    CONSTRAINT OFERTA_TRABAJO_SAL_CHK CHECK (sal_ofe > 0),
    CONSTRAINT OFERTA_TRABAJO_CUP_CHK CHECK (cup_ofe > 0),
    CONSTRAINT OFERTA_TRABAJO_EST_CHK CHECK (est_ofe IN ('A','I')),
    CONSTRAINT OFERTA_TRABAJO_FECHAS_CHK CHECK (fec_ter_ofe >= fec_ini_ofe),
    CONSTRAINT OFERTA_TRABAJO_EMPLEADOR_FK FOREIGN KEY (id_emp) REFERENCES EMPLEADOR (id_emp),
    CONSTRAINT OFERTA_TRABAJO_COMUNA_FK    FOREIGN KEY (id_com) REFERENCES COMUNA (id_com),
    CONSTRAINT OFERTA_TRABAJO_CATEGORIA_FK FOREIGN KEY (id_cat) REFERENCES CATEGORIA (id_cat),
    CONSTRAINT OFERTA_TRABAJO_CULTIVO_FK   FOREIGN KEY (id_cul) REFERENCES CULTIVO (id_cul),
    CONSTRAINT OFERTA_TRABAJO_CLIMA_FK     FOREIGN KEY (id_cli) REFERENCES CLIMA (id_cli)
);

CREATE TABLE BUS_ACERCAMIENTO (
    id_ruta       VARCHAR2(12) NOT NULL,
    id_ofe        RAW(16)      NOT NULL,
    lug_rec_ruta  VARCHAR2(20) NOT NULL,
    hor_sal_ruta  VARCHAR2(5)  NOT NULL,
    cup_dis_ruta  NUMBER(3)    NOT NULL,
    CONSTRAINT BUS_ACERCAMIENTO_PK PRIMARY KEY (id_ruta),
    CONSTRAINT BUS_ACERCAMIENTO_CUP_CHK CHECK (cup_dis_ruta >= 0),
    CONSTRAINT BUS_ACERCAMIENTO_OFERTA_FK FOREIGN KEY (id_ofe) REFERENCES OFERTA_TRABAJO (id_ofe)
);

CREATE TABLE POSTULACION (
    id_pos   RAW(16) DEFAULT SYS_GUID() NOT NULL,
    id_tra   RAW(16)      NOT NULL,
    id_ofe   RAW(16)      NOT NULL,
    fec_pos  DATE         NOT NULL,
    est_pos  VARCHAR2(20) NOT NULL,
    CONSTRAINT POSTULACION_PK PRIMARY KEY (id_pos),
    CONSTRAINT POSTULACION_UK UNIQUE (id_tra, id_ofe),
    CONSTRAINT POSTULACION_TRABAJADOR_FK FOREIGN KEY (id_tra) REFERENCES TRABAJADOR (id_tra),
    CONSTRAINT POSTULACION_OFERTA_FK     FOREIGN KEY (id_ofe) REFERENCES OFERTA_TRABAJO (id_ofe)
);

CREATE TABLE EVALUACION (
    id_eva       RAW(16) DEFAULT SYS_GUID() NOT NULL,
    id_pos       RAW(16)       NOT NULL,
    pun_est_eva  NUMBER(1)     NOT NULL,
    com_eva      VARCHAR2(100),
    eval_eva     CHAR(1)       NOT NULL,
    CONSTRAINT EVALUACION_PK PRIMARY KEY (id_eva),
    CONSTRAINT EVALUACION_PUN_CHK CHECK (pun_est_eva BETWEEN 1 AND 5),
    CONSTRAINT EVALUACION_TIPO_CHK CHECK (eval_eva IN ('T','E')),
    CONSTRAINT EVALUACION_POSTULACION_FK FOREIGN KEY (id_pos) REFERENCES POSTULACION (id_pos)
);

-- Verificar: 
SELECT COUNT(*) AS tablas FROM user_tables;


-- Tablas de catálogo
INSERT INTO PAIS         SELECT id_pai, nom_pai FROM ADMIN01.PAIS;
INSERT INTO CATEGORIA    SELECT id_cat, nom_cat FROM ADMIN01.CATEGORIA;
INSERT INTO CLIMA        SELECT id_cli, nom_cli, est_act_cli FROM ADMIN01.CLIMA;
INSERT INTO CULTIVO      SELECT id_cul, nom_cul, est_act_cul FROM ADMIN01.CULTIVO;
INSERT INTO REGION       SELECT id_reg, nom_reg, id_pai FROM ADMIN01.REGION;
INSERT INTO PROVINCIA    SELECT id_pro, nom_pro, id_reg FROM ADMIN01.PROVINCIA;
INSERT INTO COMUNA       SELECT id_com, id_reg, id_pro, nom_com FROM ADMIN01.COMUNA;
INSERT INTO ESPECIALIDAD SELECT id_esp, nom_esp, est_act_esp, id_cat FROM ADMIN01.ESPECIALIDAD;

-- Personas: solo seudónimo y año de nacimiento
INSERT INTO USUARIO (id_usu, anio_nac_usu)
SELECT id_usu, EXTRACT(YEAR FROM fec_nac_usu) FROM ADMIN01.USUARIO;

INSERT INTO TRABAJADOR (id_tra, id_usu, exp_tra, disp_tra)
SELECT id_tra, id_usu, exp_tra, disp_tra FROM ADMIN01.TRABAJADOR;

INSERT INTO EMPLEADOR (id_emp, id_usu)
SELECT id_emp, id_usu FROM ADMIN01.EMPLEADOR;

-- Operación
INSERT INTO OFERTA_TRABAJO
SELECT id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe,
       fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe
FROM ADMIN01.OFERTA_TRABAJO;

INSERT INTO BUS_ACERCAMIENTO
SELECT id_ruta, id_ofe, lug_rec_ruta, hor_sal_ruta, cup_dis_ruta
FROM ADMIN01.BUS_ACERCAMIENTO;

INSERT INTO POSTULACION
SELECT id_pos, id_tra, id_ofe, fec_pos, est_pos FROM ADMIN01.POSTULACION;

INSERT INTO EVALUACION
SELECT id_eva, id_pos, pun_est_eva, com_eva, eval_eva FROM ADMIN01.EVALUACION;

COMMIT;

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



--===============================================================================

BEGIN
  FOR t IN (SELECT table_name FROM user_tables) LOOP
    EXECUTE IMMEDIATE 'GRANT SELECT ON ' || t.table_name || ' TO ROL_OPERATIVO';
    EXECUTE IMMEDIATE 'GRANT SELECT ON ' || t.table_name || ' TO ROL_AUTORIZADO';
  END LOOP;
END;
/

-- Verificar: 
SELECT grantee, COUNT(*) AS tablas FROM user_tab_privs_made
WHERE grantee IN ('ROL_OPERATIVO','ROL_AUTORIZADO') GROUP BY grantee;


DELETE FROM TRABAJADOR WHERE id_usu = HEXTORAW('5E814AA501D4452EB431C4CB1542C1F3');
DELETE FROM USUARIO    WHERE id_usu = HEXTORAW('5E814AA501D4452EB431C4CB1542C1F3');
COMMIT;

SELECT COUNT(*) AS en_operativa FROM USUARIO WHERE id_usu = HEXTORAW('5E814AA501D4452EB431C4CB1542C1F3');
