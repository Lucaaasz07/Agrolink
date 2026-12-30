


CREATE OR REPLACE PACKAGE pkg_cifrado AS
    FUNCTION cifrar          (p_texto IN VARCHAR2) RETURN RAW;
    FUNCTION descifrar       (p_dato  IN RAW)      RETURN VARCHAR2;
    FUNCTION huella_rut      (p_texto IN VARCHAR2) RETURN RAW;
    FUNCTION huella_correo   (p_texto IN VARCHAR2) RETURN RAW;
    FUNCTION hash_clave      (p_clave IN VARCHAR2) RETURN VARCHAR2;
    FUNCTION verificar_clave (p_clave IN VARCHAR2, p_hash IN VARCHAR2) RETURN NUMBER;
END pkg_cifrado;
/

DECLARE
    v_k1  VARCHAR2(64);
    v_k2  VARCHAR2(64);
    v_src VARCHAR2(32000);
BEGIN
    v_k1 := RAWTOHEX(DBMS_CRYPTO.RANDOMBYTES(32));
    v_k2 := RAWTOHEX(DBMS_CRYPTO.RANDOMBYTES(32));

    v_src := q'~
CREATE OR REPLACE PACKAGE BODY pkg_cifrado AS
    c_clave  CONSTANT RAW(32) := HEXTORAW('@K1@');
    c_clave2 CONSTANT RAW(32) := HEXTORAW('@K2@');
    c_tipo   CONSTANT PLS_INTEGER := DBMS_CRYPTO.ENCRYPT_AES256
                                   + DBMS_CRYPTO.CHAIN_CBC
                                   + DBMS_CRYPTO.PAD_PKCS5;
    c_iter   CONSTANT PLS_INTEGER := 10000;

    -- Cifrado AES-256. Guarda [IV aleatorio de 16 bytes][dato cifrado]
    FUNCTION cifrar (p_texto IN VARCHAR2) RETURN RAW IS
        v_iv RAW(16);
    BEGIN
        IF p_texto IS NULL THEN RETURN NULL; END IF;
        v_iv := DBMS_CRYPTO.RANDOMBYTES(16);
        RETURN UTL_RAW.CONCAT(v_iv,
               DBMS_CRYPTO.ENCRYPT(UTL_I18N.STRING_TO_RAW(p_texto, 'AL32UTF8'),
                                   c_tipo, c_clave, v_iv));
    END;

    FUNCTION descifrar (p_dato IN RAW) RETURN VARCHAR2 IS
    BEGIN
        IF p_dato IS NULL THEN RETURN NULL; END IF;
        RETURN UTL_I18N.RAW_TO_CHAR(
               DBMS_CRYPTO.DECRYPT(UTL_RAW.SUBSTR(p_dato, 17), c_tipo, c_clave,
                                   UTL_RAW.SUBSTR(p_dato, 1, 16)), 'AL32UTF8');
    END;

    -- Huella del RUT: ignora puntos, guion, espacios y mayusculas
    FUNCTION huella_rut (p_texto IN VARCHAR2) RETURN RAW IS
    BEGIN
        IF p_texto IS NULL THEN RETURN NULL; END IF;
        RETURN DBMS_CRYPTO.MAC(
               UTL_I18N.STRING_TO_RAW(UPPER(TRANSLATE(p_texto, 'x.- ', 'x')), 'AL32UTF8'),
               DBMS_CRYPTO.HMAC_SH256, c_clave2);
    END;

    -- Huella del correo: ignora espacios en los bordes y mayusculas
    FUNCTION huella_correo (p_texto IN VARCHAR2) RETURN RAW IS
    BEGIN
        IF p_texto IS NULL THEN RETURN NULL; END IF;
        RETURN DBMS_CRYPTO.MAC(
               UTL_I18N.STRING_TO_RAW(LOWER(TRIM(p_texto)), 'AL32UTF8'),
               DBMS_CRYPTO.HMAC_SH256, c_clave2);
    END;

    -- PBKDF2-HMAC-SHA256 (un bloque de 32 bytes)
    FUNCTION pbkdf2 (p_clave IN VARCHAR2, p_sal IN RAW, p_iter IN PLS_INTEGER) RETURN RAW IS
        v_pw RAW(2000) := UTL_I18N.STRING_TO_RAW(p_clave, 'AL32UTF8');
        v_u  RAW(32);
        v_t  RAW(32);
    BEGIN
        v_u := DBMS_CRYPTO.MAC(UTL_RAW.CONCAT(p_sal, HEXTORAW('00000001')),
                               DBMS_CRYPTO.HMAC_SH256, v_pw);
        v_t := v_u;
        FOR i IN 2 .. p_iter LOOP
            v_u := DBMS_CRYPTO.MAC(v_u, DBMS_CRYPTO.HMAC_SH256, v_pw);
            v_t := UTL_RAW.BIT_XOR(v_t, v_u);
        END LOOP;
        RETURN v_t;
    END;

    -- Formato: pbkdf2-sha256$iteraciones$sal$hash
    FUNCTION hash_clave (p_clave IN VARCHAR2) RETURN VARCHAR2 IS
        v_sal RAW(16);
    BEGIN
        IF p_clave IS NULL THEN RETURN NULL; END IF;
        v_sal := DBMS_CRYPTO.RANDOMBYTES(16);
        RETURN 'pbkdf2-sha256$' || c_iter || '$' || RAWTOHEX(v_sal) || '$'
               || RAWTOHEX(pbkdf2(p_clave, v_sal, c_iter));
    END;

    FUNCTION verificar_clave (p_clave IN VARCHAR2, p_hash IN VARCHAR2) RETURN NUMBER IS
        v_iter PLS_INTEGER;
        v_sal  RAW(16);
        v_ref  VARCHAR2(64);
    BEGIN
        IF p_clave IS NULL OR p_hash IS NULL THEN RETURN 0; END IF;
        v_iter := TO_NUMBER(REGEXP_SUBSTR(p_hash, '[^$]+', 1, 2));
        v_sal  := HEXTORAW(REGEXP_SUBSTR(p_hash, '[^$]+', 1, 3));
        v_ref  := REGEXP_SUBSTR(p_hash, '[^$]+', 1, 4);
        IF RAWTOHEX(pbkdf2(p_clave, v_sal, v_iter)) = v_ref THEN
            RETURN 1;
        END IF;
        RETURN 0;
    END;
