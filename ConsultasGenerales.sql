USE GenDic
GO

SELECT * FROM [dbo].[AuditoriaProductos]
SELECT * FROM [dbo].[Clientes]
SELECT * FROM [dbo].[DetallesPedido]
SELECT * FROM [dbo].[Pedidos]
SELECT * FROM [dbo].[Productos]

SELECT
	c.Nombre AS Cliente,
	p.PedidoID,
	p.Fecha,
	p.Total,
	p.Estado
	FROM Clientes AS c
	INNER JOIN Pedidos p ON c.ClienteID = p.ClienteID
	ORDER BY p.Fecha DESC;

	SELECT
	c.Nombre AS Cliente,
	p.PedidoID,
	p.Fecha,
	p.Total,
	p.Estado
	FROM Clientes AS c
	LEFT JOIN Pedidos p ON c.ClienteID = p.ClienteID
	ORDER BY p.Fecha DESC;

	SELECT
	c.Nombre AS Cliente,
	COUNT(p.PedidoID) AS TotalPedidos,
	ISNULL(SUM(p.Total), 0) AS TotalGastado 
	FROM Clientes AS c
	LEFT JOIN Pedidos AS p
	ON c.ClienteID = p.ClienteID
	GROUP BY c.ClienteID, c.Nombre;

	SELECT
	c.Nombre AS Cliente,
	COUNT(p.PedidoID) AS TotalPedidos,
	ISNULL(SUM(p.Total), 0) AS TotalGastado 
	FROM Clientes AS c
	LEFT JOIN Pedidos AS p
	ON c.ClienteID = p.ClienteID
	WHERE p.PedidoID IS NOT NULL
	GROUP BY c.ClienteID, c.Nombre;

	SELECT
	c.Nombre AS Cliente,
	p.PedidoID,
	p.Fecha,
	p.Total,
	p.Estado
	FROM Clientes AS c
	RIGHT JOIN Pedidos p ON c.ClienteID = p.ClienteID
	ORDER BY p.Fecha DESC;

	SELECT
	c.Nombre AS Cliente,
	p.PedidoID,
	p.Fecha,
	p.Total,
	p.Estado
	FROM Clientes AS c
	CROSS JOIN Pedidos p 
	ORDER BY p.Fecha DESC;

	SELECT
    c.Nombre AS Cliente,
    p.PedidoID,
    p.Fecha,
    p.Total,
    p.Estado
	FROM Clientes AS c
	FULL OUTER JOIN Pedidos AS p
    ON c.ClienteID = p.ClienteID
	ORDER BY p.Fecha DESC;

-- Esta consulta sirve para darnos los primeros 10 registros de la tabla
	SELECT TOP 10 * FROM Clientes

-- Esta consulta sirve para decirnos la cantidad de registros de la tabla
	SELECT COUNT(*) FROM Clientes

	--Diccionario de datos
	SP_HELP 'Clientes'

	SELECT TOP 10 * FROM AuditoriaProductos

	SELECT COUNT(*) FROM AuditoriaProductos

	SP_HELP 'AuditoriaProductos'
	-----------------------------

	SELECT TOP 10 * FROM DetallesPedido

	SELECT COUNT(*) FROM DetallesPedido

	SP_HELP 'DetallesPedido'
	---------------------------------

	SELECT TOP 10 * FROM Pedidos

	SELECT COUNT(*) FROM Pedidos

	SP_HELP 'Pedidos'
	----------------------------------

	SELECT TOP 10 * FROM Productos

	SELECT COUNT(*) FROM Productos

	SP_HELP 'Productos'

	--Hay que realizar los diccionrios de tablas en un exel

	--vistas

CREATE OR ALTER PROCEDURE [dbo].[spObtenerClientePorID]
    @CLIENTE INT
AS
BEGIN
    SET NOCOUNT ON;

    SELECT *
    FROM Clientes
    WHERE ClienteId = @CLIENTE; 
END;
GO
    ---- PRUEBAS TRIGGERS (ACTUALIZAR UNA TABLA)
    UPDATE
    --SELECT * FROM
    Productos
    SET PRECIO = 30.00
    WHERE PRODUCTOID=2

    UPDATE
    --SELECT * FROM
    Productos
    SET PRECIO = 40
    WHERE PRODUCTOID=6

    UPDATE
    --SELECT * FROM
    Productos
    SET PRECIO = 35
    WHERE PRODUCTOID=4

    UPDATE
    --SELECT * FROM
    Clientes
    SET TELEFONO = 7442280221
    WHERE ClienteID=2

    UPDATE
    --SELECT * FROM
    Clientes
    SET TELEFONO = 5576443482
    WHERE ClienteID=4

    --Agregar un nuevo registro
    INSERT INTO
    Productos(Nombre, Categoria, Precio,Stock,FechaCreacion)
    VALUES
    ('nosWheW','comWWida',1220,314,null);

    SELECT * FROM AuditoriaProductos;
    GO

    --ELIMINAR

    DELETE 
    --SELECT *
    FROM Productos
    WHERE ProductoID=5
	
	--Lo ideal es validar primero con las lineas e SELECT y WHERE antes de realizar algun error
update
--SELECT * FROM
Productos
SET Precio=200
WHERE ProductoID=1

select * from Productos


--Cuando se realiza un cambio se registran 3 movimientos: el anterior, el posterior y el cambio como tal

--como se hace un delet
use GenDic
DELETE 
--SELECT * 
FROM Productos
where productoID=5

-------------------------
--hacer de area 5 delet y uptade



DELETE 
--SELECT *
FROM Productos
where productoID=28

DELETE 
--SELECT *
FROM Productos
where productoID=11

DELETE 
--SELECT *
FROM Productos
where productoID=22

DELETE 
--SELECT *
FROM Productos
where productoID=50

DELETE 
--SELECT *
FROM Productos
where productoID=25
