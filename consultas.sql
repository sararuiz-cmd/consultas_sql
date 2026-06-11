use VentasDB
--Contar cuántos productos existen
select count(*) as cantidad from Productos
--Mostrar los primeros 3 productos
select top 3 * from Productos
--Mostrar todos los productos
select * from Productos
--Ordenar productos por precio ascendente
select * from Productos order by Precio asc
--Mostrar todos los clientes
select * from Clientes
--Mostrar clientes de Managua
select * from Clientes

--Mostrar los nombres y precios de los productos
select NombreProducto,Precio from Productos
--Mostrar productos con precio mayor a 200
select * from Productos where Precio>200
--Ordenar clientes por apellido
select * from Clientes order by Apellidos
--Mostrar empleados con salario superior a 1200
select * from Empleados where Salario>1200
select * from Facturas
select * from DetalleFactura
--Mostrar cliente, factura y fecha de compra

select concat(c.Nombres,' ',c.Apellidos) as Cliente,
f.IdFactura,
f.IdEmpleado as vendedor,
f.FechaFactura
	
from Clientes c inner join Facturas f on c.IdCliente=f.IdCliente
--Mostrar factura y nombre del cliente
select f.IdFactura,
f.IdEmpleado as vendedor,
c.Nombres as Cliente
from Clientes c inner join Facturas f on c.IdCliente=f.IdCliente
--Mostrar detalle de factura con nombre del producto
select p.NombreProducto,
df.IdDetalle,
df.IdFactura,
df.Cantidad,
df.PrecioVenta
from DetalleFactura df inner join Productos p on df.IdProducto=p.IdProducto
--Mostrar cantidad vendida por producto
select p.NombreProducto,
df.Cantidad
from DetalleFactura df inner join Productos p on df.IdProducto=p.IdProducto
--Mostrar factura y empleado que realizó la venta
select concat(e.Nombres,' ',e.Apellidos) as Empleado, 
f.IdEmpleado,
f.IdFactura,
f.IdCliente,
f.FechaFactura
from Facturas f inner join Empleados e on f.IdEmpleado=e.IdEmpleado
--Mostrar todas las ventas realizadas por Juan Pérez

select c.Nombres,
c.Apellidos,
c.Ciudad,
c.FechaRegistro,
c.IdCliente,
c.LimiteCredito,
count(distinct f.IdFactura) as venta
from Facturas f inner join Clientes c on f.IdCliente=c.IdCliente
where CONCAT(c.Nombres,' ',c.Apellidos)  like 'Juan Pérez'
group by c.Nombres,c.Apellidos,c.Ciudad,c.FechaRegistro,c.IdCliente,c.LimiteCredito

--Mostrar productos vendidos en cada factura
select * from DetalleFactura
select p.NombreProducto,
df.IdFactura,
df.PrecioVenta,
df.Cantidad*df.PrecioVenta as Total
from DetalleFactura df inner join  Productos p on df.IdProducto=p.IdProducto group by df.IdFactura,df.PrecioVenta,p.NombreProducto, df.Cantidad,df.PrecioVenta

--Mostrar cliente, producto y cantidad comprada
select concat(c.Nombres,' ',c.Apellidos) as Cliente,
	p.NombreProducto,
	df.Cantidad
from Clientes c inner join Facturas f on c.IdCliente=f.IdCliente inner join DetalleFactura df on f.IdFactura=df.IdFactura inner join Productos p on p.IdProducto=df.IdProducto

--Calcular total vendido por producto
