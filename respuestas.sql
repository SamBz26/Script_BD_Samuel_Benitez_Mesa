-- RESPUESTAS --

-- Ejercicio 1 --

SELECT p.nombre AS nombre_del_producto , 
c.nombre AS categoria, 
cs.nombre AS Sub_Categoria
FROM productos p
INNER JOIN subcategorias cs ON cs.id_subcategoria = p.id_subcategoria
INNER JOIN categorias c ON c.id_categoria = cs.id_categoria;

-- Ejercicio 2 --

SELECT c.nombre AS Nombre_Cliente, 
a.nombre AS Nombre_Administrador,
v.total AS Total_De_Venta,
v.fecha As Fecha_De_Venta
FROM ventas v
INNER JOIN clientes c ON c.id_cliente = v.id_cliente
INNER JOIN  administradores a ON a.id_admin = v.id_admin
ORDER BY Fecha_De_Venta DESC;

-- Ejercicio 3 --

SELECT p.nombre AS Producto,
dv.cantidad AS Cantidad,
dv.precio_unitario AS Precio_Unitario,
dv.subtotal AS Subtotal
FROM detalle_ventas dv
INNER JOIN productos p ON p.id_producto = dv.id_producto
WHERE dv.id_detalle = 1 ;

-- Ejercicio 4 --

SELECT p.nombre AS Producto,
pr.nombre AS Proveedor,
pr.nit AS NIT
FROM productos p
INNER JOIN proveedores pr ON pr.id_proveedor = p.id_proveedor;

-- Ejercicio 5 --
SELECT c.nombre AS Categoria,
SUM(dv.subtotal) AS Total_Vendido
FROM detalle_ventas dv
INNER JOIN productos p ON p.id_producto = dv.id_producto
INNER JOIN subcategorias sc ON sc.id_subcategoria = p.id_subcategoria
INNER JOIN categorias c ON c.id_categoria = sc.id_categoria
GROUP BY Categoria;