END pkg_cifrado;
~';

    v_src := REPLACE(REPLACE(v_src, '@K1@', v_k1), '@K2@', v_k2);
    EXECUTE IMMEDIATE v_src;
END;
/



SET SERVEROUTPUT ON;

DECLARE
    v_h1 VARCHAR2(200);
    v_h2 VARCHAR2(200);
    v_t  NUMBER;

    PROCEDURE chk (p_nombre IN VARCHAR2, p_ok IN BOOLEAN) IS
    BEGIN
        DBMS_OUTPUT.PUT_LINE(RPAD(p_nombre, 48) || CASE WHEN p_ok THEN 'OK' ELSE 'FALLA' END);
    END;
BEGIN
    chk('Cifrado: ida y vuelta',
        pkg_cifrado.descifrar(pkg_cifrado.cifrar('Juan Perez Soto')) = 'Juan Perez Soto');
    chk('Cifrado: el mismo texto da valores distintos',
        pkg_cifrado.cifrar('abc') <> pkg_cifrado.cifrar('abc'));
    chk('Huella RUT: mismo RUT, distinto formato',
        pkg_cifrado.huella_rut('12.345.678-5') = pkg_cifrado.huella_rut('123456785'));
    chk('Huella RUT: personas distintas',
        pkg_cifrado.huella_rut('12.345.678-5') <> pkg_cifrado.huella_rut('11.111.111-1'));
    chk('Huella correo: ignora mayusculas',
        pkg_cifrado.huella_correo('Ana@Mail.com') = pkg_cifrado.huella_correo('ana@mail.com'));

    v_t  := DBMS_UTILITY.GET_TIME;
    v_h1 := pkg_cifrado.hash_clave('Prueba123!');
    v_t  := (DBMS_UTILITY.GET_TIME - v_t) / 100;

    chk('Contrasena correcta', pkg_cifrado.verificar_clave('Prueba123!', v_h1) = 1);
    chk('Contrasena incorrecta', pkg_cifrado.verificar_clave('otra clave', v_h1) = 0);

    v_h2 := pkg_cifrado.hash_clave('Prueba123!');
    chk('Misma contrasena, hash distinto (sal)', v_h1 <> v_h2);

    DBMS_OUTPUT.PUT_LINE('Tiempo de un hash de contrasena: ' || v_t || ' segundos');
END;
/