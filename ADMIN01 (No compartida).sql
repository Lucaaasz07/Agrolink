/*
=====================================================================
 AGROLINK - FUNCIONES Y PROCEDIMIENTOS
 3 funciones y 3 procedimientos
=====================================================================
*/
SET SERVEROUTPUT ON;

--------------------------------------------------------------------
-- FUNCION 1: Nombre completo de un usuario
--------------------------------------------------------------------
CREATE OR REPLACE FUNCTION FN_NOMBRE_COMPLETO (
    p_rut IN USUARIO.rut_usu%TYPE
) RETURN VARCHAR2 IS
    v_nombre VARCHAR2(200);
BEGIN
    SELECT nom_usu || ' ' || ape_usu || ' ' || seg_ape_usu
    INTO v_nombre
    FROM USUARIO
    WHERE rut_usu = p_rut;

    RETURN v_nombre;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'Usuario no encontrado';
END FN_NOMBRE_COMPLETO;
/

--------------------------------------------------------------------
-- FUNCION 2: Cantidad de postulaciones de una oferta
--------------------------------------------------------------------
CREATE OR REPLACE FUNCTION FN_TOTAL_POSTULANTES (
    p_id_ofe IN OFERTA_TRABAJO.id_ofe%TYPE
) RETURN NUMBER IS
    v_total NUMBER;
BEGIN
    SELECT COUNT(*)
    INTO v_total
    FROM POSTULACION
    WHERE id_ofe = p_id_ofe;

    RETURN v_total;
END FN_TOTAL_POSTULANTES;
/

--------------------------------------------------------------------
-- FUNCION 3: Clasificar el salario de una oferta
--   Menos de 600.000          -> Basico
--   Entre 600.000 y 800.000   -> Medio
--   Sobre 800.000             -> Alto
--------------------------------------------------------------------
CREATE OR REPLACE FUNCTION FN_CATEGORIA_SALARIO (
    p_id_ofe IN OFERTA_TRABAJO.id_ofe%TYPE
) RETURN VARCHAR2 IS
    v_salario OFERTA_TRABAJO.sal_ofe%TYPE;
BEGIN
    SELECT sal_ofe
    INTO v_salario
    FROM OFERTA_TRABAJO
    WHERE id_ofe = p_id_ofe;

    IF v_salario < 600000 THEN
        RETURN 'Basico';
    ELSIF v_salario <= 800000 THEN
        RETURN 'Medio';
    ELSE
        RETURN 'Alto';
    END IF;
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN 'Oferta no encontrada';
END FN_CATEGORIA_SALARIO;
/

--------------------------------------------------------------------
-- PROCEDIMIENTO 1: Cambiar el estado de una postulacion
--------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE SP_CAMBIAR_ESTADO_POSTULACION (
    p_id_pos IN POSTULACION.id_pos%TYPE,
    p_estado IN POSTULACION.est_pos%TYPE
) IS
    v_estado_actual POSTULACION.est_pos%TYPE;
BEGIN
    -- 1. Revisar que el nuevo estado sea valido
    IF p_estado NOT IN ('Pendiente', 'En Revision', 'Aceptada', 'Rechazada') THEN
        DBMS_OUTPUT.PUT_LINE('Estado no valido: ' || p_estado);
        RETURN;
    END IF;

    -- 2. Buscar el estado actual de la postulacion
    SELECT est_pos
    INTO v_estado_actual
    FROM POSTULACION
    WHERE id_pos = p_id_pos;

    -- 3. Si ya fue resuelta, no se puede modificar
    IF v_estado_actual IN ('Aceptada', 'Rechazada') THEN
        DBMS_OUTPUT.PUT_LINE('La postulacion ya fue resuelta (' || v_estado_actual || ').');
        RETURN;
    END IF;

    -- 4. Cambiar el estado
    UPDATE POSTULACION
    SET est_pos = p_estado
    WHERE id_pos = p_id_pos;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Postulacion ' || p_id_pos || ' ahora esta: ' || p_estado);
