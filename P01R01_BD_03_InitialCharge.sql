USE GenDic
GO

/*
Proyecto P01R01_BD_IGS
Autor: Isaias Gamez Salinas
Fecha: 20261124
Descripcion Carga Inicial
*/

INSERT INTO Productos (Nombre, Categoria, Precio, Stock)	--El INSERT INTO permite colocr datos en las tablas
															--estas se colocaran en el orden que se hayan colocadas as columnas
VALUES	('Cafe americano', 'Bebidas', 20.5, 5),				--El VALUES nos permite colocar nuevos valores en la tabla,
															--estos seran colocados en las columnas mencionadas en el mismo orden 
		('Cappuccino', 'Bebidas', 42.00, 100),
		('Concha de vainilla', 'Pan dulce', 15.00, 40),
        ('Dona de chocolate', 'Pan dulce', 18.50, 35),		--Los valores de solo texto se ponen entre comillas simples ''
        ('Bolillo tradicional', 'Pan salado', 3.50, 120),
        ('Croissant de mantequilla', 'Panadería fina', 28.00, 25),
        ('Pastel de tres leches (rebanada)', 'Repostería', 45.00, 15),
        ('Pan de muerto', 'Pan de temporada', 24.00, 30),
        ('Chocolate caliente', 'Bebidas', 35.00, 60);


INSERT INTO Clientes(Nombre, Email, Telefono)
VALUES	('Juan Perez', 'juan@email.com', '5551234567'),
		('Pamela', 'pamela@email.com', '9991234567'),
		('Carlos Mendoza', 'carlos.mendoza@email.com', '2221234567'),
		('Luis Alberto Gomez', 'luis.gomez@email.com', '8182345678'),
		('Maria Fernanda Lopez', 'mafer.lopez@email.com', '3338765432'),
		('Ana Sofia Ruiz', 'ana.ruiz@email.com', '5549876543'),
		('Jorge Ramirez', 'jorge.ramirez@email.com', '2229871234'),
		('Valeria Torres', 'valeria.torres@email.com', '9994567890'),
		('Roberto Sanchez', 'roberto.sanchez@email.com', '5512348901'),
		('Daniela Castro', 'daniela.castro@email.com', '4423456789');



INSERT INTO Pedidos(ClienteID, Total, Estado)
VALUES		(1, 77.50, 'Pendiente'),
			(5, 50.00, 'Completado'),
			(8, 104.00, 'Completado'),
			(7, 63.00, 'Pendiente'),
			(2, 88.50, 'Completado'),
			(9, 100.50, 'Completado'),
			(1, 57.50, 'Completado'),
			(10, 80.50, 'Pendiente'),
			(5, 93.50, 'Completado'),
			(2, 92.50, 'Completado');


INSERT INTO DetallesPedido(PedidoID, ProuctoID, ClienteID,Cantidad, PrecioUnitario)
VALUES	(1,1,1, 1,20.50),
		(1,2,1, 1,42.00),
		(1,3,1, 1,15.00),
		(2,4,5, 1,18.50),
		(2,5,5, 1,3.50),
		(2,6,5, 1,28.00),
		(3,7,8, 1,20.50),
		(3,8,8, 1,20.50),
		(3,9,8, 1,20.50),
		(4,1,7, 1,20.50),
		(4,3,7, 1,15.00),
		(4,5,7, 1,3.50),
		(4,8,7, 1,24.00),
		(5,2,2, 1,42.00),
		(5,4,2, 1,18.50),
		(5,6,2, 1,28.00),
		(6,9,9, 1,35.00),
		(6,1,9, 1,20.50),
		(6,7,9, 1,45.00),
		(7,3,1, 1,15.00),
		(7,8,1, 1,24.00),
		(7,4,1, 1,18.50),
		(8,5,10, 1,3.50),
		(8,2,10, 1,42.00),
		(8,9,10, 1,35.00),
		(9,6,5, 1,28.00),
		(9,7,5, 1,45.00),
		(9,1,5, 1,20.50),
		(10,4,2, 1,18.50),
		(10,3,2, 1,15.00),
		(10,8,2, 1,24.00),
		(10,9,2, 1,35.00);

