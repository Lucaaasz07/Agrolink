# AgroLink - Base de datos Oracle

Base de datos para AgroLink, una plataforma que conecta a trabajadores agrícolas
con empleadores. Permite gestionar ofertas de trabajo, postulaciones,
evaluaciones y buses de acercamiento.

## Características

- Modelo relacional con claves primarias, foráneas y restricciones de integridad.
- Funciones y procedimientos almacenados en PL/SQL.
- Separación entre datos operativos (`AGRO_OPERATIVA`) y datos sensibles (`AGRO_BOVEDA`).
- Cifrado AES-256 de datos personales y contraseñas protegidas con PBKDF2.
- Control de acceso mediante usuarios, roles y vistas.

## Tecnologías

Oracle Database, SQL y PL/SQL.

## Estructura

| Archivo o carpeta | Contenido |
|---|---|
| `sys.sql` | Creación de usuarios, roles y permisos |
| `ADMIN01*.sql` | Modelo inicial, funciones y procedimientos |
| `AGRO_OPERATIVA.sql` | Esquema de datos operativos |
| `AGRO_BOVEDA*.sql` | Esquema de datos sensibles y cifrado |
| `USR_*.sql` | Pruebas de acceso por tipo de usuario |
| `insert_comun/` | Datos operativos de prueba |
| `insert_sensible/` | Datos sensibles cifrados de prueba |

> Proyecto académico. Las credenciales incluidas son solo de ejemplo.
