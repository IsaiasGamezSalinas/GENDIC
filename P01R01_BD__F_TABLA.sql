USE GenDic
GO

/*
PROYECTO: P01R01_BD_IGS
AUTOR: Isaias Gamez Salinas
FECHA: 20261128
DESCRIPCIÓN: creacion de Contingencia
===================
--Contingencia de Tablas
====================
--COMMIT ROLLBACK

ORDEN DE ELIMINACION
1. DetallesPedido
2. Pedidos
3. Clientes
4. Productos
5. AuditoriaProductos
*/

/*
====================
--CONTINGENCIA DE [DetallesPedido]
=======================
*/

BEGIN TRANSACTION
BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'DetallesPedido'
AND TABLE_SCHEMA = 'dbo')
BEGIN
--Eliminar: tabla DetallesPedido
DROP TABLE dbo.detallesPedido ;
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
====================
--CONTINGENCIA DE [Pedidos]
=======================
*/

BEGIN TRANSACTION
BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Pedidos'
AND TABLE_SCHEMA = 'dbo')
BEGIN
--Eliminar: tabla Pedidos
DROP TABLE dbo.Pedidos ;
PRINT 'Tabla de Pedidos eliminada correctamente.';
END
ELSE
BEGIN
PRINT 'Los datos de [dbo][Pedidos] no existe.'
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
====================
--CONTINGENCIA DE [Clientes]
=======================
*/

BEGIN TRANSACTION
BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Clientes'
AND TABLE_SCHEMA = 'dbo')
BEGIN
--Eliminar: tabla Clientes
DROP TABLE dbo.Clientes ;
PRINT 'Datos de Clientes eliminada correctamente.';
END
ELSE
BEGIN
PRINT 'Los datos de [dbo][Clientes] no existe.'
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
====================
--CONTINGENCIA DE [Productos]
=======================
*/

BEGIN TRANSACTION
BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Productos'
AND TABLE_SCHEMA = 'dbo')
BEGIN
--Eliminar: tabla DetallesPedido
DROP TABLE dbo.Productos ;
PRINT 'Datos de Productos eliminada correctamente.';
END
ELSE
BEGIN
PRINT 'Los datos de [dbo][Productos] no existe.'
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
====================
--CONTINGENCIA DE [AuditoriaProductos]
=======================
*/

BEGIN TRANSACTION
BEGIN TRY
--VALIDACION
IF EXISTS(SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'AuditoriaProductos'
AND TABLE_SCHEMA = 'dbo')
BEGIN
--Eliminar: tabla AuditoriaProductos
DROP TABLE dbo.AuditoriaProductos ;
PRINT 'Datos de AuditoriaProductos eliminada correctamente.';
END
ELSE
BEGIN
PRINT 'Los datos de [dbo][AuditoriaProductos] no existe.'
END
COMMIT TRANSACTION;
END TRY
BEGIN CATCH
IF @@TRANCOUNT > 0
ROLLBACK TRANSACTION;
THROW
END CATCH
GO