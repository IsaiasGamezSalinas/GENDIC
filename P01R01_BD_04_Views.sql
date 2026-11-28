USE GenDic
GO

/* 
PROYECTO: P01R01_BD_IGS
AUTOR; Isaias Gamez Salinas
FECHA: 20261128
DESCRIPCION: CREACIÓN DE VISTAS
*/

--Aqui creamos la vista, para poder consultarla ms delnte
CREATE OR ALTER VIEW VWVistaResumenVentas
AS
SELECT
c.ClienteID,
c.Nombre AS Cliente,
c.Email,
COUNT(p.PedidoID) AS TotalPedidos,
ISNULL (SUM(p.Total), 0) AS MontoTotal,
MAX(p.Fecha) AS UltimaCompra
FROM Clientes AS c
LEFT JOIN Pedidos AS p
ON c.ClienteID = p.ClienteID
GROUP BY c.ClienteID, c.Nombre, c.Email;
GO

--GROUP BY manda a llamar tal cual el nombre

--Para consultar la vista

SELECT * FROM VWVistaResumenVentas

SELECT * FROM VWVistaResumenVentas
WHERE TotalPedidos >0
ORDER BY MontoTotal DESC;