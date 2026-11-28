USE GenDic
GO

/*
PROYECTO: P01R01_BD_IGS
AUTOR: Isaias Gamez Salinas
FECHA: 20261128
DESCRIPCIÓN: creacion de Contingencia
===================
--Contingencia VIEWS
====================
*/

BEGIN TRANSACTION
BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.VIEWS WHERE TABLE_NAME = 'VWVistaResumenVentas'
AND TABLE_SCHEMA = 'dbo')
BEGIN
--Eliminar: Vista VWVistaResumenVentas
DROP VIEW dbo.VWVistaResumenVentas;
PRINT 'Vista VWVistaResumenVentas eliminada correctamente.';
END
ELSE
BEGIN
PRINT 'LA VISTA [dbo][VWVistaResumenVentas] no existe.'
END
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
THROW
END CATCH
GO