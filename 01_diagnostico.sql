-- Consulta 1: proveedores ordenados por ciudad

SELECT *
FROM compras.proveedor
ORDER BY ciudad
GO

-- Consulta 2: orden de compra con fecha, numero y nombre del proveedor
SELECT c.numero, c.fecha, p.razon_social
FROM compras.orden_compra AS c
INNER JOIN compras.proveedor AS p
ON p.id_proveedor = c.id_proveedor
GO

-- Consulta 3: numero de la orden y la cantidad


SELECT o.id_orden,o.numero,COUNT(*) AS Cantidad
FROM compras.orden_compra AS o
INNER JOIN compras.orden_compra_detalle AS d
ON d.id_orden = o.id_orden 
GROUP BY o.id_orden,o.numero
GO

-- Consulta 4: articulos que no se han pedido en ninguna requisicion

SELECT *
FROM inventario.articulo
WHERE id_articulo NOT IN(
	SELECT id_articulo
	FROM compras.requisicion_detalle
)
GO

-- Consulta 5: sumar el valor total  de cada renglon de una orden 

SELECT id_orden, SUM(subtotal) AS Total
FROM compras.orden_compra_detalle 
GROUP BY id_orden
GO


-- Pendiente: LEFT JOIN