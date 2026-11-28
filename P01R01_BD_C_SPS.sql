USE GenDic
GO

/*
Proyecto P01R01_BD_IGS
Autor: Isaias Gamez Salinas
Fecha: 20261128
Descripcion: Creacion de CONTINGENCIA


===================
--Contingencia de SP´s
=====================
--COMMIT ROLBACK
*/
BEGIN TRANSACTION
BEGIN TRY
--VALIACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'pObtenerCientePorId'
AND ROUTINE_SCHEMA = 'dbo')
BEGIN
--Eliminar:procedimiento pObtenerCientePorId
DROP PROCEDURE dbo.pObtenerCientePorId;
PRINT 'Procedimiento pObtenerCientePorId eliminado correctamente.';
END
ELSE
BEGIN
PRINT 'El proceimiento [dbo][pObtenerCientePorId] no existe.'
END
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION
THROW
END CATCH
GO

-------------------------------

BEGIN TRANSACTION
BEGIN TRY
--VALIACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'spConsultarContenidoTablasGenDic'
AND ROUTINE_SCHEMA = 'dbo')
BEGIN
--Eliminar:procedimiento spConsultarContenidoTablasGenDic
DROP PROCEDURE dbo.spConsultarContenidoTablasGenDic;
PRINT 'Procedimiento spConsultarContenidoTablasGenDic eliminado correctamente.';
END
ELSE
BEGIN
PRINT 'El proceimiento [dbo][spConsultarContenidoTablasGenDic] no existe.'
END
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION
THROW
END CATCH
GO

-------------------------

BEGIN TRANSACTION
BEGIN TRY
--VALIACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'spConsultrContenioTablasGenDic'
AND ROUTINE_SCHEMA = 'dbo')
BEGIN
--Eliminar:procedimiento spConsultrContenioTablasGenDic
DROP PROCEDURE dbo.spConsultrContenioTablasGenDic;
PRINT 'Procedimiento spConsultrContenioTablasGenDic eliminado correctamente.';
END
ELSE
BEGIN
PRINT 'El proceimiento [dbo][spConsultrContenioTablasGenDic] no existe.'
END
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION
THROW
END CATCH
GO

------------------------

BEGIN TRANSACTION
BEGIN TRY
--VALIACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.ROUTINES WHERE ROUTINE_NAME = 'spInertarPedido'
AND ROUTINE_SCHEMA = 'dbo')
BEGIN
--Eliminar:procedimiento spInertarPedido
DROP PROCEDURE dbo.spInertarPedido;
PRINT 'Procedimiento spInertarPedido eliminado correctamente.';
END
ELSE
BEGIN
PRINT 'El proceimiento [dbo][spInertarPedido] no existe.'
END
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION
THROW
END CATCH
GO