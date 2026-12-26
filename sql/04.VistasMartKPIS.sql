--VISTAS DEL MART

USE compraspublicas;
GO

--creamos esquema
IF NOT EXISTS (SELECT 1 FROM sys.schemas WHERE name = 'mart')
    EXEC('CREATE SCHEMA mart AUTHORIZATION dbo;');
GO

--definimos la 1er vista
/*cuanto se compro por mes*/

CREATE OR ALTER VIEW mart.ventaspormes AS (
SELECT NOM_MES,AÑO, SUM(TOTAL) AS TOTAL
FROM dw.fact_ordenes as fo
INNER JOIN dw.dim_tiempo as dt
ON fo.FECHA=dt.FECHA
GROUP BY NOM_MES, AÑO);
GO

/*ranking proveedores. que proveedores recibieron mas dinero en ordenes de compra*/

CREATE OR ALTER VIEW mart.rankingproveedores AS (
SELECT fo.RUC_PROVEEDOR, PROVEEDOR, SUM(TOTAL) AS TOTAL, ROW_NUMBER() OVER (ORDER BY SUM(TOTAL)  DESC) AS RANKING
FROM dw.fact_ordenes AS fo
INNER JOIN dw.dim_proveedor as dp
ON fo.RUC_PROVEEDOR= dp.RUC_PROVEEDOR
GROUP BY fo.RUC_PROVEEDOR, PROVEEDOR);
GO

/*Como se reparte el gasto entre las entidades que compran*/

CREATE OR ALTER VIEW mart.comprasentidad as 
SELECT fo.RUC_ENTIDAD, ENTIDAD , SUM(TOTAL) AS TOTAL
FROM DW.fact_ordenes AS fo
INNER JOIN dw.dim_entidad as de
ON fo.RUC_ENTIDAD = de.RUC_ENTIDAD
GROUP BY  fo.RUC_ENTIDAD, ENTIDAD;
GO

/*cuanto dinero representa en promedio cada orden de compra, TICKET PROMEDIO*/

CREATE OR ALTER VIEW mart.ticketpromedio AS
SELECT CAST(SUM(TOTAL)/COUNT(ORDEN_ELECTRÓNICA) AS DECIMAL(18,2)) AS TICKET_PROMEDIO
FROM dw.fact_ordenes;
GO
