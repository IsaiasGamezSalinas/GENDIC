USE GenDic
GO

/*
PROYECTO: P01R01_BD_IGS
AUTOR: Isaias Gamez Salinas
FECHA: 20261128
DESCRIPCIÓN: creacion de Contingencia
===================
--Contingencia de datos (Limpieza de datos)
====================
COMMIT ROLLBACK

ORDEN DE ELIMINCION:
1. DETALLES PEDIDO
2Pedidos
3.Clientes
4. Productos. 
5. AuditoriaProductos(Al final, porque los triggrs e productos pueden gener registros de auditoria al borrar)
*/
/*
========================
LIMPIEZA DE TABLA "DETALLESPEDIDO"
========================
*/


BEGIN TRANSACTION
BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'DetallesPedido'
AND TABLE_SCHEMA = 'dbo')
BEGIN
--Eliminar: Vista VWVistasResumenesVentas
DELETE FROM dbo.DetallesPedido;
PRINT 'Datos de detallesPedido eliminada correctamente.';
END
ELSE
BEGIN
PRINT 'Los datos de [dbo][ddetallesPedido] no existe.'
END
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
THROW
END CATCH
GO

/*
========================
LIMPIEZA DE TABLA "PEDIDOS"
========================
*/

BEGIN TRANSACTION
BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Pedidos'
AND TABLE_SCHEMA = 'dbo')
BEGIN
--Eliminar: Vista VWVistasResumenesVentas
DELETE FROM dbo.Pedidos;
PRINT 'Datos de Clientes eliminada correctamente.';
END
ELSE
BEGIN
PRINT 'Los datos de [dbo][ddetallesPedido] no existe.'
END
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
THROW
END CATCH
GO

/*
========================
LIMPIEZA DE TABLA "PRODUCTOS"
========================
*/

BEGIN TRANSACTION
BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'DetallesPedido'
AND TABLE_SCHEMA = 'dbo')
BEGIN
--Eliminar: Vista VWVistasResumenesVentas
DELETE FROM dbo.detallesPedido ;
PRINT 'Datos de detallesPedido eliminada correctamente.';
END
ELSE
BEGIN
PRINT 'Los datos de [dbo][ddetallesPedido] no existe.'
END
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
THROW
END CATCH
GO


/*
========================
LIMPIEZA DE TABLA "CLIENTES"
========================
*/

BEGIN TRANSACTION
BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'DetallesPedido'
AND TABLE_SCHEMA = 'dbo')
BEGIN
--Eliminar: Vista VWVistasResumenesVentas
DELETE FROM dbo.Clientes;
PRINT 'Datos de detallesPedido eliminada correctamente.';
END
ELSE
BEGIN
PRINT 'Los datos de [dbo][ddetallesPedido] no existe.'
END
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
THROW
END CATCH
GO

/*
========================
LIMPIEZA DE TABLA "AUDITORIAPRODUCTOS"
========================
*/


BEGIN TRANSACTION
BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'DetallesPedido'
AND TABLE_SCHEMA = 'dbo')
BEGIN
--Eliminar: Vista VWVistasResumenesVentas
DELETE FROM dbo.Productos;
PRINT 'Datos de detallesPedido eliminada correctamente.';
END
ELSE
BEGIN
PRINT 'Los datos de [dbo][ddetallesPedido] no existe.'
END
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
THROW
END CATCH
GO





