USE GenDic
GO

/*
Proyecto P01R01_BD_IGS
Autor: Isaias Gamez Salinas
Fecha: 20261126
Descripcion: Creacion de STORED PROCEDURES
*/

--@ es para parametros
--in output es para las llavs foraneas

--scope_identity es una funcion que obtiene el ultimo id ingresado en la base de datos

CREATE OR ALTER PROCEDURE pObtenerCientePorId
@Cliente INT
AS
BEGIN
SELECT
ClienteID,
Nombre,
Email,
Telefono
FROM Clientes
Where ClienteID=@Cliente
END
GO
-------------------------------------
CREATE OR ALTER PROCEDURE spInertarPedido
@ClienteID INT = 1,
@Total DECIMAL(10,2)=500,
@Estado NVARCHAR(20) = 'Pendiete',
@NuevoPedidoID INT OUTPUT
AS
BEGIN
INSERT INTO Pedidos(ClienteID,Total, Estado, Fecha)
VALUES (@ClienteID, @Total, @Estado, GETDATE());

--Obtener el ID del pedido recien creado
SET @NuevoPedidoID = SCOPE_IDENTITY();

SELECT @NuevoPedidoID AS PedidoCreado;
END;

GO

-----------------------detonar job
CREATE OR ALTER PROCEDURE dbo.spConsultrContenioTablasGenDic
AS
BEGIN
--Cada SELECT trae el contenido completo de una tala se muestra como resultsets separados
SELECT * FROM dbo.Productos;
SELECT * FROM dbo.Clientes;
SELECT * FROM dbo.Pedidos;
SELECT * FROM dbo. DetallesPedido
SELECT * FROM dbo.AuditoriaProductos
END

-----------------------------------------

EXEC [dbo].[pObtenerCientePorId]
@Cliente=1

----------------------
DECLARE @IDNuevo INT;
EXEC spInertarPedido
@ClienteID = 1,
@Total= 15000.00,
@nuevoPedidoID =@IDNuevo OUTPUT;

print 'Pedido creado con ID: ' + CAST(@IDNuevo AS NVARCHAR);

