USE GenDic
GO

--Tablas temporales

--Tabla tipo VARIABLE esta vive en el tiemo de ejecucion del script, se ejeuta todo junto
DECLARE
@tabla1 table(
id INT,
nombre VARCHAR,
TELEFONO NUMERIC(10)
);

INSERT INTO @TABLA1 VALUES(1,'J',123);

SELECT * from @TABLA1;


--tEMPORALY TABLES
--#tEMPORALY TABLE ESTA VIVE DURANTE EL TIEMPO DE SESION
--HASTA QUECERRAMOS EL SERVIDOR LOS DATOS ESTAN ALOJADO ISICAMENTE

CREATE TABLE #uers(
nombre VARCHAR(10),
clave VARCHAR(10),
PRIMARY KEY(nombre)
)
select * from #users;

insert into #users vlues('nek','123');

-------------------------------------------

DECLARE
@tablaClientes table(
		ClienteID INT PRIMARY KEY IDENTITY(1,1),
				Nombre NVARCHAR(100) NOT NULL,
				Email NVARCHAR(100) NOT NULL,
				Telefono NVARCHAR(15) DEFAULT 'Sin número'
);

INSERT INTO @tablaClientes VALUES
('Juan Perez', 'juan@email.com', '5551234567');

SELECT * from @tablaClientes;

--

CREATE TABLE #Clientes(
ClienteID INT PRIMARY KEY IDENTITY(1,1),
				Nombre NVARCHAR(100) NOT NULL,
				Email NVARCHAR(100) NOT NULL,
				Telefono NVARCHAR(15) DEFAULT 'Sin número'
)
select * from #Clientes;

insert into #Clientes values ('Juan Perez', 'juan@email.com', '5551234567');

---------------------------------------------

DECLARE
@tablaProductos table(
		ProductoID INT PRIMARY KEY IDENTITY(1,1), --Le estas dando Identidad Referencial
				Nombre NVARCHAR(100) NOT NULL,
				Categoria NVARCHAR(50) NOT NULL,
				Precio DECIMAL(10,2) NOT NULL,
				Stock INT DEFAULT 0,
				FechaCreacion DATETIME DEFAULT GETDATE()
);

INSERT INTO @tablaProductos VALUES('Cafe americano', 'Bebidas', 20.5, 5, DEFAULT );

SELECT * from @tablaProductos;

--

CREATE TABLE #Producto(
	ProductoID INT PRIMARY KEY IDENTITY(1,1), --Le estas dando Identidad Referencial
				Nombre NVARCHAR(100) NOT NULL,
				Categoria NVARCHAR(50) NOT NULL,
				Precio DECIMAL(10,2) NOT NULL,
				Stock INT DEFAULT 0,
				FechaCreacion DATETIME DEFAULT GETDATE()
)
select * from #Producto;

insert into #Producto values('Cafe americano', 'Bebidas', 20.5, 5, DEFAULT );

------------------------------------
DECLARE
@Pedido table(
				PedidoID INT PRIMARY KEY IDENTITY(1,1),
				ClienteID INT,
				Fecha DATETIME DEFAULT GETDATE(),
				Total DECIMAL(10,2) NOT NULL,
				Estado NVARCHAR(20) DEFAULT 'Pendientes'
);

INSERT INTO @Pedido VALUES(1, DEFAULT, 125.50, 'Completado');

SELECT * from @Pedido;

--

CREATE TABLE #Pedido(
PedidoID INT PRIMARY KEY IDENTITY(1,1),
				ClienteID INT,
				Fecha DATETIME DEFAULT GETDATE(),
				Total DECIMAL(10,2) NOT NULL,
				Estado NVARCHAR(20) DEFAULT 'Pendientes'
)
select * from #Pedido;

insert into #Pedido values('nek','123');
---------------------------

DECLARE
@AuditoriaProductos table(
id INT,
nombre VARCHAR,
TELEFONO NUMERIC(10)
);

INSERT INTO @AuditoriaProductos VALUES(1,'Juan',5574900016);

SELECT * from @AuditoriaProductos;

--

CREATE TABLE #uers(
nombre VARCHAR(10),
clave VARCHAR(10),
PRIMARY KEY(nombre)
)
select * from #users;

insert into #users vlues('nek','123');
--------------------------

DECLARE
@tabla1 table(
id INT,
nombre VARCHAR,
TELEFONO NUMERIC(10)
);

INSERT INTO @TABLA1 VALUES(1,'J',123);

SELECT * from @TABLA1;

--

CREATE TABLE #uers(
nombre VARCHAR(10),
clave VARCHAR(10),
PRIMARY KEY(nombre)
)
select * from #users;

insert into #users vlues('nek','123');