EXCEPTION
    WHEN NO_DATA_FOUND THEN
        DBMS_OUTPUT.PUT_LINE('La postulacion ' || p_id_pos || ' no existe.');
END SP_CAMBIAR_ESTADO_POSTULACION;
/

--------------------------------------------------------------------
-- PROCEDIMIENTO 2: Cerrar una oferta (pasa a inactiva 'I')
--------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE SP_CERRAR_OFERTA (
    p_id_ofe IN OFERTA_TRABAJO.id_ofe%TYPE
) IS
BEGIN
    UPDATE OFERTA_TRABAJO
    SET est_ofe = 'I'
    WHERE id_ofe = p_id_ofe;

    IF SQL%ROWCOUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('La oferta ' || p_id_ofe || ' no existe.');
    ELSE
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Oferta ' || p_id_ofe || ' cerrada correctamente.');
    END IF;
END SP_CERRAR_OFERTA;
/

--------------------------------------------------------------------
-- PROCEDIMIENTO 3: Actualizar el telefono de un usuario
--------------------------------------------------------------------
CREATE OR REPLACE PROCEDURE SP_ACTUALIZAR_TELEFONO (
    p_rut IN USUARIO.rut_usu%TYPE,
    p_tel IN USUARIO.tel_usu%TYPE
) IS
BEGIN
    UPDATE USUARIO
    SET tel_usu = p_tel
    WHERE rut_usu = p_rut;

    IF SQL%ROWCOUNT = 0 THEN
        DBMS_OUTPUT.PUT_LINE('El usuario con RUT ' || p_rut || ' no existe.');
    ELSE
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Telefono actualizado correctamente.');
    END IF;
END SP_ACTUALIZAR_TELEFONO;
/

--------------------------------------------------------------------
-- PRUEBAS
--------------------------------------------------------------------

-- Funcion 1
SELECT FN_NOMBRE_COMPLETO('23.027.570-K') AS nombre_completo,
       FN_NOMBRE_COMPLETO('1.111.111-1')  AS rut_inexistente
FROM DUAL;

-- Funcion 2
SELECT id_ofe, tit_ofe, FN_TOTAL_POSTULANTES(id_ofe) AS postulantes
FROM OFERTA_TRABAJO
WHERE id_ofe IN ('OFE002', 'OFE010', 'OFE020');

-- Funcion 3
SELECT id_ofe, tit_ofe, sal_ofe, FN_CATEGORIA_SALARIO(id_ofe) AS categoria
FROM OFERTA_TRABAJO
WHERE ROWNUM <= 10;

SELECT FN_CATEGORIA_SALARIO('OFE999') AS oferta_inexistente FROM DUAL;

-- Procedimiento 1: cambiar estado de postulacion
BEGIN
    SP_CAMBIAR_ESTADO_POSTULACION('POS009', 'En Revision');  -- correcto
    SP_CAMBIAR_ESTADO_POSTULACION('POS001', 'Rechazada');    -- ya fue resuelta
    SP_CAMBIAR_ESTADO_POSTULACION('POS010', 'Hola');         -- estado no valido
    SP_CAMBIAR_ESTADO_POSTULACION('POS999', 'Aceptada');     -- no existe
END;
/

SELECT id_pos, est_pos FROM POSTULACION WHERE id_pos IN ('POS001', 'POS009', 'POS010');

-- Procedimiento 2: cerrar una oferta vencida y comprobar
BEGIN
    SP_CERRAR_OFERTA('OFE024');
    SP_CERRAR_OFERTA('OFE999');   -- no existe
END;
/

SELECT id_ofe, est_ofe FROM OFERTA_TRABAJO WHERE id_ofe = 'OFE024';

-- Procedimiento 3: cambiar telefono y comprobar
BEGIN
    SP_ACTUALIZAR_TELEFONO('23.027.570-K', 56911112222);
END;
/

SELECT rut_usu, tel_usu FROM USUARIO WHERE rut_usu = '23.027.570-K';



