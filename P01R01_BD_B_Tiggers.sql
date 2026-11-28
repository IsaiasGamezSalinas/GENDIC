USE GenDic
GO

/*
PROYECTO: P01R01_BD_IGS
AUTOR: Isaias Gamez Salinas
FECHA: 20261128
DESCRIPCIÓN: creacion de Contingencia
===================
--Contingencia de Tiggers
====================
--COMMIT ROLLBACK

=====================

*/



BEGIN TRANSACTION;

BEGIN TRY
--validaciones
if exists(
select 1
from sys.objects
WHERE NAME = 'TR_AuditarCambioPrecio'
AND type = 'TR'
AND SCHEMA_NAME(schema_id) = 'dbo'
)
BEGIN
--ELIMINA r:TIGGER TR_AuditarCambioPrecio
DROP TRIGGER dbo.TR_AuditarCambioPrecio;
PRINT 'TRIGGER TR_AuditarCambioPrecio eliminado correctamente.';
END
ELSE
BEGIN
PRINT 'TRIGGER no [dbo.][TR_AuditarCambioPrecio] no eiste';
END
COMMIT TRANSACTION
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
END CATCH
GO
----------------------------------
BEGIN TRANSACTION;

BEGIN TRY
--validaciones
if exists(
select 1
from sys.objects
WHERE NAME = 'TR_AuditarDeleteProducto'
AND type = 'TR'
AND SCHEMA_NAME(schema_id) = 'dbo'
)
BEGIN
--ELIMINA r:TIGGER TR_AuditarDeleteProducto
DROP TRIGGER dbo.TR_AuditarDeleteProducto;
PRINT 'TRIGGER TR_AuditarDeleteProducto eliminado correctamente.';
END
ELSE
BEGIN
PRINT 'TRIGGER no [dbo.][TR_AuditarDeleteProducto] no eiste';
END
COMMIT TRANSACTION
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
END CATCH
GO

---------------------------------

BEGIN TRANSACTION;

BEGIN TRY
--validaciones
if exists(
select 1
from sys.objects
WHERE NAME = 'TR_AuditarInsertProducto'
AND type = 'TR'
AND SCHEMA_NAME(schema_id) = 'dbo'
)
BEGIN
--ELIMINA r:TIGGER TR_AuditarDeleteProducto
DROP TRIGGER dbo.TR_AuditarInsertProducto;
PRINT 'TRIGGER TR_AuditarInsertProducto eliminado correctamente.';
END
ELSE
BEGIN
PRINT 'TRIGGER no [dbo.][TR_AuditarInsertProducto] no eiste';
END
COMMIT TRANSACTION
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
END CATCH
GO

----------------------------

BEGIN TRANSACTION;

BEGIN TRY
--validaciones
if exists(
select 1
from sys.objects
WHERE NAME = 'TR_ValidarAntesDelete'
AND type = 'TR'
AND SCHEMA_NAME(schema_id) = 'dbo'
)
BEGIN
--ELIMINA r:TIGGER TR_ValidarAntesDelete
DROP TRIGGER dbo.TR_ValidarAntesDelete;
PRINT 'TRIGGER TR_ValidarAntesDelete eliminado correctamente.';
END
ELSE
BEGIN
PRINT 'TRIGGER no [dbo.][TR_ValidarAntesDelete] no eiste';
END
COMMIT TRANSACTION
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
END CATCH
GO

-----------------------

BEGIN TRANSACTION;

BEGIN TRY
--validaciones
if exists(
select 1
from sys.objects
WHERE NAME = 'TR_ValidarPrecioAntesInsert'
AND type = 'TR'
AND SCHEMA_NAME(schema_id) = 'dbo'
)
BEGIN
--ELIMINAR:TIGGER TR_ValidarPrecioAntesInsert
DROP TRIGGER dbo.TR_ValidarPrecioAntesInsert;
PRINT 'TRIGGER TR_ValidarPrecioAntesInsert eliminado correctamente.';
END
ELSE
BEGIN
PRINT 'TRIGGER no [dbo.][TR_ValidarPrecioAntesInsert] no eiste';
END
COMMIT TRANSACTION
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
END CATCH
GO

----------------------------------

BEGIN TRANSACTION;

BEGIN TRY
--validaciones
if exists(
select 1
from sys.objects
WHERE NAME = 'TR_ValidarPrecioAntesUpdate'
AND type = 'TR'
AND SCHEMA_NAME(schema_id) = 'dbo'
)
BEGIN
--ELIMINAR:TIGGER TR_ValidarPrecioAntesUpdate
DROP TRIGGER dbo.TR_ValidarPrecioAntesUpdate;
PRINT 'TRIGGER TR_ValidarPrecioAntesUpdate eliminado correctamente.';
END
ELSE
BEGIN
PRINT 'TRIGGER no [dbo.][TR_ValidarPrecioAntesUpdate] no eiste';
END
COMMIT TRANSACTION
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
END CATCH
GO