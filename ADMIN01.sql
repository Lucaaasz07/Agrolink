 /*
 DROP TABLE EVALUACION CASCADE CONSTRAINTS PURGE;
 DROP TABLE POSTULACION CASCADE CONSTRAINTS PURGE;
 DROP TABLE BUS_ACERCAMIENTO CASCADE CONSTRAINTS PURGE;
 DROP TABLE OFERTA_TRABAJO CASCADE CONSTRAINTS PURGE;
 DROP TABLE EMPLEADOR CASCADE CONSTRAINTS PURGE;
 DROP TABLE TRABAJADOR CASCADE CONSTRAINTS PURGE;
 DROP TABLE USUARIO CASCADE CONSTRAINTS PURGE;
 DROP TABLE CULTIVO CASCADE CONSTRAINTS PURGE;
 DROP TABLE CLIMA CASCADE CONSTRAINTS PURGE;
 DROP TABLE ESPECIALIDAD CASCADE CONSTRAINTS PURGE;
 DROP TABLE CATEGORIA CASCADE CONSTRAINTS PURGE;
 DROP TABLE COMUNA CASCADE CONSTRAINTS PURGE;
 DROP TABLE PROVINCIA CASCADE CONSTRAINTS PURGE;
 DROP TABLE REGION CASCADE CONSTRAINTS PURGE;
 DROP TABLE PAIS CASCADE CONSTRAINTS PURGE;
*/
-------------------------------------------

 
CREATE TABLE PAIS (
    id_pai   VARCHAR2(12)  NOT NULL,
    nom_pai  VARCHAR2(30)  NOT NULL,
    CONSTRAINT PAIS_PK PRIMARY KEY (id_pai)
);
 
