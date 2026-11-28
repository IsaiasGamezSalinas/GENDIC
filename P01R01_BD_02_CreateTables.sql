USE GenDic
Go --Es lootear tu codigo, es decir define donde termina una instruccion
/*
PROYECTO: P01R01_BD_IGS
AUTOR: Isaias Gamez Salinas
FECHA: 20261124
DESCRIPCIÓN: Creacion de tablas

-- ACID: BUENAS PRÁCTICAS DE DESARROLO DE BASES DE DATOS, TRANSACCIONES en la base de datos
-- Atomicidad: Se ejecuta todo el codigo o no se ejecuta nada
-- Consistencia: Los datos siempre deben ser validos o tener validaciones
-- Asilamiento: las transacciones son independientes (Uso del GO)
-- Durabilidad: Que los cambios persistan en la base de datos (COMMIT DB)
*/

BEGIN TRANSACTION
	BEGIN TRY
		IF NOT EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Productos' AND table_schema = 'dbo')
			BEGIN					--Este procedimiento blinda al comando para que no existan errores al correrlo nuevamente
																			
				CREATE TABLE Productos(
				ProductoID INT PRIMARY KEY IDENTITY(1,1), --Aqui se esta dando Identidad Referencial, la cual indica relacion PRINCIPAL
														--con otra tabla
				Nombre NVARCHAR(100) NOT NULL,			--El NVARCHAR nos permite ingresar cualquier tipo de dato,
				Categoria NVARCHAR(50) NOT NULL,		--incluidos los caracteres
				Precio DECIMAL(10,2) NOT NULL,			--El DECIMAL nos permite colocar un valor numerico con decimales,
														--la estructura es: DECIMAL (Cantidad de numeros enteros , Cantidad de numeros decimales)
				Stock INT DEFAULT 0,					--El INT nos permite colocar valores numericos enteros
				FechaCreacion DATETIME DEFAULT GETDATE()--El DATATIME nos sirve para colocar datos numericos en formato de fecha (aaaa-mm-dd hh:mm:ss))
			)											--El DEFAULT nos permite indicar lo que se colocara por defecto en caso de no llenar el campo
														--El GETDATE nos permite indicar que es un formato de fecha atual, es decir,
														--tomara el momento exacto de cuando se captura el resto de datos
			PRINT 'La tabla Productos fue creada correctamente' --El PRINT nos permite mandar un mensaje despues de ejecutar un comando
		END
		
	ELSE
	BEGIN												--El BEGIN nos permite indicarle que se relizara una secuencia de instrucciones
		PRINT 'La tabla [dbo].[Productos] ya existe'
	END
	COMMIT TRANSACTION;									--El COMMIT TRANSACTION nos permite confirmar si se ha relizado una accion
														--funciona junto con el comando BEGIN
	END TRY												--El END TRY termina el intento, junto con el COMMIT TRANSACTION
	BEGIN CATCH											--El BEGIN CATCH contiene los errores que estendentro de el y lo captura
		IF @@TRANCOUNT > 0								--El IF indica una desicion, es decir, nos dice "si algo es entonces..."
														--El @@Trancoun es una variable global, eso significa "@@", te indica el numero
														--de transacciones, en este caso debe ser mayor a "0" para continuar
			ROLLBACK TRANSACTION;						--El ROLLBACK TRANSACTION revierte la transación, es ecir, anula la accion que
														--est fuera del BEGIN en donde este
			THROW;										--El THROW devuelve el error, es decir, regresa e error al cdigo y no al usuario
	END CATCH											--El END CATCH termina la accion de contener el error
GO

-----------------------------

--COMMIT Y ROLLBACK
BEGIN TRANSACTION
BEGIN TRY
	IF NOT EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Clientes' AND TABLE_SCHEMA= 'dbo')
		BEGIN

			-- Tabla Clienes
			CREATE TABLE Clientes(
				ClienteID INT PRIMARY KEY IDENTITY(1,1),
				Nombre NVARCHAR(100) NOT NULL,
				Email NVARCHAR(100) NOT NULL,
				Telefono NVARCHAR(15) DEFAULT 'Sin número'

			);
		PRINT 'Tabla: Clientes creada correctamente';
		END	
	ELSE
		BEGIN
			PRINT 'La tabla [dbo].[Cientes] ya existe'
		END
	COMMIT TRANSACTION;
