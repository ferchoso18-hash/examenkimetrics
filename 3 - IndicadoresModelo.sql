

--MEJORES 3 VENDEDORES NACIONALES 
SELECT hec.Id_Vendedor
      ,dim.Nombre_Vendedor
      ,dim.Id_Tienda_Actual
      ,sum(hec.Monto_Total) Monto_Total
FROM HECHOS_VENTAS hec
INNER JOIN DIM_VENDEDOR dim ON dim.Id_Vendedor = hec.Id_Vendedor 
group by hec.Id_Vendedor
      ,dim.Nombre_Vendedor
      ,dim.Id_Tienda_Actual
order by Monto_Total DESC
limit 3;

--MEJOR VENTA DE PRODUCTOS 
SELECT hec.Id_Producto
      ,dim.Nombre_Producto
      ,sum(hec.Unidades_Producto) Unidades_Producto
      ,sum(hec.Monto_Total) Monto_Total
FROM HECHOS_VENTAS hec
INNER JOIN DIM_PRODUCTO dim ON dim.Id_Producto = hec.Id_Producto 
group by hec.Id_Producto
      ,dim.Nombre_Producto
order by Monto_Total DESC
limit 3;


--TEMPORADAS CON MEJOR VENTA 
SELECT sum(hec.Monto_Total) MONTO_TOTAL
      ,dim.Nombre_Cliente
FROM HECHOS_VENTAS hec
INNER JOIN DIM_CLIENTE dim ON dim.Id_Cliente = hec.Id_Cliente
GROUP BY Nombre_Cliente
order by Monto_Total DESC 
limit 3
;


--CLIENTES MAS ACTIVOS
SELECT sum(hec.Monto_Total) MONTO_TOTAL
      ,dim.Nombre_Cliente
FROM HECHOS_VENTAS hec
INNER JOIN DIM_CLIENTE dim ON dim.Id_Cliente = hec.Id_Cliente
GROUP BY Nombre_Cliente
order by Monto_Total DESC 
limit 3
;