CREATE TABLE CATEGORIA (
    id_cat   VARCHAR2(20)  NOT NULL,
    nom_cat  VARCHAR2(20)  NOT NULL,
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
 
CREATE TABLE USUARIO (
    rut_usu       VARCHAR2(12) NOT NULL,
    nom_usu       VARCHAR2(50) NOT NULL,
    seg_nom       VARCHAR2(50),
    ape_usu       VARCHAR2(40) NOT NULL,
    seg_ape_usu   VARCHAR2(40),
    cor_ele_usu   VARCHAR2(60) NOT NULL,
    con_usu       VARCHAR2(40) NOT NULL,
    tel_usu       NUMBER(15)   NOT NULL,
    fec_nac_usu   DATE         NOT NULL,
    CONSTRAINT USUARIO_PK PRIMARY KEY (rut_usu),
    CONSTRAINT USUARIO_COR_UK UNIQUE (cor_ele_usu)
);
 

 
CREATE TABLE REGION (
    id_reg   VARCHAR2(20) NOT NULL,
    nom_reg  VARCHAR2(50) NOT NULL,
    id_pai   VARCHAR2(12) NOT NULL,
    CONSTRAINT REGION_PK PRIMARY KEY (id_reg)
);
 
CREATE TABLE ESPECIALIDAD (
    id_esp        VARCHAR2(20) NOT NULL,
    nom_esp       VARCHAR2(50) NOT NULL,
    est_act_esp   NUMBER(1)    NOT NULL,
    id_cat        VARCHAR2(20) NOT NULL,
    CONSTRAINT ESPECIALIDAD_PK PRIMARY KEY (id_esp),
    CONSTRAINT ESPECIALIDAD_EST_CHK CHECK (est_act_esp IN (0,1))
);
 
CREATE TABLE TRABAJADOR (
    id_tra     VARCHAR2(15) NOT NULL,
    rut_usu    VARCHAR2(12) NOT NULL,
    exp_tra    VARCHAR2(30),
    disp_tra   VARCHAR2(50) NOT NULL,
    CONSTRAINT TRABAJADOR_PK PRIMARY KEY (id_tra)
);
 
CREATE TABLE EMPLEADOR (
    id_emp    VARCHAR2(15) NOT NULL,
    rut_usu   VARCHAR2(12) NOT NULL,
    nom_emp   VARCHAR2(30) NOT NULL,
    tel_emp   NUMBER(15)   NOT NULL,
    CONSTRAINT EMPLEADOR_PK PRIMARY KEY (id_emp)
);
 

 
CREATE TABLE PROVINCIA (
    id_pro   VARCHAR2(12) NOT NULL,
    nom_pro  VARCHAR2(30) NOT NULL,
    id_reg   VARCHAR2(20) NOT NULL,
    CONSTRAINT PROVINCIA_PK PRIMARY KEY (id_pro)
);
 

 
CREATE TABLE COMUNA (
    id_com   VARCHAR2(20) NOT NULL,
    id_reg   VARCHAR2(20) NOT NULL,
    id_pro   VARCHAR2(12) NOT NULL,
    nom_com  VARCHAR2(50) NOT NULL,
    CONSTRAINT COMUNA_PK PRIMARY KEY (id_com)
);
 
CREATE TABLE OFERTA_TRABAJO (
    id_ofe        VARCHAR2(20)  NOT NULL,
    id_emp        VARCHAR2(15)  NOT NULL,
    id_com        VARCHAR2(20)  NOT NULL,
    id_cat        VARCHAR2(20)  NOT NULL,
    id_cul        VARCHAR2(12),
    id_cli        VARCHAR2(12),
    tit_ofe       VARCHAR2(30)  NOT NULL,
    desc_ofe      VARCHAR2(200) NOT NULL,
    sal_ofe       NUMBER(14)    NOT NULL,
    fec_pub_ofe   DATE          NOT NULL,
    hor_ofe       VARCHAR2(20)  NOT NULL,
    fec_ini_ofe   DATE          NOT NULL,
    fec_ter_ofe   DATE          NOT NULL,
    cup_ofe       NUMBER(4)     NOT NULL,
    est_ofe       CHAR(1)       NOT NULL,
    CONSTRAINT OFERTA_TRABAJO_PK PRIMARY KEY (id_ofe),
    CONSTRAINT OFERTA_TRABAJO_SAL_CHK CHECK (sal_ofe > 0),
    CONSTRAINT OFERTA_TRABAJO_CUP_CHK CHECK (cup_ofe > 0),
    CONSTRAINT OFERTA_TRABAJO_EST_CHK CHECK (est_ofe IN ('A','I')),
    CONSTRAINT OFERTA_TRABAJO_FECHAS_CHK CHECK (fec_ter_ofe >= fec_ini_ofe)
);
 

 
CREATE TABLE BUS_ACERCAMIENTO (
    id_ruta        VARCHAR2(12) NOT NULL,
    id_ofe         VARCHAR2(20) NOT NULL,
    lug_rec_ruta   VARCHAR2(20) NOT NULL,
    hor_sal_ruta   VARCHAR2(5)  NOT NULL,
    cup_dis_ruta   NUMBER(3)    NOT NULL,
    CONSTRAINT BUS_ACERCAMIENTO_PK PRIMARY KEY (id_ruta),
    CONSTRAINT BUS_ACERCAMIENTO_CUP_CHK CHECK (cup_dis_ruta >= 0)
);
 
CREATE TABLE POSTULACION (
    id_pos     VARCHAR2(20) NOT NULL,
    id_tra     VARCHAR2(15) NOT NULL,
    id_ofe     VARCHAR2(20) NOT NULL,
    fec_pos    DATE         NOT NULL,
    est_pos    VARCHAR2(20) NOT NULL,
    CONSTRAINT POSTULACION_PK PRIMARY KEY (id_pos),
    CONSTRAINT POSTULACION_UK UNIQUE (id_tra, id_ofe)
);
 

 
CREATE TABLE EVALUACION (
    id_eva        VARCHAR2(12)  NOT NULL,
    id_pos        VARCHAR2(20)  NOT NULL,
    pun_est_eva   NUMBER(1)     NOT NULL,
    com_eva       VARCHAR2(100),
    eval_eva      CHAR(1)       NOT NULL,
    CONSTRAINT EVALUACION_PK PRIMARY KEY (id_eva),
    CONSTRAINT EVALUACION_PUN_CHK CHECK (pun_est_eva BETWEEN 1 AND 5),
    CONSTRAINT EVALUACION_TIPO_CHK CHECK (eval_eva IN ('T','E'))
);
 
--------------------------------------------------------------------
-- 7. FOREIGN KEYS
--------------------------------------------------------------------
 
ALTER TABLE REGION
    ADD CONSTRAINT REGION_PAIS_FK FOREIGN KEY (id_pai)
    REFERENCES PAIS (id_pai);
 
ALTER TABLE PROVINCIA
    ADD CONSTRAINT PROVINCIA_REGION_FK FOREIGN KEY (id_reg)
    REFERENCES REGION (id_reg);
 
ALTER TABLE COMUNA
    ADD CONSTRAINT COMUNA_REGION_FK FOREIGN KEY (id_reg)
    REFERENCES REGION (id_reg);
 
ALTER TABLE COMUNA
    ADD CONSTRAINT COMUNA_PROVINCIA_FK FOREIGN KEY (id_pro)
    REFERENCES PROVINCIA (id_pro);
 
ALTER TABLE ESPECIALIDAD
    ADD CONSTRAINT ESPECIALIDAD_CATEGORIA_FK FOREIGN KEY (id_cat)
    REFERENCES CATEGORIA (id_cat);
 
ALTER TABLE TRABAJADOR
    ADD CONSTRAINT TRABAJADOR_USUARIO_FK FOREIGN KEY (rut_usu)
    REFERENCES USUARIO (rut_usu);
 
ALTER TABLE EMPLEADOR
    ADD CONSTRAINT EMPLEADOR_USUARIO_FK FOREIGN KEY (rut_usu)
    REFERENCES USUARIO (rut_usu);
 
ALTER TABLE OFERTA_TRABAJO
    ADD CONSTRAINT OFERTA_TRABAJO_EMPLEADOR_FK FOREIGN KEY (id_emp)
    REFERENCES EMPLEADOR (id_emp);
 
ALTER TABLE OFERTA_TRABAJO
    ADD CONSTRAINT OFERTA_TRABAJO_COMUNA_FK FOREIGN KEY (id_com)
    REFERENCES COMUNA (id_com);
 
ALTER TABLE OFERTA_TRABAJO
    ADD CONSTRAINT OFERTA_TRABAJO_CATEGORIA_FK FOREIGN KEY (id_cat)
    REFERENCES CATEGORIA (id_cat);
 
ALTER TABLE OFERTA_TRABAJO
    ADD CONSTRAINT OFERTA_TRABAJO_CULTIVO_FK FOREIGN KEY (id_cul)
    REFERENCES CULTIVO (id_cul);
 
ALTER TABLE OFERTA_TRABAJO
    ADD CONSTRAINT OFERTA_TRABAJO_CLIMA_FK FOREIGN KEY (id_cli)
    REFERENCES CLIMA (id_cli);
 
ALTER TABLE BUS_ACERCAMIENTO
    ADD CONSTRAINT BUS_ACERCAMIENTO_OFERTA_FK FOREIGN KEY (id_ofe)
    REFERENCES OFERTA_TRABAJO (id_ofe);
 
ALTER TABLE POSTULACION
    ADD CONSTRAINT POSTULACION_TRABAJADOR_FK FOREIGN KEY (id_tra)
    REFERENCES TRABAJADOR (id_tra);
 
ALTER TABLE POSTULACION
    ADD CONSTRAINT POSTULACION_OFERTA_FK FOREIGN KEY (id_ofe)
    REFERENCES OFERTA_TRABAJO (id_ofe);
 
ALTER TABLE EVALUACION
    ADD CONSTRAINT EVALUACION_POSTULACION_FK FOREIGN KEY (id_pos)
    REFERENCES POSTULACION (id_pos);









--BD AGROLINK


/*
INSERT INTO PAIS (id_pai, nom_pai) VALUES ('PAI001', 'Chile');
INSERT INTO REGION (id_reg, nom_reg, id_pai) VALUES ('REG001', 'O''Higgins', 'PAI001');
INSERT INTO REGION (id_reg, nom_reg, id_pai) VALUES ('REG002', 'Maule', 'PAI001');
INSERT INTO REGION (id_reg, nom_reg, id_pai) VALUES ('REG003', 'Metropolitana', 'PAI001');
INSERT INTO REGION (id_reg, nom_reg, id_pai) VALUES ('REG004', 'Valparaiso', 'PAI001');
INSERT INTO PROVINCIA (id_pro, nom_pro, id_reg) VALUES ('PRO001', 'Cachapoal', 'REG001');
INSERT INTO PROVINCIA (id_pro, nom_pro, id_reg) VALUES ('PRO002', 'Colchagua', 'REG001');
INSERT INTO PROVINCIA (id_pro, nom_pro, id_reg) VALUES ('PRO003', 'Cardenal Caro', 'REG001');
INSERT INTO PROVINCIA (id_pro, nom_pro, id_reg) VALUES ('PRO004', 'Talca', 'REG002');
INSERT INTO PROVINCIA (id_pro, nom_pro, id_reg) VALUES ('PRO005', 'Curico', 'REG002');
INSERT INTO PROVINCIA (id_pro, nom_pro, id_reg) VALUES ('PRO006', 'Linares', 'REG002');
INSERT INTO PROVINCIA (id_pro, nom_pro, id_reg) VALUES ('PRO007', 'Melipilla', 'REG003');
INSERT INTO PROVINCIA (id_pro, nom_pro, id_reg) VALUES ('PRO008', 'Maipo', 'REG003');
INSERT INTO PROVINCIA (id_pro, nom_pro, id_reg) VALUES ('PRO009', 'Quillota', 'REG004');
INSERT INTO PROVINCIA (id_pro, nom_pro, id_reg) VALUES ('PRO010', 'San Felipe de Aconcagua', 'REG004');
INSERT INTO PROVINCIA (id_pro, nom_pro, id_reg) VALUES ('PRO011', 'Los Andes', 'REG004');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM001', 'REG001', 'PRO001', 'Rancagua');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM002', 'REG001', 'PRO001', 'Rengo');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM003', 'REG001', 'PRO001', 'Machali');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM004', 'REG001', 'PRO001', 'Requinoa');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM005', 'REG001', 'PRO002', 'San Fernando');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM006', 'REG001', 'PRO002', 'Chimbarongo');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM007', 'REG001', 'PRO002', 'Santa Cruz');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM008', 'REG001', 'PRO002', 'Nancagua');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM009', 'REG001', 'PRO003', 'Pichilemu');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM010', 'REG002', 'PRO004', 'Talca');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM011', 'REG002', 'PRO004', 'San Clemente');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM012', 'REG002', 'PRO005', 'Curico');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM013', 'REG002', 'PRO005', 'Molina');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM014', 'REG002', 'PRO005', 'Romeral');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM015', 'REG002', 'PRO006', 'Linares');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM016', 'REG002', 'PRO006', 'Parral');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM017', 'REG003', 'PRO007', 'Melipilla');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM018', 'REG003', 'PRO008', 'Buin');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM019', 'REG003', 'PRO008', 'Paine');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM020', 'REG004', 'PRO009', 'Quillota');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM021', 'REG004', 'PRO010', 'San Felipe');
INSERT INTO COMUNA (id_com, id_reg, id_pro, nom_com) VALUES ('COM022', 'REG004', 'PRO011', 'Los Andes');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT001', 'Cosecha de Frutas');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT002', 'Cosecha de Verduras');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT003', 'Poda de Arboles');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT004', 'Riego Tecnificado');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT005', 'Fumigacion');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT006', 'Empaque y Packing');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT007', 'Vendimia');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT008', 'Ordena de Ganado');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT009', 'Operador Maquinaria');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT010', 'Supervision de Campo');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT011', 'Bodega Agricola');
INSERT INTO CATEGORIA (id_cat, nom_cat) VALUES ('CAT012', 'Siembra');
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL001', 'Uva', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL002', 'Manzana', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL003', 'Cereza', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL004', 'Arandano', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL005', 'Kiwi', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL006', 'Palta', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL007', 'Ciruela', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL008', 'Tomate', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL009', 'Maiz', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL010', 'Trigo', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL011', 'Cebolla', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL012', 'Lechuga', 1);
INSERT INTO CULTIVO (id_cul, nom_cul, est_act_cul) VALUES ('CUL013', 'Arroz', 0);
INSERT INTO CLIMA (id_cli, nom_cli, est_act_cli) VALUES ('CLI001', 'Mediterraneo', 1);
INSERT INTO CLIMA (id_cli, nom_cli, est_act_cli) VALUES ('CLI002', 'Templado', 1);
INSERT INTO CLIMA (id_cli, nom_cli, est_act_cli) VALUES ('CLI003', 'Costero', 1);
INSERT INTO CLIMA (id_cli, nom_cli, est_act_cli) VALUES ('CLI004', 'De Valle', 1);
INSERT INTO CLIMA (id_cli, nom_cli, est_act_cli) VALUES ('CLI005', 'Semiarido', 1);
INSERT INTO CLIMA (id_cli, nom_cli, est_act_cli) VALUES ('CLI006', 'Frio de Altura', 0);




--USUARIOS

INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('23.027.570-K', 'Monica', NULL, 'Fuentes', 'Sanchez', 'monica.fuentes03@hotmail.com', 'Yulach008%', 56962299895, TO_DATE('18/10/2003','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('18.448.431-5', 'Natalia', 'Pilar', 'Rivera', 'Vergara', 'natalia.rivera94@yahoo.com', 'Awjlcx584&', 56983585958, TO_DATE('21/03/1994','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('23.317.661-3', 'Claudio', NULL, 'Zuniga', 'Fuentes', 'claudio.zuniga04@live.cl', 'Dqlmyz556$', 56956684280, TO_DATE('16/07/2004','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.021.235-7', 'Bernardita', NULL, 'Zuniga', 'Parra', 'bernardita.zuniga88@hotmail.com', 'Qtmlra248%', 56967549984, TO_DATE('09/04/1988','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.853.714-7', 'Rosa', NULL, 'Sandoval', 'Lopez', 'rosa.sandoval77@hotmail.com', 'Aclovp110&', 56996613579, TO_DATE('28/12/1977','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.465.453-6', 'Claudio', 'Emilio', 'Araya', 'Leiva', 'claudio.araya83@outlook.com', 'Zupnkd839%', 56980337053, TO_DATE('14/02/1983','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('21.817.622-4', 'Ximena', NULL, 'Mella', 'Navarro', 'ximena.mella01@live.cl', 'Nqlgso061*', 56958471781, TO_DATE('26/10/2001','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.432.085-2', 'Vicente', NULL, 'Flores', 'Castillo', 'vicente.flores76@gmail.com', 'Cjeemz821&', 56941778829, TO_DATE('09/07/1976','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.169.917-6', 'Manuel', 'Javier', 'Diaz', 'Vega', 'manuel.diaz75@live.cl', 'Dqhtto561$', 56904103861, TO_DATE('18/06/1975','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.995.090-2', 'Romina', NULL, 'Rivera', 'Garcia', 'romina.rivera75@gmail.com', 'Ygzbgi059$', 56934670465, TO_DATE('09/05/1975','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.581.492-8', 'Daniela', 'Eugenia', 'Cortes', 'Cardenas', 'daniela.cortes83@gmail.com', 'Ahistx245!', 56953571611, TO_DATE('02/06/1983','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('17.081.150-K', 'Gloria', 'Noemi', 'Araya', 'Vega', 'gloria.araya91@gmail.com', 'Vfdory632#', 56920549160, TO_DATE('13/07/1991','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('24.223.627-0', 'Constanza', 'Eugenia', 'Herrera', 'Vera', 'constanza.herrera05@gmail.com', 'Vvqgbf517%', 56973752834, TO_DATE('25/09/2005','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.166.907-2', 'Daniel', NULL, 'Riquelme', 'Castro', 'daniel.riquelme75@gmail.com', 'Lvvsuq037#', 56971958630, TO_DATE('14/11/1975','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('19.558.581-4', 'Teresa', NULL, 'Zuniga', 'Castillo', 'teresa.zuniga97@gmail.com', 'Koitre822#', 56991706448, TO_DATE('03/02/1997','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.119.345-5', 'Mario', 'Rafael', 'Diaz', 'Reyes', 'mario.diaz85@hotmail.com', 'Qrstvb355#', 56919487366, TO_DATE('05/09/1985','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('18.487.217-K', 'Andrea', 'Eugenia', 'Gomez', 'Vega', 'andrea.gomez94@hotmail.com', 'Zmitfi539*', 56964314897, TO_DATE('12/10/1994','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('17.670.832-8', 'Romina', 'Paz', 'Guzman', 'Araya', 'romina.guzman92@gmail.com', 'Ivldqg951$', 56956353407, TO_DATE('11/05/1992','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.147.675-8', 'Mario', 'Ramon', 'Vega', 'Bravo', 'mario.vega68@yahoo.com', 'Rsdppv884!', 56902182024, TO_DATE('24/07/1968','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.931.341-4', 'Paola', 'Isabel', 'Munoz', 'Lopez', 'paola.munoz74@live.cl', 'Trsckn510%', 56905529463, TO_DATE('08/06/1974','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('24.410.413-4', 'Soledad', 'Luz', 'Cortes', 'Perez', 'soledad.cortes06@gmail.com', 'Ivmjnt358!', 56976558968, TO_DATE('05/08/2006','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.412.239-2', 'Oscar', 'Ricardo', 'Vera', 'Campos', 'oscar.vera76@outlook.com', 'Ygywnj162%', 56924812877, TO_DATE('18/02/1976','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('23.227.756-4', 'Ximena', 'Angelica', 'Castro', 'Valenzuela', 'ximena.castro03@outlook.com', 'Euuouw228#', 56925341011, TO_DATE('23/09/2003','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('13.493.126-4', 'Pablo', NULL, 'Diaz', 'Figueroa', 'pablo.diaz79@hotmail.com', 'Orkxdn403*', 56968305806, TO_DATE('12/09/1979','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.181.273-8', 'Maria', 'Del Carmen', 'Vasquez', 'Sandoval', 'maria.vasquez75@gmail.com', 'Owszql960#', 56971076116, TO_DATE('28/09/1975','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.044.377-4', 'Isidora', 'Paz', 'Nunez', 'Vergara', 'isidora.nunez88@hotmail.com', 'Ivmduo946&', 56906579045, TO_DATE('01/07/1988','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('9.843.366-K', 'Vicente', NULL, 'Jara', 'Rivera', 'vicente.jara67@hotmail.com', 'Scuuyp513!', 56910529706, TO_DATE('19/02/1967','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.320.709-7', 'Natalia', 'Cecilia', 'Aravena', 'Carrasco', 'natalia.aravena85@gmail.com', 'Hnwkmp475&', 56935427572, TO_DATE('15/12/1985','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('23.216.065-9', 'Francisco', 'Ramon', 'Diaz', 'Vega', 'francisco.diaz03@hotmail.com', 'Sjfbek119%', 56992071232, TO_DATE('06/09/2003','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('21.394.827-K', 'Matias', 'Orlando', 'Hernandez', 'Henriquez', 'matias.hernandez00@hotmail.com', 'Qqaywe642#', 56962060907, TO_DATE('02/11/2000','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.189.860-1', 'Sergio', 'Mauricio', 'Carrasco', 'Mella', 'sergio.carrasco68@gmail.com', 'Ocakol611#', 56953261037, TO_DATE('12/09/1968','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.907.374-K', 'Yasna', NULL, 'Gomez', 'Aravena', 'yasna.gomez74@hotmail.com', 'Rcajzm455$', 56906021895, TO_DATE('26/11/1974','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.626.465-2', 'Fernando', 'Orlando', 'Munoz', 'Diaz', 'fernando.munoz86@hotmail.com', 'Hrteyy400&', 56934242160, TO_DATE('06/12/1986','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.364.637-4', 'Rodrigo', 'Ricardo', 'Guzman', 'Martinez', 'rodrigo.guzman89@yahoo.com', 'Ilqmwv152*', 56929926382, TO_DATE('15/05/1989','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('20.919.698-0', 'Natalia', 'Angelica', 'Alvarez', 'Figueroa', 'natalia.alvarez99@gmail.com', 'Ognaqf145%', 56996667755, TO_DATE('13/09/1999','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('23.712.605-K', 'Jose', NULL, 'Cisternas', 'Vergara', 'jose.cisternas04@gmail.com', 'Ykfklq988&', 56953781243, TO_DATE('12/09/2004','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.574.035-1', 'Teresa', 'Andrea', 'Hernandez', 'Vasquez', 'teresa.hernandez90@hotmail.com', 'Ngiaxt644*', 56918854513, TO_DATE('15/02/1990','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.469.580-7', 'Pamela', NULL, 'Lopez', 'Garrido', 'pamela.lopez73@gmail.com', 'Clbmtz440*', 56952190163, TO_DATE('01/02/1973','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.333.243-5', 'Cesar', NULL, 'Sanchez', 'Campos', 'cesar.sanchez69@yahoo.com', 'Klppgv552&', 56965278297, TO_DATE('21/07/1969','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.750.538-8', 'Karen', NULL, 'Riquelme', 'Herrera', 'karen.riquelme84@gmail.com', 'Gpiixq644%', 56966989743, TO_DATE('28/02/1984','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('13.941.440-3', 'Camila', NULL, 'Cardenas', 'Molina', 'camila.cardenas81@hotmail.com', 'Bpwhzu132$', 56999220203, TO_DATE('01/08/1981','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.539.802-9', 'Luciano', 'Alberto', 'Zuniga', 'Contreras', 'luciano.zuniga83@live.cl', 'Dsbcuz870%', 56995072958, TO_DATE('04/03/1983','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('22.726.482-9', 'Valentina', 'Paz', 'Nunez', 'Tapia', 'valentina.nunez03@hotmail.com', 'Skmqda701#', 56927513760, TO_DATE('23/07/2003','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('9.610.537-1', 'Pamela', 'Victoria', 'Olivares', 'Sepulveda', 'pamela.olivares65@yahoo.com', 'Rficoc564$', 56978112126, TO_DATE('19/06/1965','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.408.314-5', 'Carmen', NULL, 'Campos', 'Aravena', 'carmen.campos69@yahoo.com', 'Zznziy749$', 56914897219, TO_DATE('20/11/1969','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.157.684-1', 'Cristian', 'Patricio', 'Figueroa', 'Araya', 'cristian.figueroa68@hotmail.com', 'Gryazf632&', 56986560854, TO_DATE('10/02/1968','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('20.748.234-K', 'Cesar', 'Ricardo', 'Campos', 'Pizarro', 'cesar.campos99@gmail.com', 'Zkwcqt046*', 56954841989, TO_DATE('18/05/1999','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('18.538.652-K', 'Marcela', 'Isabel', 'Jara', 'Vasquez', 'marcela.jara94@hotmail.com', 'Lexydf617$', 56944403325, TO_DATE('01/11/1994','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('21.000.000-3', 'Pablo', 'Ricardo', 'Carrasco', 'Bravo', 'pablo.carrasco00@yahoo.com', 'Fcesfi480$', 56987866284, TO_DATE('28/02/2000','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('17.783.312-6', 'Cristian', NULL, 'Lagos', 'Cisternas', 'cristian.lagos92@hotmail.com', 'Wrdbwg353#', 56926021972, TO_DATE('11/12/1992','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.173.047-9', 'Cristian', NULL, 'Araya', 'Nunez', 'cristian.araya82@hotmail.com', 'Tjtrta007*', 56931000940, TO_DATE('01/07/1982','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.002.861-0', 'Oscar', 'Luis', 'Sanchez', 'Perez', 'oscar.sanchez88@yahoo.com', 'Qzmssc478!', 56932000590, TO_DATE('02/08/1988','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.261.346-4', 'Patricia', 'Belen', 'Riquelme', 'Tapia', 'patricia.riquelme89@hotmail.com', 'Nmijvg081%', 56907778403, TO_DATE('25/04/1989','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('23.119.951-9', 'Carlos', 'Fabian', 'Tapia', 'Alvarez', 'carlos.tapia03@live.cl', 'Gmvzrc438#', 56988512404, TO_DATE('03/09/2003','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.551.219-7', 'Francisco', 'Ricardo', 'Silva', 'Garrido', 'francisco.silva90@gmail.com', 'Pkvdxi427#', 56924966128, TO_DATE('27/04/1990','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('21.707.808-3', 'Mauricio', 'Antonio', 'Zuniga', 'Tapia', 'mauricio.zuniga01@outlook.com', 'Anxysi602%', 56912497656, TO_DATE('22/01/2001','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('22.536.214-9', 'Valentina', NULL, 'Torres', 'Zuniga', 'valentina.torres02@yahoo.com', 'Dimnvg718%', 56958499498, TO_DATE('18/11/2002','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('22.203.046-3', 'Eduardo', 'Rafael', 'Flores', 'Lopez', 'eduardo.flores02@hotmail.com', 'Gnibbe247&', 56939224788, TO_DATE('21/07/2002','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.360.273-4', 'Carmen', NULL, 'Campos', 'Torres', 'carmen.campos68@gmail.com', 'Nfwmbs849!', 56919223450, TO_DATE('23/12/1968','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.005.995-K', 'Mauricio', NULL, 'Rojas', 'Fuentes', 'mauricio.rojas85@hotmail.com', 'Bfqaea180*', 56912862152, TO_DATE('07/05/1985','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('19.924.164-8', 'Francisca', NULL, 'Flores', 'Vasquez', 'francisca.flores97@live.cl', 'Lutxde285*', 56962795407, TO_DATE('24/07/1997','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.591.430-2', 'Maria', 'Angelica', 'Zuniga', 'Miranda', 'maria.zuniga83@hotmail.com', 'Ngxqev883*', 56964089422, TO_DATE('05/11/1983','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('18.268.709-K', 'Victor', 'Patricio', 'Olivares', 'Campos', 'victor.olivares94@gmail.com', 'Ngffmu615%', 56940762283, TO_DATE('19/01/1994','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('20.790.195-4', 'Diego', 'Andres', 'Garcia', 'Ortiz', 'diego.garcia99@outlook.com', 'Nkrain934$', 56954509248, TO_DATE('27/04/1999','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('13.802.965-4', 'Teresa', NULL, 'Gallardo', 'Bravo', 'teresa.gallardo80@hotmail.com', 'Daunuk015#', 56910496891, TO_DATE('23/12/1980','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.320.819-K', 'Nicolas', 'Emilio', 'Zuniga', 'Espinoza', 'nicolas.zuniga68@outlook.com', 'Iwfwuh932*', 56924445003, TO_DATE('13/12/1968','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.736.853-K', 'Gonzalo', 'Fabian', 'Olivares', 'Guzman', 'gonzalo.olivares73@hotmail.com', 'Rxoufb775&', 56918405918, TO_DATE('12/11/1973','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.818.445-9', 'Andrea', 'Belen', 'Araya', 'Sandoval', 'andrea.araya74@yahoo.com', 'Fiymnm442#', 56947782080, TO_DATE('06/10/1974','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('24.041.471-6', 'Veronica', 'Noemi', 'Salazar', 'Campos', 'veronica.salazar05@gmail.com', 'Algnch102#', 56907426588, TO_DATE('10/09/2005','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('9.455.020-3', 'Cristian', 'Fabian', 'Ortiz', 'Martinez', 'cristian.ortiz65@gmail.com', 'Wxhgjj993*', 56926106357, TO_DATE('02/02/1965','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('21.512.888-1', 'Luciano', NULL, 'Tapia', 'Martinez', 'luciano.tapia00@gmail.com', 'Jpiwue426*', 56954394391, TO_DATE('17/11/2000','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.641.247-3', 'Nicolas', NULL, 'Cisternas', 'Munoz', 'nicolas.cisternas86@gmail.com', 'Xjjwxt771$', 56937059726, TO_DATE('09/10/1986','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('22.453.536-8', 'Patricia', 'Victoria', 'Rojas', 'Gallardo', 'patricia.rojas02@gmail.com', 'Uqrqrg490$', 56920243675, TO_DATE('10/12/2002','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.485.529-6', 'Yasna', 'Belen', 'Riquelme', 'Nunez', 'yasna.riquelme69@live.cl', 'Uzgzvp391$', 56915832475, TO_DATE('14/09/1969','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.022.355-0', 'Hector', 'Orlando', 'Hernandez', 'Mella', 'hector.hernandez74@gmail.com', 'Jcwzxa523*', 56998013678, TO_DATE('09/12/1974','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('19.823.817-1', 'Javiera', NULL, 'Orellana', 'Zuniga', 'javiera.orellana97@gmail.com', 'Yrmlwq334*', 56939259766, TO_DATE('17/08/1997','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.349.026-0', 'Mauricio', 'Orlando', 'Mella', 'Leiva', 'mauricio.mella86@outlook.com', 'Iuwlmg816!', 56981001107, TO_DATE('03/04/1986','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('18.541.601-1', 'Matias', 'Ignacio', 'Aravena', 'Parra', 'matias.aravena94@yahoo.com', 'Lmccyk816*', 56975104931, TO_DATE('26/09/1994','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('21.746.845-0', 'Pedro', 'Alberto', 'Torres', 'Miranda', 'pedro.torres01@hotmail.com', 'Gkmush091#', 56909219759, TO_DATE('16/04/2001','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('9.618.531-6', 'Jose', 'Gabriel', 'Nunez', 'Cortes', 'jose.nunez65@gmail.com', 'Ieezxf122$', 56958579126, TO_DATE('08/05/1965','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('20.655.954-3', 'Soledad', 'Cecilia', 'Sepulveda', 'Miranda', 'soledad.sepulveda99@hotmail.com', 'Czjyas213!', 56906771969, TO_DATE('13/07/1999','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('18.966.066-9', 'Hector', NULL, 'Silva', 'Reyes', 'hector.silva95@gmail.com', 'Eoujpl308&', 56920800833, TO_DATE('02/02/1995','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('20.687.341-8', 'Ana', 'Isabel', 'Nunez', 'Zuniga', 'ana.nunez99@outlook.com', 'Ekipap128#', 56909857616, TO_DATE('08/09/1999','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('21.033.433-5', 'Macarena', 'Soledad', 'Bravo', 'Riquelme', 'macarena.bravo00@hotmail.com', 'Iijpxi973*', 56916189007, TO_DATE('26/04/2000','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('9.658.293-5', 'Felipe', 'Orlando', 'Guzman', 'Vasquez', 'felipe.guzman65@outlook.com', 'Nninki798&', 56927641288, TO_DATE('08/11/1965','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('18.862.757-9', 'Manuel', 'Esteban', 'Saavedra', 'Perez', 'manuel.saavedra95@gmail.com', 'Rjemdh212#', 56945020611, TO_DATE('01/04/1995','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.374.154-8', 'Carolina', 'Andrea', 'Miranda', 'Valenzuela', 'carolina.miranda69@gmail.com', 'Otjzek367&', 56997551215, TO_DATE('21/07/1969','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.674.730-K', 'Macarena', 'Rocio', 'Lopez', 'Sanchez', 'macarena.lopez70@gmail.com', 'Bdpwzh244&', 56924571777, TO_DATE('11/08/1970','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.255.411-7', 'Veronica', NULL, 'Castro', 'Cardenas', 'veronica.castro85@gmail.com', 'Berglg419%', 56941647746, TO_DATE('19/12/1985','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.908.925-7', 'Juan', 'Patricio', 'Cortes', 'Olivares', 'juan.cortes71@live.cl', 'Gcnxia765$', 56921644726, TO_DATE('03/09/1971','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.657.770-6', 'Felipe', 'Ramon', 'Godoy', 'Molina', 'felipe.godoy70@outlook.com', 'Ljizlc347!', 56900083944, TO_DATE('25/03/1970','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.421.020-0', 'Isidora', 'Valeria', 'Godoy', 'Sepulveda', 'isidora.godoy89@live.cl', 'Clouor908#', 56989469468, TO_DATE('22/10/1989','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.086.034-4', 'Karen', 'Rocio', 'Munoz', 'Soto', 'karen.munoz81@yahoo.com', 'Uwyave769!', 56935898293, TO_DATE('04/08/1981','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.981.594-5', 'Isidora', 'Valeria', 'Gomez', 'Garrido', 'isidora.gomez85@gmail.com', 'Jmnxzv740&', 56964811697, TO_DATE('12/04/1985','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('21.364.485-8', 'Ana', 'Jimena', 'Diaz', 'Henriquez', 'ana.diaz00@gmail.com', 'Xgrdrq886#', 56919302239, TO_DATE('24/09/2000','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.376.343-9', 'Cesar', NULL, 'Nunez', 'Pizarro', 'cesar.nunez83@hotmail.com', 'Eukopu391*', 56999005098, TO_DATE('18/04/1983','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.076.598-4', 'Ana', NULL, 'Parra', 'Saavedra', 'ana.parra88@hotmail.com', 'Rcracd109#', 56903298412, TO_DATE('10/08/1988','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.059.566-4', 'Luis', NULL, 'Parra', 'Reyes', 'luis.parra67@live.cl', 'Gybcog781%', 56980990903, TO_DATE('09/12/1967','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('22.153.712-2', 'Patricio', 'Andres', 'Miranda', 'Bravo', 'patricio.miranda01@outlook.com', 'Rdzaru044!', 56918315260, TO_DATE('25/11/2001','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.159.472-2', 'Barbara', 'Ines', 'Soto', 'Alvarez', 'barbara.soto75@live.cl', 'Udczte813!', 56991269398, TO_DATE('25/06/1975','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.811.854-7', 'Claudia', 'Del Carmen', 'Aravena', 'Valenzuela', 'claudia.aravena71@live.cl', 'Wulttp816*', 56930839810, TO_DATE('26/01/1971','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('9.887.965-K', 'Monica', 'Paz', 'Miranda', 'Herrera', 'monica.miranda67@gmail.com', 'Oewwcw697%', 56952366203, TO_DATE('23/02/1967','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('13.404.020-3', 'Carmen', 'Belen', 'Sanchez', 'Figueroa', 'carmen.sanchez79@hotmail.com', 'Uxpmbg555#', 56908872705, TO_DATE('19/11/1979','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('22.218.220-4', 'Claudia', 'Fernanda', 'Martinez', 'Fuentes', 'claudia.martinez02@gmail.com', 'Hqkhaf042$', 56915802339, TO_DATE('11/07/2002','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.074.679-5', 'Benjamin', 'Alberto', 'Rojas', 'Guzman', 'benjamin.rojas85@gmail.com', 'Yrazcr488!', 56901471335, TO_DATE('02/04/1985','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.001.376-1', 'Fernando', NULL, 'Silva', 'Jara', 'fernando.silva88@hotmail.com', 'Zefzaq122*', 56955663987, TO_DATE('19/03/1988','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('17.397.570-8', 'Ana', NULL, 'Orellana', 'Vega', 'ana.orellana91@gmail.com', 'Ucolgd744#', 56973479008, TO_DATE('22/11/1991','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.284.147-9', 'Matias', NULL, 'Rivera', 'Sandoval', 'matias.rivera82@hotmail.com', 'Kbmfph017&', 56915270127, TO_DATE('08/10/1982','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.508.040-K', 'Rodrigo', 'Orlando', 'Diaz', 'Lagos', 'rodrigo.diaz86@gmail.com', 'Hwwhjl149$', 56976410176, TO_DATE('21/07/1986','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.950.913-0', 'Pamela', 'Luz', 'Gonzalez', 'Vera', 'pamela.gonzalez74@hotmail.com', 'Bfqlrq353#', 56919587288, TO_DATE('11/07/1974','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('9.931.990-9', 'Paola', 'Isabel', 'Cortes', 'Ortiz', 'paola.cortes67@outlook.com', 'Xypwbc560!', 56981652531, TO_DATE('07/03/1967','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('23.089.974-6', 'Claudio', NULL, 'Bravo', 'Castro', 'claudio.bravo03@live.cl', 'Wewqfb364!', 56974891990, TO_DATE('19/06/2003','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('22.034.872-5', 'Mauricio', 'Alexis', 'Vasquez', 'Garcia', 'mauricio.vasquez01@gmail.com', 'Eyaihp852#', 56916506153, TO_DATE('11/07/2001','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.308.539-K', 'Gloria', 'Luz', 'Munoz', 'Saavedra', 'gloria.munoz69@yahoo.com', 'Sukogt498!', 56941295333, TO_DATE('12/04/1969','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('9.762.871-8', 'Patricio', 'Orlando', 'Morales', 'Flores', 'patricio.morales66@hotmail.com', 'Cucarx204!', 56929605805, TO_DATE('22/07/1966','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('20.319.847-7', 'Ximena', 'Cecilia', 'Rivera', 'Vergara', 'ximena.rivera98@hotmail.com', 'Skkvnf522*', 56970391301, TO_DATE('01/07/1998','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.107.553-3', 'Daniel', 'Patricio', 'Munoz', 'Sandoval', 'daniel.munoz85@outlook.com', 'Zaebkm507#', 56936395465, TO_DATE('11/05/1985','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.782.805-1', 'Barbara', NULL, 'Contreras', 'Reyes', 'barbara.contreras90@gmail.com', 'Rgclnw657#', 56904566500, TO_DATE('04/08/1990','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('20.770.099-1', 'Josefa', 'Pilar', 'Alarcon', 'Bravo', 'josefa.alarcon99@hotmail.com', 'Sifgcd535#', 56969246327, TO_DATE('22/05/1999','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('17.536.165-0', 'Patricio', NULL, 'Herrera', 'Cisternas', 'patricio.herrera91@outlook.com', 'Ittjzh897&', 56901806286, TO_DATE('03/12/1991','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.036.050-7', 'Ana', 'Alejandra', 'Espinoza', 'Aravena', 'ana.espinoza75@outlook.com', 'Tvrkzq406%', 56927043259, TO_DATE('26/05/1975','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('23.429.501-2', 'Manuel', NULL, 'Mella', 'Fernandez', 'manuel.mella04@outlook.com', 'Hpdxmb907%', 56982685651, TO_DATE('19/03/2004','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.323.372-7', 'Sergio', 'Fabian', 'Alvarez', 'Cortes', 'sergio.alvarez76@gmail.com', 'Jblsje922#', 56901641100, TO_DATE('01/04/1976','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.494.940-8', 'Ignacio', 'Enrique', 'Fuentes', 'Tapia', 'ignacio.fuentes76@hotmail.com', 'Tbcfkc207$', 56983570569, TO_DATE('06/10/1976','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.182.835-5', 'Marcelo', 'Javier', 'Pizarro', 'Gutierrez', 'marcelo.pizarro82@gmail.com', 'Kgthic909*', 56939121023, TO_DATE('14/06/1982','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.832.325-4', 'Carmen', NULL, 'Castro', 'Lagos', 'carmen.castro74@outlook.com', 'Qyymhz381&', 56911550722, TO_DATE('21/04/1974','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.588.255-7', 'Ximena', 'Noemi', 'Soto', 'Castro', 'ximena.soto86@gmail.com', 'Krlboj252&', 56975393880, TO_DATE('01/10/1986','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.191.776-1', 'Ana', 'Valeria', 'Sandoval', 'Gomez', 'ana.sandoval89@gmail.com', 'Zcvgug093%', 56931571277, TO_DATE('13/05/1989','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('24.429.198-8', 'Francisco', 'Alberto', 'Vera', 'Contreras', 'francisco.vera06@live.cl', 'Gccggv777*', 56945442056, TO_DATE('01/07/2006','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('13.981.413-4', 'Maria', 'Eugenia', 'Rivera', 'Herrera', 'maria.rivera81@live.cl', 'Paavjw005!', 56931268099, TO_DATE('11/07/1981','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.783.216-4', 'Diego', 'Armando', 'Gomez', 'Castro', 'diego.gomez90@gmail.com', 'Xioxbu772$', 56914468513, TO_DATE('27/09/1990','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('17.752.933-8', 'Carolina', 'Beatriz', 'Godoy', 'Olivares', 'carolina.godoy92@live.cl', 'Iygoat527*', 56905923342, TO_DATE('16/11/1992','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('9.711.865-5', 'Juan', NULL, 'Rivera', 'Sanchez', 'juan.rivera66@yahoo.com', 'Dvmzjm619!', 56906291020, TO_DATE('02/04/1966','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('17.556.132-3', 'Raul', NULL, 'Sepulveda', 'Lagos', 'raul.sepulveda92@gmail.com', 'Lutttt782$', 56954054863, TO_DATE('20/07/1992','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.735.963-9', 'Soledad', 'Paz', 'Mella', 'Figueroa', 'soledad.mella90@gmail.com', 'Fxuuwz795$', 56905129798, TO_DATE('05/03/1990','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.819.643-5', 'Luciano', 'Ricardo', 'Rivera', 'Hernandez', 'luciano.rivera84@gmail.com', 'Qfgglb636%', 56966220785, TO_DATE('22/07/1984','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('13.500.000-0', 'Margarita', 'Rocio', 'Gonzalez', 'Olivares', 'margarita.gonzalez79@hotmail.com', 'Dcdsvd325#', 56932381799, TO_DATE('16/11/1979','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.193.497-7', 'Juan', 'Ricardo', 'Flores', 'Garrido', 'juan.flores68@outlook.com', 'Kooiwi251%', 56923717535, TO_DATE('20/03/1968','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('17.530.130-5', 'Daniel', 'Esteban', 'Castro', 'Salazar', 'daniel.castro92@gmail.com', 'Fdesae650$', 56943618814, TO_DATE('27/03/1992','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('9.637.639-1', 'Soledad', 'Paz', 'Navarro', 'Martinez', 'soledad.navarro66@hotmail.com', 'Duxhwv513!', 56936051107, TO_DATE('22/01/1966','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.983.003-4', 'Camila', 'Cecilia', 'Herrera', 'Bravo', 'camila.herrera78@hotmail.com', 'Ghmgbk728#', 56916715784, TO_DATE('03/09/1978','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('19.528.185-8', 'Jose', 'Gabriel', 'Sandoval', 'Campos', 'jose.sandoval96@gmail.com', 'Eordtf722$', 56996519107, TO_DATE('28/09/1996','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.335.673-6', 'Ana', 'Ines', 'Sandoval', 'Vega', 'ana.sandoval83@live.cl', 'Pwygrd069$', 56968762059, TO_DATE('12/01/1983','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.172.876-3', 'Francisca', NULL, 'Garcia', 'Munoz', 'francisca.garcia72@hotmail.com', 'Xlisos825#', 56931876249, TO_DATE('21/08/1972','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.981.185-0', 'Benjamin', NULL, 'Gomez', 'Salazar', 'benjamin.gomez84@outlook.com', 'Risqle635%', 56967943726, TO_DATE('21/09/1984','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('23.085.698-2', 'Andrea', NULL, 'Silva', 'Jara', 'andrea.silva03@outlook.com', 'Yrmlyj356*', 56929456892, TO_DATE('09/07/2003','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.553.259-9', 'Josefa', 'Victoria', 'Hernandez', 'Fernandez', 'josefa.hernandez87@outlook.com', 'Hngses383!', 56918389115, TO_DATE('17/01/1987','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.125.548-3', 'Hugo', 'Armando', 'Vera', 'Alarcon', 'hugo.vera88@outlook.com', 'Frjsdn588!', 56998798587, TO_DATE('12/12/1988','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.604.386-0', 'Francisco', 'Emilio', 'Orellana', 'Henriquez', 'francisco.orellana83@gmail.com', 'Utbnfm660*', 56910974503, TO_DATE('23/06/1983','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('19.002.200-5', 'Daniela', 'Victoria', 'Navarro', 'Fuentes', 'daniela.navarro95@gmail.com', 'Dbzlxf830#', 56967001170, TO_DATE('14/09/1995','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('13.812.512-2', 'Hugo', NULL, 'Rojas', 'Aravena', 'hugo.rojas81@hotmail.com', 'Fnwuvd520!', 56959022943, TO_DATE('15/01/1981','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('18.842.819-3', 'Victor', 'Emilio', 'Silva', 'Orellana', 'victor.silva95@hotmail.com', 'Msgnzf559*', 56913699090, TO_DATE('17/08/1995','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.454.130-8', 'Francisco', 'Alberto', 'Cardenas', 'Valenzuela', 'francisco.cardenas83@gmail.com', 'Ogfaom504&', 56904728691, TO_DATE('24/04/1983','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('18.313.098-6', 'Raul', 'Ramon', 'Aravena', 'Carrasco', 'raul.aravena93@gmail.com', 'Gaymdp918*', 56928134023, TO_DATE('17/12/1993','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('20.597.209-9', 'Tomas', NULL, 'Araya', 'Rojas', 'tomas.araya99@hotmail.com', 'Wydyba720&', 56910521913, TO_DATE('03/01/1999','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('21.037.485-K', 'Ximena', NULL, 'Carrasco', 'Fuentes', 'ximena.carrasco00@yahoo.com', 'Bmmdkl461*', 56930062074, TO_DATE('13/01/2000','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.765.610-4', 'Jose', 'Alberto', 'Hernandez', 'Campos', 'jose.hernandez87@gmail.com', 'Expktf699$', 56915094795, TO_DATE('04/11/1987','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('13.868.964-6', 'Valentina', 'Fernanda', 'Vera', 'Gomez', 'valentina.vera81@hotmail.com', 'Vbqetg342$', 56998000827, TO_DATE('28/06/1981','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('19.302.785-7', 'Jose', 'Armando', 'Godoy', 'Perez', 'jose.godoy95@yahoo.com', 'Zbcmzp016*', 56970628572, TO_DATE('09/11/1995','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('17.354.018-3', 'Luciano', 'Gabriel', 'Salazar', 'Saavedra', 'luciano.salazar92@gmail.com', 'Ybhxrs540$', 56969445137, TO_DATE('10/04/1992','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('13.930.772-0', 'Patricio', 'Ricardo', 'Alvarez', 'Saavedra', 'patricio.alvarez81@live.cl', 'Pczagp191!', 56994221496, TO_DATE('18/02/1981','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('24.000.830-0', 'Raul', 'Andres', 'Cortes', 'Martinez', 'raul.cortes05@outlook.com', 'Pwtcum829&', 56927838332, TO_DATE('08/10/2005','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('17.037.265-4', 'Manuel', 'Luis', 'Molina', 'Martinez', 'manuel.molina90@hotmail.com', 'Xayvyp647!', 56933439340, TO_DATE('22/11/1990','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.773.019-5', 'Matias', 'Alexis', 'Cortes', 'Bravo', 'matias.cortes84@gmail.com', 'Azgpfg071#', 56999173694, TO_DATE('10/02/1984','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('13.092.143-4', 'Diego', 'Alberto', 'Hernandez', 'Flores', 'diego.hernandez78@hotmail.com', 'Bvylzq355$', 56968309628, TO_DATE('12/12/1978','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.006.093-3', 'Margarita', 'Paz', 'Nunez', 'Godoy', 'margarita.nunez82@gmail.com', 'Ccbugd263#', 56927469637, TO_DATE('16/01/1982','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('18.629.186-7', 'Felipe', 'Javier', 'Carrasco', 'Valenzuela', 'felipe.carrasco94@yahoo.com', 'Kmxrqg817#', 56908298900, TO_DATE('10/10/1994','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.066.609-9', 'Rodrigo', 'Alberto', 'Vergara', 'Garrido', 'rodrigo.vergara88@hotmail.com', 'Useuqv756&', 56969701593, TO_DATE('02/05/1988','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.619.648-5', 'Cristian', 'Andres', 'Cisternas', 'Vera', 'cristian.cisternas90@hotmail.com', 'Zzzsra780%', 56967648283, TO_DATE('20/03/1990','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.371.880-1', 'Margarita', 'Angelica', 'Riquelme', 'Contreras', 'margarita.riquelme76@gmail.com', 'Sdjhme243$', 56922557541, TO_DATE('11/06/1976','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.158.861-K', 'Patricia', 'Andrea', 'Garrido', 'Torres', 'patricia.garrido88@hotmail.com', 'Gnoztf274$', 56900906553, TO_DATE('14/10/1988','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('21.974.229-0', 'Elena', 'Belen', 'Espinoza', 'Miranda', 'elena.espinoza01@gmail.com', 'Izrimk723&', 56958731833, TO_DATE('05/12/2001','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.519.258-2', 'Luis', NULL, 'Sanchez', 'Vasquez', 'luis.sanchez73@gmail.com', 'Ircavm499&', 56924763439, TO_DATE('13/06/1973','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('17.557.985-0', 'Jose', 'Ignacio', 'Araya', 'Torres', 'jose.araya92@gmail.com', 'Aiobhf126!', 56962307288, TO_DATE('05/06/1992','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('24.972.968-K', 'Carolina', 'Andrea', 'Silva', 'Herrera', 'carolina.silva06@hotmail.com', 'Wsqtal394!', 56922946801, TO_DATE('21/11/2006','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('23.713.475-3', 'Patricio', NULL, 'Rodriguez', 'Sepulveda', 'patricio.rodriguez05@hotmail.com', 'Tlefog964$', 56920845608, TO_DATE('24/01/2005','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('22.278.413-1', 'Valentina', 'Jimena', 'Rivera', 'Molina', 'valentina.rivera02@hotmail.com', 'Bnnvcq114$', 56912776524, TO_DATE('02/06/2002','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.126.045-2', 'Elena', NULL, 'Castro', 'Orellana', 'elena.castro88@hotmail.com', 'Ifkcfa931#', 56949071134, TO_DATE('20/09/1988','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.774.755-8', 'Rodrigo', 'Mauricio', 'Molina', 'Lagos', 'rodrigo.molina91@yahoo.com', 'Rctppy921$', 56916982660, TO_DATE('15/01/1991','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('22.484.320-8', 'Hugo', 'Mauricio', 'Vega', 'Tapia', 'hugo.vega02@yahoo.com', 'Udibqy834&', 56997822422, TO_DATE('20/06/2002','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('9.650.681-3', 'Mario', 'Emilio', 'Castillo', 'Gutierrez', 'mario.castillo65@hotmail.com', 'Irqulf546%', 56988710594, TO_DATE('07/11/1965','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('24.899.835-0', 'Camila', 'Andrea', 'Gallardo', 'Saavedra', 'camila.gallardo06@outlook.com', 'Cnjted374!', 56913598738, TO_DATE('27/12/2006','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('14.689.877-7', 'Paola', 'Alejandra', 'Vergara', 'Nunez', 'paola.vergara83@gmail.com', 'Zesulw092#', 56971480608, TO_DATE('24/11/1983','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('19.763.641-6', 'Romina', 'Eugenia', 'Miranda', 'Gutierrez', 'romina.miranda97@hotmail.com', 'Evbzfp578!', 56958800628, TO_DATE('16/08/1997','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.013.316-3', 'Fernanda', NULL, 'Vasquez', 'Flores', 'fernanda.vasquez88@gmail.com', 'Tvlgxk154%', 56978623113, TO_DATE('24/04/1988','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.843.331-7', 'Camila', 'Eugenia', 'Garcia', 'Riquelme', 'camila.garcia77@yahoo.com', 'Svjodu419*', 56910631758, TO_DATE('12/08/1977','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.585.576-K', 'Maria', 'Luz', 'Silva', 'Gomez', 'maria.silva73@hotmail.com', 'Gucgit655!', 56942430606, TO_DATE('02/08/1973','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.735.078-0', 'Valentina', 'Rocio', 'Soto', 'Carrasco', 'valentina.soto71@yahoo.com', 'Tiijjv424!', 56999856282, TO_DATE('17/01/1971','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('10.056.191-3', 'Antonia', 'Pilar', 'Navarro', 'Cortes', 'antonia.navarro68@yahoo.com', 'Hndwzw687#', 56941241506, TO_DATE('25/03/1968','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('20.678.814-3', 'Barbara', 'Paz', 'Soto', 'Ortiz', 'barbara.soto99@yahoo.com', 'Aggrws197*', 56981740525, TO_DATE('28/04/1999','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.382.031-4', 'Hugo', 'Ignacio', 'Garrido', 'Leiva', 'hugo.garrido72@gmail.com', 'Kgbwor033%', 56906301919, TO_DATE('20/08/1972','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.811.266-1', 'Veronica', NULL, 'Vergara', 'Torres', 'veronica.vergara90@gmail.com', 'Wvqwbw146*', 56983398545, TO_DATE('08/07/1990','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('12.283.859-5', 'Natalia', 'Angelica', 'Torres', 'Fernandez', 'natalia.torres76@hotmail.com', 'Oyqfyi797%', 56923490517, TO_DATE('15/01/1976','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('21.782.073-1', 'Matias', 'Orlando', 'Gutierrez', 'Orellana', 'matias.gutierrez01@gmail.com', 'Uvuupz864$', 56952715356, TO_DATE('14/07/2001','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('11.996.385-0', 'Pablo', 'Ignacio', 'Flores', 'Ortiz', 'pablo.flores74@outlook.com', 'Yywsva298*', 56953364276, TO_DATE('15/11/1974','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('20.283.208-3', 'Lorena', NULL, 'Espinoza', 'Vera', 'lorena.espinoza98@yahoo.com', 'Ffudkn210*', 56914369802, TO_DATE('26/05/1998','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('20.809.304-5', 'Pedro', 'Armando', 'Flores', 'Munoz', 'pedro.flores99@hotmail.com', 'Emfzei481$', 56938168888, TO_DATE('01/04/1999','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('24.463.476-1', 'Sebastian', 'Andres', 'Leiva', 'Mella', 'sebastian.leiva06@gmail.com', 'Cqyuoc534$', 56917460899, TO_DATE('28/05/2006','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('16.279.464-7', 'Catalina', 'Paz', 'Lagos', 'Reyes', 'catalina.lagos89@gmail.com', 'Ukfmjk965#', 56938710943, TO_DATE('26/02/1989','DD/MM/YYYY'));
INSERT INTO USUARIO (rut_usu, nom_usu, seg_nom, ape_usu, seg_ape_usu, cor_ele_usu, con_usu, tel_usu, fec_nac_usu) VALUES ('15.553.121-5', 'Claudia', 'Jimena', 'Valenzuela', 'Molina', 
'claudia.valenzuela87@gmail.com', 'Tpilpf790*', 56947113792, TO_DATE('09/03/1987','DD/MM/YYYY'));


--TRABAJADORES

INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA001', '23.027.570-K', '12 meses', 'Turno Noche');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA002', '18.448.431-5', '12 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA003', '23.317.661-3', '6 meses', 'Media Jornada');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA004', '16.021.235-7', 'Sin experiencia', 'Turno Noche');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA005', '12.853.714-7', '24 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA006', '14.465.453-6', '6 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA007', '21.817.622-4', '6 meses', 'Turno Noche');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA008', '12.432.085-2', 'Sin experiencia', 'Media Jornada');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA009', '12.169.917-6', 'Sin experiencia', 'Tiempo Completo');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA010', '11.995.090-2', '18 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA011', '14.581.492-8', '120 meses', 'Tiempo Completo');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA012', '17.081.150-K', '180 meses', 'Media Jornada');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA013', '24.223.627-0', '36 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA014', '12.166.907-2', '180 meses', 'Media Jornada');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA015', '19.558.581-4', '120 meses', 'Turno Noche');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA016', '15.119.345-5', '84 meses', 'Flexible');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA017', '18.487.217-K', '24 meses', 'Tiempo Completo');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA018', '17.670.832-8', '24 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA019', '10.147.675-8', '120 meses', 'Flexible');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA020', '11.931.341-4', '84 meses', 'Temporada');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA021', '24.410.413-4', '6 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA022', '12.412.239-2', '18 meses', 'Turno Dia');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA023', '23.227.756-4', '24 meses', 'Turno Noche');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA024', '13.493.126-4', 'Sin experiencia', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA025', '12.181.273-8', '180 meses', 'Turno Dia');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA026', '16.044.377-4', '48 meses', 'Flexible');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA027', '9.843.366-K', '84 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA028', '15.320.709-7', '36 meses', 'Flexible');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA029', '23.216.065-9', '6 meses', 'Lunes a Viernes');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA030', '21.394.827-K', '36 meses', 'Flexible');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA031', '10.189.860-1', '60 meses', 'Turno Dia');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA032', '11.907.374-K', 'Sin experiencia', 'Flexible');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA033', '15.626.465-2', '180 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA034', '16.364.637-4', '24 meses', 'Temporada');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA035', '20.919.698-0', '24 meses', 'Turno Noche');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA036', '23.712.605-K', '24 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA037', '16.574.035-1', '60 meses', 'Temporada');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA038', '11.469.580-7', '60 meses', 'Temporada');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA039', '10.333.243-5', '48 meses', 'Turno Noche');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA040', '14.750.538-8', '18 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA041', '13.941.440-3', '24 meses', 'Media Jornada');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA042', '14.539.802-9', 'Sin experiencia', 'Tiempo Completo');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA043', '22.726.482-9', '6 meses', 'Tiempo Completo');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA044', '9.610.537-1', '48 meses', 'Turno Dia');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA045', '10.408.314-5', '120 meses', 'Lunes a Viernes');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA046', '10.157.684-1', '240 meses', 'Turno Noche');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA047', '20.748.234-K', '60 meses', 'Fin de Semana');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA048', '18.538.652-K', '60 meses', 'Lunes a Viernes');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA049', '21.000.000-3', '24 meses', 'Flexible');
INSERT INTO TRABAJADOR (id_tra, rut_usu, exp_tra, disp_tra) VALUES ('TRA050', '17.783.312-6', '48 meses', 'Lunes a Viernes');

--EMPLEADORES

INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP001', '14.173.047-9', 'Fruticola Valle Fertil', 56929987322);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP002', '16.002.861-0', 'Fundo Del Valle', 56227483980);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP003', '16.261.346-4', 'Packing San Rafael', 56724930672);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP004', '23.119.951-9', 'Fundo La Pradera', 56753971210);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP005', '16.551.219-7', 'Fruticola Santa Marta', 56716159743);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP006', '21.707.808-3', 'Agroexport El Sauce', 56739089590);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP007', '22.536.214-9', 'Agroindustrial Las Vertientes', 56739650140);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP008', '22.203.046-3', 'Hacienda Los Andes', 56758302603);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP009', '10.360.273-4', 'Hacienda Las Nieves', 56731581363);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP010', '15.005.995-K', 'Packing San Jose', 56222179198);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP011', '19.924.164-8', 'Hacienda San Antonio', 56724109272);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP012', '14.591.430-2', 'Hacienda Vista Hermosa', 56732170258);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP013', '18.268.709-K', 'Hacienda El Cerezo', 56722920240);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP014', '20.790.195-4', 'Agroindustrial Los Perales', 56753513896);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP015', '13.802.965-4', 'Viveros El Peumo', 56229594330);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP016', '10.320.819-K', 'Hacienda El Molino', 56900310430);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP017', '11.736.853-K', 'Agroindustrial Los Naranjos', 56753698478);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP018', '11.818.445-9', 'Hacienda La Cabana', 56726356069);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP019', '24.041.471-6', 'Agroexport Los Boldos', 56939644555);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP020', '9.455.020-3', 'Vinedos Los Alamos', 56220091764);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP021', '21.512.888-1', 'Agricola Las Camelias', 56753621964);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP022', '15.641.247-3', 'Packing El Almendro', 56754268722);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP023', '22.453.536-8', 'Packing Santa Rosa', 56229213800);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP024', '10.485.529-6', 'Vinedos El Progreso', 56711498356);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP025', '12.022.355-0', 'Hacienda La Colina', 56733826623);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP026', '19.823.817-1', 'Hacienda El Litre', 56726417277);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP027', '15.349.026-0', 'Fundo Tres Esquinas', 56731563018);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP028', '18.541.601-1', 'Vinedos Las Palmas', 56717750275);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP029', '21.746.845-0', 'Viveros Buenavista', 56226737909);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP030', '9.618.531-6', 'Agroexport Rio Claro', 56714180565);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP031', '20.655.954-3', 'Huerto El Guindo', 56733908791);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP032', '18.966.066-9', 'Packing Rinconada', 56739957398);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP033', '20.687.341-8', 'Huerto El Roble', 56220457408);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP034', '21.033.433-5', 'Fundo La Esperanza', 56737137115);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP035', '9.658.293-5', 'Viveros Santa Elena', 56969490252);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP036', '18.862.757-9', 'Viveros San Miguel', 56915926986);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP037', '10.374.154-8', 'Vinedos Cerro Alto', 56719552556);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP038', '10.674.730-K', 'Agricola El Trebol', 56229548546);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP039', '15.255.411-7', 'Fundo Los Quillayes', 56224984243);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP040', '10.908.925-7', 'Fruticola El Encanto', 56223169170);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP041', '10.657.770-6', 'Packing Los Castanos', 56712633617);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP042', '16.421.020-0', 'Fundo La Union', 56226778068);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP043', '14.086.034-4', 'Hacienda Los Maitenes', 56715852255);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP044', '14.981.594-5', 'Agroindustrial Maule Sur', 56719631681);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP045', '21.364.485-8', 'Packing El Manzano', 56721272084);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP046', '14.376.343-9', 'Agroindustrial Nueva Aurora', 56714602699);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP047', '16.076.598-4', 'Fundo Norte Verde', 56957561010);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP048', '10.059.566-4', 'Viveros Los Olivos', 56225511289);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP049', '22.153.712-2', 'Fundo Del Sol', 56220947345);
INSERT INTO EMPLEADOR (id_emp, rut_usu, nom_emp, tel_emp) VALUES ('EMP050', '12.159.472-2', 'Agroexport El Maqui', 56716078147);

--OFERTA TRABAJO

INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE001', 'EMP034', 'COM022', 'CAT005', 'CUL008', 'CLI004', 'Aplicador Fitosanitario', 'Se requiere aplicador fitosanitario para aplicacion de fitosanitarios con equipo de proteccion en la comuna de Los Andes. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 735000, TO_DATE('03/01/2026','DD/MM/YYYY'), '07:30-16:30', TO_DATE('16/01/2026','DD/MM/YYYY'), TO_DATE('11/04/2026','DD/MM/YYYY'), 5, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE002', 'EMP029', 'COM017', 'CAT006', 'CUL003', 'CLI001', 'Operario de Packing', 'Se requiere operario de packing para seleccion y embalaje de fruta en la comuna de Melipilla. Jornada 06:30-15:30, contrato por temporada. Se valora experiencia previa.', 655000, TO_DATE('30/10/2026','DD/MM/YYYY'), '06:30-15:30', TO_DATE('16/11/2026','DD/MM/YYYY'), TO_DATE('05/02/2027','DD/MM/YYYY'), 29, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE003', 'EMP014', 'COM014', 'CAT002', 'CUL011', 'CLI004', 'Cosechero de Cebolla', 'Se requiere cosechero de cebolla para cosecha de hortalizas en la comuna de Romeral. Jornada 07:00-16:00, contrato por temporada. Se valora experiencia previa.', 575000, TO_DATE('05/02/2026','DD/MM/YYYY'), '07:00-16:00', TO_DATE('25/02/2026','DD/MM/YYYY'), TO_DATE('18/04/2026','DD/MM/YYYY'), 8, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE004', 'EMP014', 'COM007', 'CAT004', 'CUL005', 'CLI001', 'Encargado de Riego', 'Se requiere encargado de riego para operacion y control de riego tecnificado en la comuna de Santa Cruz. Jornada 09:00-18:00, contrato por temporada. Se valora experiencia previa.', 655000, TO_DATE('31/03/2026','DD/MM/YYYY'), '09:00-18:00', TO_DATE('06/04/2026','DD/MM/YYYY'), TO_DATE('14/05/2026','DD/MM/YYYY'), 1, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE005', 'EMP028', 'COM018', 'CAT006', 'CUL002', 'CLI002', 'Operario de Packing', 'Se requiere operario de packing para seleccion y embalaje de fruta en la comuna de Buin. Jornada 09:00-18:00, contrato por temporada. Se valora experiencia previa.', 650000, TO_DATE('30/01/2026','DD/MM/YYYY'), '09:00-18:00', TO_DATE('18/02/2026','DD/MM/YYYY'), TO_DATE('24/04/2026','DD/MM/YYYY'), 26, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE006', 'EMP024', 'COM013', 'CAT010', 'CUL004', 'CLI001', 'Supervisor de Cuadrilla', 'Se requiere supervisor de cuadrilla para supervision de cuadrillas de trabajo en la comuna de Molina. Jornada 08:00-17:00, contrato por temporada. Se valora experiencia previa.', 945000, TO_DATE('30/10/2026','DD/MM/YYYY'), '08:00-17:00', TO_DATE('23/11/2026','DD/MM/YYYY'), TO_DATE('11/01/2027','DD/MM/YYYY'), 2, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE007', 'EMP013', 'COM009', 'CAT002', 'CUL011', 'CLI003', 'Cosechero de Cebolla', 'Se requiere cosechero de cebolla para cosecha de hortalizas en la comuna de Pichilemu. Jornada 07:00-16:00, contrato por temporada. Se valora experiencia previa.', 600000, TO_DATE('24/10/2026','DD/MM/YYYY'), '07:00-16:00', TO_DATE('07/11/2026','DD/MM/YYYY'), TO_DATE('20/01/2027','DD/MM/YYYY'), 13, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE008', 'EMP022', 'COM015', 'CAT006', 'CUL005', 'CLI004', 'Operario de Packing', 'Se requiere operario de packing para seleccion y embalaje de fruta en la comuna de Linares. Jornada 08:00-17:00, contrato por temporada. Se valora experiencia previa.', 680000, TO_DATE('21/02/2026','DD/MM/YYYY'), '08:00-17:00', TO_DATE('05/03/2026','DD/MM/YYYY'), TO_DATE('28/04/2026','DD/MM/YYYY'), 19, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE009', 'EMP015', 'COM021', 'CAT009', 'CUL001', 'CLI002', 'Tractorista', 'Se requiere tractorista para manejo de tractor e implementos agricolas en la comuna de San Felipe. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 660000, TO_DATE('12/02/2026','DD/MM/YYYY'), '07:30-16:30', TO_DATE('25/02/2026','DD/MM/YYYY'), TO_DATE('13/05/2026','DD/MM/YYYY'), 1, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE010', 'EMP031', 'COM002', 'CAT008', NULL, NULL, 'Ordenador de Ganado Lechero', 'Se requiere ordenador de ganado lechero para ordena y cuidado de ganado lechero en la comuna de Rengo. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 715000, TO_DATE('20/08/2026','DD/MM/YYYY'), '07:30-16:30', TO_DATE('07/09/2026','DD/MM/YYYY'), TO_DATE('28/11/2026','DD/MM/YYYY'), 2, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE011', 'EMP003', 'COM013', 'CAT008', NULL, 'CLI001', 'Ordenador de Ganado Lechero', 'Se requiere ordenador de ganado lechero para ordena y cuidado de ganado lechero en la comuna de Molina. Jornada 06:00-14:00, contrato por temporada. Se valora experiencia previa.', 700000, TO_DATE('30/10/2026','DD/MM/YYYY'), '06:00-14:00', TO_DATE('07/12/2026','DD/MM/YYYY'), TO_DATE('19/01/2027','DD/MM/YYYY'), 3, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE012', 'EMP017', 'COM010', 'CAT005', 'CUL004', 'CLI004', 'Aplicador Fitosanitario', 'Se requiere aplicador fitosanitario para aplicacion de fitosanitarios con equipo de proteccion en la comuna de Talca. Jornada 06:30-15:30, contrato por temporada. Se valora experiencia previa.', 775000, TO_DATE('19/10/2026','DD/MM/YYYY'), '06:30-15:30', TO_DATE('08/11/2026','DD/MM/YYYY'), TO_DATE('02/02/2027','DD/MM/YYYY'), 4, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE013', 'EMP022', 'COM001', 'CAT009', 'CUL010', 'CLI001', 'Tractorista', 'Se requiere tractorista para manejo de tractor e implementos agricolas en la comuna de Rancagua. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 695000, TO_DATE('26/10/2026','DD/MM/YYYY'), '07:30-16:30', TO_DATE('02/11/2026','DD/MM/YYYY'), TO_DATE('01/01/2027','DD/MM/YYYY'), 3, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE014', 'EMP019', 'COM011', 'CAT002', 'CUL011', 'CLI002', 'Cosechero de Cebolla', 'Se requiere cosechero de cebolla para cosecha de hortalizas en la comuna de San Clemente. Jornada 09:00-18:00, contrato por temporada. Se valora experiencia previa.', 680000, TO_DATE('26/01/2026','DD/MM/YYYY'), '09:00-18:00', TO_DATE('09/02/2026','DD/MM/YYYY'), TO_DATE('30/03/2026','DD/MM/YYYY'), 15, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE015', 'EMP022', 'COM009', 'CAT004', NULL, 'CLI002', 'Encargado de Riego', 'Se requiere encargado de riego para operacion y control de riego tecnificado en la comuna de Pichilemu. Jornada 07:00-16:00, contrato por temporada. Se valora experiencia previa.', 790000, TO_DATE('30/03/2026','DD/MM/YYYY'), '07:00-16:00', TO_DATE('08/04/2026','DD/MM/YYYY'), TO_DATE('01/07/2026','DD/MM/YYYY'), 3, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE016', 'EMP026', 'COM010', 'CAT005', 'CUL001', 'CLI002', 'Aplicador Fitosanitario', 'Se requiere aplicador fitosanitario para aplicacion de fitosanitarios con equipo de proteccion en la comuna de Talca. Jornada 09:00-18:00, contrato por temporada. Se valora experiencia previa.', 715000, TO_DATE('26/02/2026','DD/MM/YYYY'), '09:00-18:00', TO_DATE('18/03/2026','DD/MM/YYYY'), TO_DATE('16/06/2026','DD/MM/YYYY'), 4, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE017', 'EMP031', 'COM020', 'CAT010', 'CUL007', 'CLI001', 'Supervisor de Cuadrilla', 'Se requiere supervisor de cuadrilla para supervision de cuadrillas de trabajo en la comuna de Quillota. Jornada 07:00-16:00, contrato por temporada. Se valora experiencia previa.', 870000, TO_DATE('11/02/2026','DD/MM/YYYY'), '07:00-16:00', TO_DATE('22/02/2026','DD/MM/YYYY'), TO_DATE('28/04/2026','DD/MM/YYYY'), 2, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE018', 'EMP021', 'COM012', 'CAT006', 'CUL004', 'CLI001', 'Operario de Packing', 'Se requiere operario de packing para seleccion y embalaje de fruta en la comuna de Curico. Jornada 07:00-16:00, contrato por temporada. Se valora experiencia previa.', 555000, TO_DATE('30/10/2026','DD/MM/YYYY'), '07:00-16:00', TO_DATE('14/11/2026','DD/MM/YYYY'), TO_DATE('31/12/2026','DD/MM/YYYY'), 27, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE019', 'EMP014', 'COM008', 'CAT012', 'CUL012', 'CLI004', 'Sembrador', 'Se requiere sembrador para siembra y preparacion de suelo en la comuna de Nancagua. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 590000, TO_DATE('29/09/2026','DD/MM/YYYY'), '07:30-16:30', TO_DATE('05/10/2026','DD/MM/YYYY'), TO_DATE('23/11/2026','DD/MM/YYYY'), 6, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE020', 'EMP007', 'COM010', 'CAT011', NULL, NULL, 'Ayudante de Bodega Agricola', 'Se requiere ayudante de bodega agricola para orden y despacho de insumos en bodega en la comuna de Talca. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 615000, TO_DATE('29/08/2026','DD/MM/YYYY'), '07:30-16:30', TO_DATE('05/09/2026','DD/MM/YYYY'), TO_DATE('06/10/2026','DD/MM/YYYY'), 4, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE021', 'EMP020', 'COM013', 'CAT012', 'CUL012', 'CLI001', 'Sembrador', 'Se requiere sembrador para siembra y preparacion de suelo en la comuna de Molina. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 565000, TO_DATE('07/03/2026','DD/MM/YYYY'), '07:30-16:30', TO_DATE('22/03/2026','DD/MM/YYYY'), TO_DATE('06/05/2026','DD/MM/YYYY'), 7, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE022', 'EMP012', 'COM009', 'CAT011', NULL, NULL, 'Ayudante de Bodega Agricola', 'Se requiere ayudante de bodega agricola para orden y despacho de insumos en bodega en la comuna de Pichilemu. Jornada 07:00-16:00, contrato por temporada. Se valora experiencia previa.', 605000, TO_DATE('03/06/2026','DD/MM/YYYY'), '07:00-16:00', TO_DATE('20/06/2026','DD/MM/YYYY'), TO_DATE('01/08/2026','DD/MM/YYYY'), 2, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE023', 'EMP035', 'COM019', 'CAT001', 'CUL003', 'CLI002', 'Cosechero de Cerezas', 'Se requiere cosechero de cerezas para cosecha manual de fruta en la comuna de Paine. Jornada 08:00-17:00, contrato por temporada. Se valora experiencia previa.', 640000, TO_DATE('30/10/2026','DD/MM/YYYY'), '08:00-17:00', TO_DATE('15/12/2026','DD/MM/YYYY'), TO_DATE('22/01/2027','DD/MM/YYYY'), 21, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE024', 'EMP019', 'COM007', 'CAT011', NULL, 'CLI002', 'Ayudante de Bodega Agricola', 'Se requiere ayudante de bodega agricola para orden y despacho de insumos en bodega en la comuna de Santa Cruz. Jornada 06:30-15:30, contrato por temporada. Se valora experiencia previa.', 630000, TO_DATE('24/07/2026','DD/MM/YYYY'), '06:30-15:30', TO_DATE('02/08/2026','DD/MM/YYYY'), TO_DATE('26/10/2026','DD/MM/YYYY'), 3, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE025', 'EMP006', 'COM012', 'CAT001', 'CUL007', 'CLI002', 'Cosechero de Ciruelas', 'Se requiere cosechero de ciruelas para cosecha manual de fruta en la comuna de Curico. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 645000, TO_DATE('03/02/2026','DD/MM/YYYY'), '07:30-16:30', TO_DATE('15/02/2026','DD/MM/YYYY'), TO_DATE('03/04/2026','DD/MM/YYYY'), 18, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE026', 'EMP012', 'COM008', 'CAT001', 'CUL002', 'CLI002', 'Cosechero de Manzanas', 'Se requiere cosechero de manzanas para cosecha manual de fruta en la comuna de Nancagua. Jornada 06:30-15:30, contrato por temporada. Se valora experiencia previa.', 560000, TO_DATE('04/03/2026','DD/MM/YYYY'), '06:30-15:30', TO_DATE('22/03/2026','DD/MM/YYYY'), TO_DATE('12/05/2026','DD/MM/YYYY'), 13, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE027', 'EMP013', 'COM009', 'CAT002', 'CUL009', 'CLI003', 'Cosechero de Choclo', 'Se requiere cosechero de choclo para cosecha de hortalizas en la comuna de Pichilemu. Jornada 06:00-14:00, contrato por temporada. Se valora experiencia previa.', 665000, TO_DATE('17/03/2026','DD/MM/YYYY'), '06:00-14:00', TO_DATE('25/03/2026','DD/MM/YYYY'), TO_DATE('08/06/2026','DD/MM/YYYY'), 17, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE028', 'EMP002', 'COM013', 'CAT012', 'CUL012', 'CLI001', 'Sembrador', 'Se requiere sembrador para siembra y preparacion de suelo en la comuna de Molina. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 665000, TO_DATE('26/03/2026','DD/MM/YYYY'), '07:30-16:30', TO_DATE('03/04/2026','DD/MM/YYYY'), TO_DATE('24/05/2026','DD/MM/YYYY'), 20, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE029', 'EMP024', 'COM012', 'CAT001', 'CUL007', 'CLI002', 'Cosechero de Ciruelas', 'Se requiere cosechero de ciruelas para cosecha manual de fruta en la comuna de Curico. Jornada 06:00-14:00, contrato por temporada. Se valora experiencia previa.', 620000, TO_DATE('07/02/2026','DD/MM/YYYY'), '06:00-14:00', TO_DATE('16/02/2026','DD/MM/YYYY'), TO_DATE('21/03/2026','DD/MM/YYYY'), 27, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE030', 'EMP007', 'COM006', 'CAT007', 'CUL001', 'CLI002', 'Vendimiador', 'Se requiere vendimiador para vendimia manual en la comuna de Chimbarongo. Jornada 09:00-18:00, contrato por temporada. Se valora experiencia previa.', 700000, TO_DATE('20/02/2026','DD/MM/YYYY'), '09:00-18:00', TO_DATE('04/03/2026','DD/MM/YYYY'), TO_DATE('08/05/2026','DD/MM/YYYY'), 28, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE031', 'EMP026', 'COM010', 'CAT007', 'CUL001', 'CLI004', 'Vendimiador', 'Se requiere vendimiador para vendimia manual en la comuna de Talca. Jornada 06:30-15:30, contrato por temporada. Se valora experiencia previa.', 640000, TO_DATE('22/02/2026','DD/MM/YYYY'), '06:30-15:30', TO_DATE('13/03/2026','DD/MM/YYYY'), TO_DATE('16/05/2026','DD/MM/YYYY'), 29, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE032', 'EMP019', 'COM016', 'CAT003', 'CUL001', 'CLI001', 'Podador de Vid', 'Se requiere podador de vid para poda de formacion y produccion en la comuna de Parral. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 750000, TO_DATE('27/01/2026','DD/MM/YYYY'), '07:30-16:30', TO_DATE('05/02/2026','DD/MM/YYYY'), TO_DATE('06/04/2026','DD/MM/YYYY'), 5, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE033', 'EMP020', 'COM017', 'CAT005', 'CUL003', 'CLI001', 'Aplicador Fitosanitario', 'Se requiere aplicador fitosanitario para aplicacion de fitosanitarios con equipo de proteccion en la comuna de Melipilla. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 805000, TO_DATE('30/10/2026','DD/MM/YYYY'), '07:30-16:30', TO_DATE('17/12/2026','DD/MM/YYYY'), TO_DATE('28/02/2027','DD/MM/YYYY'), 3, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE034', 'EMP013', 'COM005', 'CAT004', NULL, NULL, 'Encargado de Riego', 'Se requiere encargado de riego para operacion y control de riego tecnificado en la comuna de San Fernando. Jornada 06:30-15:30, contrato por temporada. Se valora experiencia previa.', 735000, TO_DATE('06/08/2026','DD/MM/YYYY'), '06:30-15:30', TO_DATE('11/08/2026','DD/MM/YYYY'), TO_DATE('11/10/2026','DD/MM/YYYY'), 2, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE035', 'EMP008', 'COM013', 'CAT003', 'CUL007', 'CLI001', 'Podador de Frutales', 'Se requiere podador de frutales para poda de formacion y produccion en la comuna de Molina. Jornada 07:30-16:30, contrato por temporada. Se valora experiencia previa.', 725000, TO_DATE('30/12/2025','DD/MM/YYYY'), '07:30-16:30', TO_DATE('07/01/2026','DD/MM/YYYY'), TO_DATE('25/03/2026','DD/MM/YYYY'), 12, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE036', 'EMP030', 'COM001', 'CAT004', NULL, 'CLI001', 'Encargado de Riego', 'Se requiere encargado de riego para operacion y control de riego tecnificado en la comuna de Rancagua. Jornada 07:00-16:00, contrato por temporada. Se valora experiencia previa.', 670000, TO_DATE('11/02/2026','DD/MM/YYYY'), '07:00-16:00', TO_DATE('25/02/2026','DD/MM/YYYY'), TO_DATE('18/05/2026','DD/MM/YYYY'), 1, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE037', 'EMP013', 'COM018', 'CAT009', 'CUL001', 'CLI001', 'Tractorista', 'Se requiere tractorista para manejo de tractor e implementos agricolas en la comuna de Buin. Jornada 06:00-14:00, contrato por temporada. Se valora experiencia previa.', 780000, TO_DATE('01/02/2026','DD/MM/YYYY'), '06:00-14:00', TO_DATE('08/02/2026','DD/MM/YYYY'), TO_DATE('02/04/2026','DD/MM/YYYY'), 4, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE038', 'EMP022', 'COM011', 'CAT010', 'CUL005', 'CLI001', 'Supervisor de Cuadrilla', 'Se requiere supervisor de cuadrilla para supervision de cuadrillas de trabajo en la comuna de San Clemente. Jornada 09:00-18:00, contrato por temporada. Se valora experiencia previa.', 925000, TO_DATE('28/03/2026','DD/MM/YYYY'), '09:00-18:00', TO_DATE('04/04/2026','DD/MM/YYYY'), TO_DATE('10/05/2026','DD/MM/YYYY'), 1, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE039', 'EMP029', 'COM008', 'CAT007', 'CUL001', 'CLI001', 'Vendimiador', 'Se requiere vendimiador para vendimia manual en la comuna de Nancagua. Jornada 06:00-14:00, contrato por temporada. Se valora experiencia previa.', 630000, TO_DATE('22/02/2026','DD/MM/YYYY'), '06:00-14:00', TO_DATE('03/03/2026','DD/MM/YYYY'), TO_DATE('27/04/2026','DD/MM/YYYY'), 13, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE040', 'EMP026', 'COM022', 'CAT003', 'CUL005', 'CLI001', 'Podador de Frutales', 'Se requiere podador de frutales para poda de formacion y produccion en la comuna de Los Andes. Jornada 06:30-15:30, contrato por temporada. Se valora experiencia previa.', 710000, TO_DATE('09/04/2026','DD/MM/YYYY'), '06:30-15:30', TO_DATE('25/04/2026','DD/MM/YYYY'), TO_DATE('27/06/2026','DD/MM/YYYY'), 9, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE041', 'EMP004', 'COM005', 'CAT011', NULL, 'CLI001', 'Ayudante de Bodega Agricola', 'Se requiere ayudante de bodega agricola para orden y despacho de insumos en bodega en la comuna de San Fernando. Jornada 07:00-16:00, contrato por temporada. Se valora experiencia previa.', 570000, TO_DATE('30/10/2026','DD/MM/YYYY'), '07:00-16:00', TO_DATE('01/12/2026','DD/MM/YYYY'), TO_DATE('28/02/2027','DD/MM/YYYY'), 5, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE042', 'EMP008', 'COM011', 'CAT012', 'CUL010', 'CLI002', 'Sembrador', 'Se requiere sembrador para siembra y preparacion de suelo en la comuna de San Clemente. Jornada 08:00-17:00, contrato por temporada. Se valora experiencia previa.', 595000, TO_DATE('30/10/2026','DD/MM/YYYY'), '08:00-17:00', TO_DATE('07/12/2026','DD/MM/YYYY'), TO_DATE('20/01/2027','DD/MM/YYYY'), 19, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE043', 'EMP018', 'COM022', 'CAT009', 'CUL001', 'CLI002', 'Tractorista', 'Se requiere tractorista para manejo de tractor e implementos agricolas en la comuna de Los Andes. Jornada 06:00-14:00, contrato por temporada. Se valora experiencia previa.', 735000, TO_DATE('24/01/2026','DD/MM/YYYY'), '06:00-14:00', TO_DATE('09/02/2026','DD/MM/YYYY'), TO_DATE('22/04/2026','DD/MM/YYYY'), 4, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE044', 'EMP007', 'COM018', 'CAT003', 'CUL002', 'CLI004', 'Podador de Frutales', 'Se requiere podador de frutales para poda de formacion y produccion en la comuna de Buin. Jornada 06:00-14:00, contrato por temporada. Se valora experiencia previa.', 725000, TO_DATE('08/03/2026','DD/MM/YYYY'), '06:00-14:00', TO_DATE('14/03/2026','DD/MM/YYYY'), TO_DATE('14/04/2026','DD/MM/YYYY'), 11, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE045', 'EMP008', 'COM008', 'CAT008', NULL, 'CLI001', 'Ordenador de Ganado Lechero', 'Se requiere ordenador de ganado lechero para ordena y cuidado de ganado lechero en la comuna de Nancagua. Jornada 07:00-16:00, contrato por temporada. Se valora experiencia previa.', 775000, TO_DATE('14/06/2026','DD/MM/YYYY'), '07:00-16:00', TO_DATE('03/07/2026','DD/MM/YYYY'), TO_DATE('02/09/2026','DD/MM/YYYY'), 1, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE046', 'EMP013', 'COM006', 'CAT010', 'CUL007', 'CLI002', 'Supervisor de Cuadrilla', 'Se requiere supervisor de cuadrilla para supervision de cuadrillas de trabajo en la comuna de Chimbarongo. Jornada 08:00-17:00, contrato por temporada. Se valora experiencia previa.', 825000, TO_DATE('08/02/2026','DD/MM/YYYY'), '08:00-17:00', TO_DATE('25/02/2026','DD/MM/YYYY'), TO_DATE('13/04/2026','DD/MM/YYYY'), 2, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE047', 'EMP013', 'COM012', 'CAT002', 'CUL009', 'CLI001', 'Cosechero de Choclo', 'Se requiere cosechero de choclo para cosecha de hortalizas en la comuna de Curico. Jornada 06:00-14:00, contrato por temporada. Se valora experiencia previa.', 560000, TO_DATE('17/10/2026','DD/MM/YYYY'), '06:00-14:00', TO_DATE('06/11/2026','DD/MM/YYYY'), TO_DATE('20/12/2026','DD/MM/YYYY'), 25, 'A');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE048', 'EMP022', 'COM016', 'CAT008', NULL, 'CLI001', 'Ordenador de Ganado Lechero', 'Se requiere ordenador de ganado lechero para ordena y cuidado de ganado lechero en la comuna de Parral. Jornada 07:00-16:00, contrato por temporada. Se valora experiencia previa.', 725000, TO_DATE('15/05/2026','DD/MM/YYYY'), '07:00-16:00', TO_DATE('23/05/2026','DD/MM/YYYY'), TO_DATE('23/06/2026','DD/MM/YYYY'), 4, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE049', 'EMP011', 'COM003', 'CAT007', 'CUL001', 'CLI002', 'Vendimiador', 'Se requiere vendimiador para vendimia manual en la comuna de Machali. Jornada 08:00-17:00, contrato por temporada. Se valora experiencia previa.', 660000, TO_DATE('29/01/2026','DD/MM/YYYY'), '08:00-17:00', TO_DATE('17/02/2026','DD/MM/YYYY'), TO_DATE('28/04/2026','DD/MM/YYYY'), 19, 'I');
INSERT INTO OFERTA_TRABAJO (id_ofe, id_emp, id_com, id_cat, id_cul, id_cli, tit_ofe, desc_ofe, sal_ofe, fec_pub_ofe, hor_ofe, fec_ini_ofe, fec_ter_ofe, cup_ofe, est_ofe) VALUES ('OFE050', 'EMP010', 'COM005', 'CAT001', 'CUL005', 'CLI002', 'Cosechero de Kiwi', 'Se requiere cosechero de kiwi para cosecha manual de fruta en la comuna de San Fernando. Jornada 07:00-16:00, contrato por temporada. Se valora experiencia previa.', 625000, TO_DATE('06/03/2026','DD/MM/YYYY'), '07:00-16:00', TO_DATE('20/03/2026','DD/MM/YYYY'), TO_DATE('12/05/2026','DD/MM/YYYY'), 12, 'I');


INSERT INTO ESPECIALIDAD (id_esp, nom_esp, est_act_esp, id_cat) VALUES ('ESP001', 'Cosechero de Fruta Fina', 1, 'CAT001');
INSERT INTO ESPECIALIDAD (id_esp, nom_esp, est_act_esp, id_cat) VALUES ('ESP002', 'Cosechero de Hortalizas', 1, 'CAT002');
INSERT INTO ESPECIALIDAD (id_esp, nom_esp, est_act_esp, id_cat) VALUES ('ESP003', 'Podador de Frutales', 1, 'CAT003');
INSERT INTO ESPECIALIDAD (id_esp, nom_esp, est_act_esp, id_cat) VALUES ('ESP004', 'Regador Tecnificado', 1, 'CAT004');
INSERT INTO ESPECIALIDAD (id_esp, nom_esp, est_act_esp, id_cat) VALUES ('ESP005', 'Aplicador Fitosanitario Certificado', 1, 'CAT005');
INSERT INTO ESPECIALIDAD (id_esp, nom_esp, est_act_esp, id_cat) VALUES ('ESP006', 'Embalador de Fruta', 0, 'CAT006');
INSERT INTO ESPECIALIDAD (id_esp, nom_esp, est_act_esp, id_cat) VALUES ('ESP007', 'Vendimiador Experto', 1, 'CAT007');
INSERT INTO ESPECIALIDAD (id_esp, nom_esp, est_act_esp, id_cat) VALUES ('ESP008', 'Ordenador de Ganado', 1, 'CAT008');
INSERT INTO ESPECIALIDAD (id_esp, nom_esp, est_act_esp, id_cat) VALUES ('ESP009', 'Operador de Tractor', 1, 'CAT009');
INSERT INTO ESPECIALIDAD (id_esp, nom_esp, est_act_esp, id_cat) VALUES ('ESP010', 'Supervisor de Cuadrilla', 1, 'CAT010');

INSERT INTO BUS_ACERCAMIENTO (id_ruta, id_ofe, lug_rec_ruta, hor_sal_ruta, cup_dis_ruta) VALUES ('BUS001', 'OFE002', 'Plaza de Melipilla', '05:30', 30);
INSERT INTO BUS_ACERCAMIENTO (id_ruta, id_ofe, lug_rec_ruta, hor_sal_ruta, cup_dis_ruta) VALUES ('BUS002', 'OFE006', 'Plaza de Molina', '07:00', 25);
INSERT INTO BUS_ACERCAMIENTO (id_ruta, id_ofe, lug_rec_ruta, hor_sal_ruta, cup_dis_ruta) VALUES ('BUS003', 'OFE007', 'Plaza de Pichilemu', '06:00', 20);
INSERT INTO BUS_ACERCAMIENTO (id_ruta, id_ofe, lug_rec_ruta, hor_sal_ruta, cup_dis_ruta) VALUES ('BUS004', 'OFE010', 'Plaza de Rengo', '06:30', 35);
INSERT INTO BUS_ACERCAMIENTO (id_ruta, id_ofe, lug_rec_ruta, hor_sal_ruta, cup_dis_ruta) VALUES ('BUS005', 'OFE011', 'Plaza de Molina', '05:00', 15);
INSERT INTO BUS_ACERCAMIENTO (id_ruta, id_ofe, lug_rec_ruta, hor_sal_ruta, cup_dis_ruta) VALUES ('BUS006', 'OFE012', 'Terminal de Talca', '05:30', 40);
INSERT INTO BUS_ACERCAMIENTO (id_ruta, id_ofe, lug_rec_ruta, hor_sal_ruta, cup_dis_ruta) VALUES ('BUS007', 'OFE013', 'Plaza de Rancagua', '06:30', 30);
INSERT INTO BUS_ACERCAMIENTO (id_ruta, id_ofe, lug_rec_ruta, hor_sal_ruta, cup_dis_ruta) VALUES ('BUS008', 'OFE018', 'Terminal de Curico', '06:00', 25);
INSERT INTO BUS_ACERCAMIENTO (id_ruta, id_ofe, lug_rec_ruta, hor_sal_ruta, cup_dis_ruta) VALUES ('BUS009', 'OFE019', 'Plaza de Nancagua', '06:30', 20);
INSERT INTO BUS_ACERCAMIENTO (id_ruta, id_ofe, lug_rec_ruta, hor_sal_ruta, cup_dis_ruta) VALUES ('BUS010', 'OFE023', 'Plaza de Paine', '07:00', 32);

INSERT INTO POSTULACION (id_pos, id_tra, id_ofe, fec_pos, est_pos) VALUES ('POS001', 'TRA001', 'OFE020', TO_DATE('02/09/2026','DD/MM/YYYY'), 'Aceptada');
INSERT INTO POSTULACION (id_pos, id_tra, id_ofe, fec_pos, est_pos) VALUES ('POS002', 'TRA002', 'OFE034', TO_DATE('09/08/2026','DD/MM/YYYY'), 'Aceptada');
INSERT INTO POSTULACION (id_pos, id_tra, id_ofe, fec_pos, est_pos) VALUES ('POS003', 'TRA005', 'OFE022', TO_DATE('10/06/2026','DD/MM/YYYY'), 'Aceptada');
INSERT INTO POSTULACION (id_pos, id_tra, id_ofe, fec_pos, est_pos) VALUES ('POS004', 'TRA010', 'OFE015', TO_DATE('02/04/2026','DD/MM/YYYY'), 'Aceptada');
INSERT INTO POSTULACION (id_pos, id_tra, id_ofe, fec_pos, est_pos) VALUES ('POS005', 'TRA011', 'OFE016', TO_DATE('03/03/2026','DD/MM/YYYY'), 'Aceptada');
INSERT INTO POSTULACION (id_pos, id_tra, id_ofe, fec_pos, est_pos) VALUES ('POS006', 'TRA004', 'OFE024', TO_DATE('28/07/2026','DD/MM/YYYY'), 'Rechazada');
INSERT INTO POSTULACION (id_pos, id_tra, id_ofe, fec_pos, est_pos) VALUES ('POS007', 'TRA003', 'OFE010', TO_DATE('25/08/2026','DD/MM/YYYY'), 'En Revision');
INSERT INTO POSTULACION (id_pos, id_tra, id_ofe, fec_pos, est_pos) VALUES ('POS008', 'TRA012', 'OFE019', TO_DATE('02/10/2026','DD/MM/YYYY'), 'En Revision');
INSERT INTO POSTULACION (id_pos, id_tra, id_ofe, fec_pos, est_pos) VALUES ('POS009', 'TRA013', 'OFE012', TO_DATE('22/10/2026','DD/MM/YYYY'), 'Pendiente');
INSERT INTO POSTULACION (id_pos, id_tra, id_ofe, fec_pos, est_pos) VALUES ('POS010', 'TRA006', 'OFE013', TO_DATE('28/10/2026','DD/MM/YYYY'), 'Pendiente');

INSERT INTO EVALUACION (id_eva, id_pos, pun_est_eva, com_eva, eval_eva) VALUES ('EVA001', 'POS001', 5, 'Excelente trato y pagos siempre al dia', 'T');
INSERT INTO EVALUACION (id_eva, id_pos, pun_est_eva, com_eva, eval_eva) VALUES ('EVA002', 'POS001', 4, 'Buen desempeno y cumplio con sus tareas', 'E');
INSERT INTO EVALUACION (id_eva, id_pos, pun_est_eva, com_eva, eval_eva) VALUES ('EVA003', 'POS002', 4, 'Buen ambiente de trabajo y condiciones adecuadas', 'T');
INSERT INTO EVALUACION (id_eva, id_pos, pun_est_eva, com_eva, eval_eva) VALUES ('EVA004', 'POS002', 5, 'Muy responsable y puntual durante toda la temporada', 'E');
INSERT INTO EVALUACION (id_eva, id_pos, pun_est_eva, com_eva, eval_eva) VALUES ('EVA005', 'POS003', 3, 'Trabajo correcto, faltaron algunos implementos de seguridad', 'T');
INSERT INTO EVALUACION (id_eva, id_pos, pun_est_eva, com_eva, eval_eva) VALUES ('EVA006', 'POS003', 4, 'Buen desempeno y cumplio con sus tareas', 'E');
INSERT INTO EVALUACION (id_eva, id_pos, pun_est_eva, com_eva, eval_eva) VALUES ('EVA007', 'POS004', 5, 'Excelente trato y pagos siempre al dia', 'T');
INSERT INTO EVALUACION (id_eva, id_pos, pun_est_eva, com_eva, eval_eva) VALUES ('EVA008', 'POS004', 3, 'Cumplio lo esperado, debe mejorar la puntualidad', 'E');
INSERT INTO EVALUACION (id_eva, id_pos, pun_est_eva, com_eva, eval_eva) VALUES ('EVA009', 'POS005', 4, 'Buen ambiente de trabajo y condiciones adecuadas', 'T');
INSERT INTO EVALUACION (id_eva, id_pos, pun_est_eva, com_eva, eval_eva) VALUES ('EVA010', 'POS005', 4, 'Buen desempeno y cumplio con sus tareas', 'E');

COMMIT;
*/

/*
=====================================================================
 AGROLINK  CAMBIO DE CLAVES PRIMARIAS A GUID
=====================================================================
*/

--------------------------------------------------------------------
-- SECCION 1: RESPALDOS
--------------------------------------------------------------------
CREATE TABLE bk_usuario         AS SELECT * FROM USUARIO;
CREATE TABLE bk_trabajador      AS SELECT * FROM TRABAJADOR;
CREATE TABLE bk_empleador       AS SELECT * FROM EMPLEADOR;
CREATE TABLE bk_oferta_trabajo  AS SELECT * FROM OFERTA_TRABAJO;
CREATE TABLE bk_bus_acercamiento AS SELECT * FROM BUS_ACERCAMIENTO;
CREATE TABLE bk_postulacion     AS SELECT * FROM POSTULACION;
CREATE TABLE bk_evaluacion      AS SELECT * FROM EVALUACION;

--------------------------------------------------------------------
-- SECCION 2: AGREGAR Y LLENAR LOS GUID
--------------------------------------------------------------------

-- 2.1 Tablas padre: columna nueva con un GUID por fila
ALTER TABLE USUARIO        ADD (id_usu   RAW(16));
ALTER TABLE TRABAJADOR     ADD (id_tra_n RAW(16));
ALTER TABLE EMPLEADOR      ADD (id_emp_n RAW(16));
ALTER TABLE OFERTA_TRABAJO ADD (id_ofe_n RAW(16));
ALTER TABLE POSTULACION    ADD (id_pos_n RAW(16));
ALTER TABLE EVALUACION     ADD (id_eva_n RAW(16));

UPDATE USUARIO        SET id_usu   = SYS_GUID();
UPDATE TRABAJADOR     SET id_tra_n = SYS_GUID();
UPDATE EMPLEADOR      SET id_emp_n = SYS_GUID();
UPDATE OFERTA_TRABAJO SET id_ofe_n = SYS_GUID();
UPDATE POSTULACION    SET id_pos_n = SYS_GUID();
UPDATE EVALUACION     SET id_eva_n = SYS_GUID();
COMMIT;

-- 2.2 Tablas hijas: reciben el GUID de su padre
ALTER TABLE TRABAJADOR       ADD (id_usu   RAW(16));
ALTER TABLE EMPLEADOR        ADD (id_usu   RAW(16));
ALTER TABLE OFERTA_TRABAJO   ADD (id_emp_n RAW(16));
ALTER TABLE BUS_ACERCAMIENTO ADD (id_ofe_n RAW(16));
ALTER TABLE POSTULACION      ADD (id_tra_n RAW(16), id_ofe_n RAW(16));
ALTER TABLE EVALUACION       ADD (id_pos_n RAW(16));

UPDATE TRABAJADOR t
   SET t.id_usu = (SELECT u.id_usu FROM USUARIO u WHERE u.rut_usu = t.rut_usu);

UPDATE EMPLEADOR e
   SET e.id_usu = (SELECT u.id_usu FROM USUARIO u WHERE u.rut_usu = e.rut_usu);

UPDATE OFERTA_TRABAJO o
   SET o.id_emp_n = (SELECT e.id_emp_n FROM EMPLEADOR e WHERE e.id_emp = o.id_emp);

UPDATE BUS_ACERCAMIENTO b
   SET b.id_ofe_n = (SELECT o.id_ofe_n FROM OFERTA_TRABAJO o WHERE o.id_ofe = b.id_ofe);

UPDATE POSTULACION p
   SET p.id_tra_n = (SELECT t.id_tra_n FROM TRABAJADOR t WHERE t.id_tra = p.id_tra),
       p.id_ofe_n = (SELECT o.id_ofe_n FROM OFERTA_TRABAJO o WHERE o.id_ofe = p.id_ofe);

UPDATE EVALUACION v
   SET v.id_pos_n = (SELECT p.id_pos_n FROM POSTULACION p WHERE p.id_pos = v.id_pos);
COMMIT;

--------------------------------------------------------------------
-- SECCION 3: VERIFICACION 
--------------------------------------------------------------------
SELECT 'USUARIO sin GUID' AS prueba, COUNT(*) AS resultado FROM USUARIO WHERE id_usu IS NULL
UNION ALL SELECT 'TRABAJADOR sin GUID', COUNT(*) FROM TRABAJADOR WHERE id_tra_n IS NULL
UNION ALL SELECT 'EMPLEADOR sin GUID', COUNT(*) FROM EMPLEADOR WHERE id_emp_n IS NULL
UNION ALL SELECT 'OFERTA_TRABAJO sin GUID', COUNT(*) FROM OFERTA_TRABAJO WHERE id_ofe_n IS NULL
UNION ALL SELECT 'POSTULACION sin GUID', COUNT(*) FROM POSTULACION WHERE id_pos_n IS NULL
UNION ALL SELECT 'EVALUACION sin GUID', COUNT(*) FROM EVALUACION WHERE id_eva_n IS NULL
UNION ALL SELECT 'USUARIO GUID repetidos', COUNT(*) - COUNT(DISTINCT id_usu) FROM USUARIO
UNION ALL SELECT 'TRABAJADOR GUID repetidos', COUNT(*) - COUNT(DISTINCT id_tra_n) FROM TRABAJADOR
UNION ALL SELECT 'EMPLEADOR GUID repetidos', COUNT(*) - COUNT(DISTINCT id_emp_n) FROM EMPLEADOR
UNION ALL SELECT 'OFERTA_TRABAJO GUID repetidos', COUNT(*) - COUNT(DISTINCT id_ofe_n) FROM OFERTA_TRABAJO
UNION ALL SELECT 'POSTULACION GUID repetidos', COUNT(*) - COUNT(DISTINCT id_pos_n) FROM POSTULACION
UNION ALL SELECT 'EVALUACION GUID repetidos', COUNT(*) - COUNT(DISTINCT id_eva_n) FROM EVALUACION
UNION ALL SELECT 'TRABAJADOR huerfanos', COUNT(*) FROM TRABAJADOR WHERE id_usu IS NULL
UNION ALL SELECT 'EMPLEADOR huerfanos', COUNT(*) FROM EMPLEADOR WHERE id_usu IS NULL
UNION ALL SELECT 'OFERTA_TRABAJO huerfanas', COUNT(*) FROM OFERTA_TRABAJO WHERE id_emp_n IS NULL
UNION ALL SELECT 'BUS_ACERCAMIENTO huerfanos', COUNT(*) FROM BUS_ACERCAMIENTO WHERE id_ofe_n IS NULL
UNION ALL SELECT 'POSTULACION huerfanas', COUNT(*) FROM POSTULACION WHERE id_tra_n IS NULL OR id_ofe_n IS NULL
UNION ALL SELECT 'EVALUACION huerfanas', COUNT(*) FROM EVALUACION WHERE id_pos_n IS NULL;

--------------------------------------------------------------------
-- SECCION 4: SOLTAR (primero las FK, despues las PK)
--------------------------------------------------------------------
ALTER TABLE TRABAJADOR       DROP CONSTRAINT TRABAJADOR_USUARIO_FK;
ALTER TABLE EMPLEADOR        DROP CONSTRAINT EMPLEADOR_USUARIO_FK;
ALTER TABLE OFERTA_TRABAJO   DROP CONSTRAINT OFERTA_TRABAJO_EMPLEADOR_FK;
ALTER TABLE BUS_ACERCAMIENTO DROP CONSTRAINT BUS_ACERCAMIENTO_OFERTA_FK;
ALTER TABLE POSTULACION      DROP CONSTRAINT POSTULACION_TRABAJADOR_FK;
ALTER TABLE POSTULACION      DROP CONSTRAINT POSTULACION_OFERTA_FK;
ALTER TABLE EVALUACION       DROP CONSTRAINT EVALUACION_POSTULACION_FK;

ALTER TABLE POSTULACION      DROP CONSTRAINT POSTULACION_UK;

ALTER TABLE USUARIO          DROP PRIMARY KEY;
ALTER TABLE TRABAJADOR       DROP PRIMARY KEY;
ALTER TABLE EMPLEADOR        DROP PRIMARY KEY;
ALTER TABLE OFERTA_TRABAJO   DROP PRIMARY KEY;
ALTER TABLE POSTULACION      DROP PRIMARY KEY;
ALTER TABLE EVALUACION       DROP PRIMARY KEY;

--------------------------------------------------------------------
-- SECCION 5: REEMPLAZAR (borrar columnas viejas y renombrar)
-- cifrado a la BD sensible.
--------------------------------------------------------------------
ALTER TABLE TRABAJADOR       DROP (id_tra, rut_usu);
ALTER TABLE EMPLEADOR        DROP (id_emp, rut_usu);
ALTER TABLE OFERTA_TRABAJO   DROP (id_ofe, id_emp);
ALTER TABLE BUS_ACERCAMIENTO DROP (id_ofe);
ALTER TABLE POSTULACION      DROP (id_pos, id_tra, id_ofe);
ALTER TABLE EVALUACION       DROP (id_eva, id_pos);

ALTER TABLE TRABAJADOR       RENAME COLUMN id_tra_n TO id_tra;
ALTER TABLE EMPLEADOR        RENAME COLUMN id_emp_n TO id_emp;
ALTER TABLE OFERTA_TRABAJO   RENAME COLUMN id_ofe_n TO id_ofe;
ALTER TABLE OFERTA_TRABAJO   RENAME COLUMN id_emp_n TO id_emp;
ALTER TABLE BUS_ACERCAMIENTO RENAME COLUMN id_ofe_n TO id_ofe;
ALTER TABLE POSTULACION      RENAME COLUMN id_pos_n TO id_pos;
ALTER TABLE POSTULACION      RENAME COLUMN id_tra_n TO id_tra;
ALTER TABLE POSTULACION      RENAME COLUMN id_ofe_n TO id_ofe;
ALTER TABLE EVALUACION       RENAME COLUMN id_eva_n TO id_eva;
ALTER TABLE EVALUACION       RENAME COLUMN id_pos_n TO id_pos;

--------------------------------------------------------------------
-- SECCION 6: AMARRAR (NOT NULL, GUID por defecto, PK y FK nuevas)
--------------------------------------------------------------------
ALTER TABLE USUARIO        MODIFY (id_usu DEFAULT SYS_GUID() NOT NULL);
ALTER TABLE TRABAJADOR     MODIFY (id_tra DEFAULT SYS_GUID() NOT NULL, id_usu NOT NULL);
ALTER TABLE EMPLEADOR      MODIFY (id_emp DEFAULT SYS_GUID() NOT NULL, id_usu NOT NULL);
ALTER TABLE OFERTA_TRABAJO MODIFY (id_ofe DEFAULT SYS_GUID() NOT NULL, id_emp NOT NULL);
ALTER TABLE BUS_ACERCAMIENTO MODIFY (id_ofe NOT NULL);
ALTER TABLE POSTULACION    MODIFY (id_pos DEFAULT SYS_GUID() NOT NULL, id_tra NOT NULL, id_ofe NOT NULL);
ALTER TABLE EVALUACION     MODIFY (id_eva DEFAULT SYS_GUID() NOT NULL, id_pos NOT NULL);

ALTER TABLE USUARIO        ADD CONSTRAINT USUARIO_PK        PRIMARY KEY (id_usu);
ALTER TABLE TRABAJADOR     ADD CONSTRAINT TRABAJADOR_PK     PRIMARY KEY (id_tra);
ALTER TABLE EMPLEADOR      ADD CONSTRAINT EMPLEADOR_PK      PRIMARY KEY (id_emp);
ALTER TABLE OFERTA_TRABAJO ADD CONSTRAINT OFERTA_TRABAJO_PK PRIMARY KEY (id_ofe);
ALTER TABLE POSTULACION    ADD CONSTRAINT POSTULACION_PK    PRIMARY KEY (id_pos);
ALTER TABLE EVALUACION     ADD CONSTRAINT EVALUACION_PK     PRIMARY KEY (id_eva);

ALTER TABLE POSTULACION    ADD CONSTRAINT POSTULACION_UK UNIQUE (id_tra, id_ofe);

ALTER TABLE TRABAJADOR ADD CONSTRAINT TRABAJADOR_USUARIO_FK
    FOREIGN KEY (id_usu) REFERENCES USUARIO (id_usu);
ALTER TABLE EMPLEADOR ADD CONSTRAINT EMPLEADOR_USUARIO_FK
    FOREIGN KEY (id_usu) REFERENCES USUARIO (id_usu);
ALTER TABLE OFERTA_TRABAJO ADD CONSTRAINT OFERTA_TRABAJO_EMPLEADOR_FK
    FOREIGN KEY (id_emp) REFERENCES EMPLEADOR (id_emp);
ALTER TABLE BUS_ACERCAMIENTO ADD CONSTRAINT BUS_ACERCAMIENTO_OFERTA_FK
    FOREIGN KEY (id_ofe) REFERENCES OFERTA_TRABAJO (id_ofe);
ALTER TABLE POSTULACION ADD CONSTRAINT POSTULACION_TRABAJADOR_FK
    FOREIGN KEY (id_tra) REFERENCES TRABAJADOR (id_tra);
ALTER TABLE POSTULACION ADD CONSTRAINT POSTULACION_OFERTA_FK
    FOREIGN KEY (id_ofe) REFERENCES OFERTA_TRABAJO (id_ofe);
ALTER TABLE EVALUACION ADD CONSTRAINT EVALUACION_POSTULACION_FK
    FOREIGN KEY (id_pos) REFERENCES POSTULACION (id_pos);

--------------------------------------------------------------------
-- SECCION 7: COMPROBACION FINAL
--------------------------------------------------------------------
-- Las filas deben coincidir con los respaldos (diferencia = 0)
SELECT 'USUARIO' AS tabla, (SELECT COUNT(*) FROM USUARIO) - (SELECT COUNT(*) FROM bk_usuario) AS diferencia FROM dual
UNION ALL SELECT 'TRABAJADOR', (SELECT COUNT(*) FROM TRABAJADOR) - (SELECT COUNT(*) FROM bk_trabajador) FROM dual
UNION ALL SELECT 'EMPLEADOR', (SELECT COUNT(*) FROM EMPLEADOR) - (SELECT COUNT(*) FROM bk_empleador) FROM dual
UNION ALL SELECT 'OFERTA_TRABAJO', (SELECT COUNT(*) FROM OFERTA_TRABAJO) - (SELECT COUNT(*) FROM bk_oferta_trabajo) FROM dual
UNION ALL SELECT 'BUS_ACERCAMIENTO', (SELECT COUNT(*) FROM BUS_ACERCAMIENTO) - (SELECT COUNT(*) FROM bk_bus_acercamiento) FROM dual
UNION ALL SELECT 'POSTULACION', (SELECT COUNT(*) FROM POSTULACION) - (SELECT COUNT(*) FROM bk_postulacion) FROM dual
UNION ALL SELECT 'EVALUACION', (SELECT COUNT(*) FROM EVALUACION) - (SELECT COUNT(*) FROM bk_evaluacion) FROM dual;

-- Muestra de los GUID (RAWTOHEX los hace legibles)
SELECT RAWTOHEX(id_usu) AS id_usu, rut_usu FROM USUARIO FETCH FIRST 5 ROWS ONLY;
SELECT RAWTOHEX(id_pos) AS id_pos, RAWTOHEX(id_tra) AS id_tra, RAWTOHEX(id_ofe) AS id_ofe
  FROM POSTULACION FETCH FIRST 5 ROWS ONLY;

--============================================================================
--PASAMOS LAS TABLAS
--=============================================================================

-- La bóveda lee solo las tablas con datos personales
GRANT SELECT ON USUARIO   TO AGRO_BOVEDA;
GRANT SELECT ON EMPLEADOR TO AGRO_BOVEDA;

-- La operativa lee todas las tablas para copiarlas (se revocará al final)
GRANT SELECT ON PAIS             TO AGRO_OPERATIVA;
GRANT SELECT ON REGION           TO AGRO_OPERATIVA;
GRANT SELECT ON PROVINCIA        TO AGRO_OPERATIVA;
GRANT SELECT ON COMUNA           TO AGRO_OPERATIVA;
GRANT SELECT ON CATEGORIA        TO AGRO_OPERATIVA;
GRANT SELECT ON ESPECIALIDAD     TO AGRO_OPERATIVA;
GRANT SELECT ON CULTIVO          TO AGRO_OPERATIVA;
GRANT SELECT ON CLIMA            TO AGRO_OPERATIVA;
GRANT SELECT ON USUARIO          TO AGRO_OPERATIVA;
GRANT SELECT ON TRABAJADOR       TO AGRO_OPERATIVA;
GRANT SELECT ON EMPLEADOR        TO AGRO_OPERATIVA;
GRANT SELECT ON OFERTA_TRABAJO   TO AGRO_OPERATIVA;
GRANT SELECT ON BUS_ACERCAMIENTO TO AGRO_OPERATIVA;
GRANT SELECT ON POSTULACION      TO AGRO_OPERATIVA;
GRANT SELECT ON EVALUACION       TO AGRO_OPERATIVA;

SELECT grantee, COUNT(*) AS tablas
FROM user_tab_privs_made
WHERE grantee IN ('AGRO_BOVEDA','AGRO_OPERATIVA') AND privilege = 'SELECT'
GROUP BY grantee;





DROP TABLE EVALUACION       CASCADE CONSTRAINTS PURGE;
DROP TABLE POSTULACION      CASCADE CONSTRAINTS PURGE;
DROP TABLE BUS_ACERCAMIENTO CASCADE CONSTRAINTS PURGE;
DROP TABLE OFERTA_TRABAJO   CASCADE CONSTRAINTS PURGE;
DROP TABLE EMPLEADOR        CASCADE CONSTRAINTS PURGE;
DROP TABLE TRABAJADOR       CASCADE CONSTRAINTS PURGE;
DROP TABLE USUARIO          CASCADE CONSTRAINTS PURGE;
DROP TABLE CULTIVO          CASCADE CONSTRAINTS PURGE;
DROP TABLE CLIMA            CASCADE CONSTRAINTS PURGE;
DROP TABLE ESPECIALIDAD     CASCADE CONSTRAINTS PURGE;
DROP TABLE CATEGORIA        CASCADE CONSTRAINTS PURGE;
DROP TABLE COMUNA           CASCADE CONSTRAINTS PURGE;
DROP TABLE PROVINCIA        CASCADE CONSTRAINTS PURGE;
DROP TABLE REGION           CASCADE CONSTRAINTS PURGE;
DROP TABLE PAIS             CASCADE CONSTRAINTS PURGE;

-- Respaldos
DROP TABLE bk_usuario          CASCADE CONSTRAINTS PURGE;
DROP TABLE bk_trabajador       CASCADE CONSTRAINTS PURGE;
DROP TABLE bk_empleador        CASCADE CONSTRAINTS PURGE;
DROP TABLE bk_oferta_trabajo   CASCADE CONSTRAINTS PURGE;
DROP TABLE bk_bus_acercamiento CASCADE CONSTRAINTS PURGE;
DROP TABLE bk_postulacion      CASCADE CONSTRAINTS PURGE;
DROP TABLE bk_evaluacion       CASCADE CONSTRAINTS PURGE;


SELECT table_name FROM user_tables;