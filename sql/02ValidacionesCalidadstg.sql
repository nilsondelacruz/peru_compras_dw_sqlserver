--validaciones de calidad
USE compraspublicas;
go


--Paso 1: Inspección del catalogo del sistema DataProfile perfilado de datos
SELECT 
	c.name AS columna,
	t.name AS tipo_dato,
	c.max_length,
	c.is_nullable
FROM sys.columns c
inner join sys.types t
	on c.user_type_id = t.user_type_id
where c.object_id= OBJECT_ID('stg.ReporteBienes')
ORDER BY c.column_id;
GO

--Paso 2: Verificar si hay nulos en las columnas de metricas
select count(CASE WHEN SUB_TOTAL IS NULL THEN 1 END) AS NULOS_SUBTOTAL , count(CASE WHEN IGV IS NULL THEN 1 END) NULOS_IGV, count(CASE WHEN TOTAL IS NULL THEN 1 END) NULOS_TOTAL
from stg.ReporteBienes;
GO

--Paso 3: verifica duplicados
select ORDEN_ELECTRÓNICA, count(*) as cantidad_registrada
from stg.ReporteBienes
group by orden_electrónica
having count(*)>1;
GO