END TRY
BEGIN CATCH
	IF @@TRANCOUNT > 0
		ROLLBACK TRANSACTION;
		THROW;
END CATCH
GO

------------------------------------

--COMMIT Y ROLLBACK
BEGIN TRANSACTION
BEGIN TRY
	IF NOT EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'Pedidos' AND TABLE_SCHEMA= 'dbo')
		BEGIN

			-- Tabla Pedidos
			CREATE TABLE Pedidos(
				PedidoID INT PRIMARY KEY IDENTITY(1,1),
				ClienteID INT FOREIGN KEY REFERENCES Clientes(ClienteID),
				Fecha DATETIME DEFAULT GETDATE(),
				Total DECIMAL(10,2) NOT NULL,
				Estado NVARCHAR(20) DEFAULT 'Pendientes'

			);
		PRINT 'Tabla: Pedidos creada correctamente';
		END	
	ELSE
		BEGIN
			PRINT 'La tabla [dbo].[Pedidos] ya existe'
		END
	COMMIT TRANSACTION;
END TRY
BEGIN CATCH
	IF @@TRANCOUNT > 0
		ROLLBACK TRANSACTION;
		THROW;
END CATCH
GO

----------------------------------------------

--COMMIT Y ROLLBACK
BEGIN TRANSACTION
BEGIN TRY
	IF NOT EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'DetallesPedido' AND TABLE_SCHEMA= 'dbo')
		BEGIN

			-- Tabla DetallePedido
			CREATE TABLE DetallesPedido(
				DetalleID INT PRIMARY KEY IDENTITY (1,1),	--Le estamos ando identidad Referencial
				PedidoID INT FOREIGN KEY REFERENCES Pedidos(PedidoID),
				ProuctoID INT FOREIGN KEY REFERENCES Productos(ProductoID),
				ClienteID INT FOREIGN KEY REFERENCES Clientes(ClienteID),
				Cantidad INT NOT NULL,
				PrecioUnitario DECIMAL(10,2) NOT NULL

			);
		PRINT 'La tabla: DetallesPedido fue creada correctamente';
		END	

	-- Agregar Foregin Key a tabla existente
		--ALTER TABLE Pedidos
		--ADD CONSTRAINT FK_Pedidos_Clientes
		--FOREIGN KEY (ClienteID) REFERENCES Clientes(ClienteID);

	ELSE
		BEGIN
			PRINT 'La tabla [dbo].[DetallesPedido] ya existe'
		END
	COMMIT TRANSACTION;
END TRY
BEGIN CATCH
	IF @@TRANCOUNT > 0
		ROLLBACK TRANSACTION;
		THROW;
END CATCH
GO


--------------------------------------------

--COMMIT Y ROLLBACK
BEGIN TRANSACTION
BEGIN TRY
	IF NOT EXISTS (SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = 'AuditoriaProductos' AND TABLE_SCHEMA= 'dbo')
		BEGIN

			-- Tabla Clienes
			CREATE TABLE AuditoriaProductos(
				AuditoriaID INT PRIMARY KEY IDENTITY(1,1),
				ProductoID INT,
				Accion NVARCHAR(20),
				PrecioAnterior DECIMAL(10,2),
				PrecioNuevo DECIMAL(10,2),
				Usuario NVARCHAR (100),
				Fecha DATETIME DEFAULT GETDATE(),

			);
		PRINT 'Tabla: AuditoriaProductos creada correctamente';
		END	
	ELSE
		BEGIN
			PRINT 'La tabla [dbo].[AuditoriaProductos] ya existe'
		END
	COMMIT TRANSACTION;
END TRY
BEGIN CATCH
	IF @@TRANCOUNT > 0
		ROLLBACK TRANSACTION;
		THROW;
END CATCH
GO