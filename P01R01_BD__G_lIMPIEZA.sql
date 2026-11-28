USE master
GO

/*
PROYECTO: P01R01_BD_IGS
AUTOR: Isaias Gamez Salinas
FECHA: 20261128
DESCRIPCIÓN: creacion de Contingencia
===================
--Contingencia de BASE DE DATOS
====================
NOTAS:
-Se ejecuta desde master:no se puee eliminar una DB estando conectado a ella.
-DROP DATABASE no e puee ejecutar dentro de una transaccion, por eso este script no se usa BEGiN TRANSCTION / COMMit / roLLBack.
-Se pone la BD en SINGLE_USER WITH ROLLBACK IMMEDIATE para cerrar cualquie conexion abierta (otras pestañas de SSMS, jobs, etc.).

*/

BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM master.dbo.sysdatabases WHERE name = N'GenDic')
BEGIN
--Cerrar conexiones abiertas a la BD
ALTER DATABASE GenDic SET SINGLE_USER WITH ROLLBACK IMMEDIATE;

--Eliminar: base de datos GnDic
DROP DATABASE GenDic;
PRINT 'Base de Datos GenDic eliminada correctamente';
END
ELSE
BEGIN
PRINT 'La base de datos [GenDic] no existe.'
END
END TRY
BEGIN CATCH
--Si dallo l DROP, devolver la BD a modo normal
IF EXISTS(SELECT 1 FROM master.dbo.sysdatabases WHERE name = N'GenDic')
ALTER DATABASE GenDic SET MULTI_USER;
THROW
END CATCH
GO