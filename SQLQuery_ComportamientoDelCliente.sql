--PREGUNTA 1:ingresos por genero - compracion de los ingresos
-- totales generados pro clientes hombres frente a mujeres

select sexo, sum(monto_de_comprar) as TotalComprado
from Cliente 
group by sexo


--PREGUNTA 2: USUARIOS DE DESCUENTOS CON ALTO GASTO
--IDENTIFICACION DE CLIENTES QUE UTILIZARON DESCUENTOS
-- PERO CUYO GASTO SUPERO EL IMPORTE MEDIO DE COMPRA
select idcliente, monto_de_comprar
from cliente
where descuento_aplicado= 'YES' and monto_de_comprar>=(select avg(monto_de_comprar) from cliente)

--59 ES EL PROMEDIO
select avg(monto_de_comprar) from cliente


--PREGUNTA 3: LOS 5 PRODUCTOS MEJOR VALORADOS
-- IDENTIFICACION DE LOS PRODUCTOS CON LAS VALOACIONES (comentarios) MEDIAS MAS ALTAS
SELECT top 5 articulo_comprado,     CAST(AVG(calificacion_del_cliente) AS DECIMAL(10,2)) AS promedio_calificacion_clienteFROM clienteGROUP BY articulo_compradoorder by CAST(AVG(calificacion_del_cliente) AS DECIMAL(10,2)) desc-- PREGUNTA 4: COMPARACION DE TIPOS DE ENVIO-- COMPARACION DE LOS IMPORTES MEDIOS DE COMPRA ENTRE ENVIOS ESTANDAR Y EXPRESselect tipo_de_envio, 	avg(monto_de_comprar) as Promedio_monto_de_comprafrom clientewhere tipo_de_envio in ('Standard','express')group by tipo_de_envio-- PREGUNTA 5: SUSCRIPTORES FRENTE A NO SUSCRIPTORES-- COMPARACIOND DEL GASTO MEDIO Y LOS INGRESOS TOTALES SEGUN EL ESTADO DE SUSCRIPCIONselect estado_de_suscripcion, count(idcliente) as totaldeclientes,avg(monto_de_comprar) as GastoPromedio, sum(monto_de_comprar) as TotalCompradofrom clientegroup by estado_de_suscripcionorder by TotalComprado, GastoPromedio desc-- PREGUNTA 6:PRODUCTOS CON ALTA DEPENDENCIA DE DESCUENTOS-- IDENTIFICACION DE LOS 5 PRODUCTOS CON MAYOR % DE COMPRAS REALIZADAS CON DESCUENTOselect top 5 articulo_comprado,		round(100.0*sum(case when descuento_aplicado='YES' then 1 else 0 end)/count(*),2) as tasa_de_descuentofrom clientegroup by articulo_compradoorder by tasa_de_descuento desc-- PREGUNTA 7: SEGMENTACION DE CLIENTES-- CLASIFICACION DE LOS CLIENTES EN SEGMENTOS(NUEVOS,RECURRENTES Y FIELES)--SEGUN SU HISTORIAL DE COMPRASwith tipo_cliente as (select idcliente, compras_anteriores,case 	when compras_anteriores = 1 then 'Nuevo'	when compras_anteriores between 2 and 10 then 'Recurrente'	else 'Leal'	end as Segmento_clientefrom cliente)select Segmento_Cliente, count(*) as Numero_de_clientesfrom tipo_clientegroup by Segmento_cliente-- PREGUNTA 8: LOS 3 MEJORES PRODUCTOS POR CATEGORIA -- LISTADO DE LOS PRODUCTOS MAS COMPRADOS EN CADA CATEGORIAwith CUENTADEARTICULOS AS (select categoria,		articulo_comprado,		count(idcliente) as TOTAL_DE_PEDIDOS,		row_number() over(partition by categoria order by count(idcliente) desc) as RANKING_DE_PRODUCTOSfrom cliente group by categoria, articulo_comprado)SELECT RANKING_DE_PRODUCTOS, CATEGORIA, ARTICULO_COMPRADO, TOTAL_DE_PEDIDOSfrom CUENTADEARTICULOSWHERE RANKING_DE_PRODUCTOS <=3-- PREGUNTA 9: CLIENTES RECURRENTES Y SUSCRIPCIONES-- ANALISIS DE SI LOS CLIENTES CON MAS DE 5 COMPRAS TINEN MAYOR PROBABILIDAD DE SUSCRIBIRSEselect estado_de_suscripcion,		count(idcliente) as Compras_recurrentesfrom clientewhere compras_anteriores>5group by estado_de_suscripcion