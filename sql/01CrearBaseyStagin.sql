--Paso11: creamos la base de datos
CREATE DATABASE compraspublicas;
GO

USE compraspublicas;
GO

--Paso 2: creamos el esquema
CREATE SCHEMA stg;  --Recibe los datos crudos
GO

CREATE SCHEMA dw;   --Donde vive el modelo estrella con datos normalizados con llaves y relaciones
GO

CREATE SCHEMA mart; --Capa de consumo, se arma vistas o kpis de un area específica
GO

--Paso 3: Crear la tabla de stagin

DROP TABLE IF EXISTS stg.ReporteBienes;
GO

CREATE TABLE stg.ReporteBienes (
    FECHA_PROCESO               DATETIME,
    RUC_PROVEEDOR               NVARCHAR(50),
    PROVEEDOR                   NVARCHAR(200),
    RUC_ENTIDAD                 NVARCHAR(50),
    ENTIDAD                     NVARCHAR(200),
    TIPO_PROCEDIMIENTO          NVARCHAR(50),
    ORDEN_ELECTRÓNICA           NVARCHAR(50),
    ORDEN_ELECTRÓNICA_GENERADA  NVARCHAR(200),
    ESTADO_ORDEN_ELECTRÓNICA    NVARCHAR(50),
    DOCUMENTO_ESTADO_OCAM       NVARCHAR(255),
    FECHA_FORMALIZACIÓN         DATETIME,
    FECHA_ÚLTIMO_ESTADO         DATETIME,
    SUB_TOTAL                   DECIMAL(18,2),
    IGV                         DECIMAL(18,2),
    TOTAL                       DECIMAL(18,2),
    ORDEN_DIGITALIZADA          NVARCHAR(MAX),
    DESCRIPCIÓN_ESTADO          NVARCHAR(250),
    DESCRIPCIÓN_CESIÓN_DERECHOS NVARCHAR(200),
    ACUERDO_MARCO               NVARCHAR(200),
    ARCHIVO_ORIGEN              NVARCHAR(10)
);
GO

IF OBJECT_ID('stg.vw_ReporteBienes_Raw', 'V') IS NOT NULL
    EXEC sp_refreshview 'stg.vw_ReporteBienes_Raw';
GO

CREATE OR ALTER VIEW stg.vw_ReporteBienes_Raw AS
SELECT
    FECHA_PROCESO,
    RUC_PROVEEDOR,
    PROVEEDOR,
    RUC_ENTIDAD,
    ENTIDAD,
    TIPO_PROCEDIMIENTO,
    ORDEN_ELECTRÓNICA,
    ORDEN_ELECTRÓNICA_GENERADA,
    ESTADO_ORDEN_ELECTRÓNICA,
    DOCUMENTO_ESTADO_OCAM,
    FECHA_FORMALIZACIÓN,
    FECHA_ÚLTIMO_ESTADO,
    SUB_TOTAL,
    IGV,
    TOTAL,
    ORDEN_DIGITALIZADA,
    DESCRIPCIÓN_ESTADO,
    DESCRIPCIÓN_CESIÓN_DERECHOS,
    ACUERDO_MARCO
FROM stg.ReporteBienes;
GO
--Paso 4: Hacer la ingesta de datos

BULK INSERT stg.vw_ReporteBienes_Raw FROM 'C:\Freelance\Proyectos\dw_peru_compras_sqlserver\data\raw\ReportePCBienes202605.csv'
WITH(
	FIELDTERMINATOR = ';', --Dilimita las columnas
	FIRSTROW = 2,
	ROWTERMINATOR = '0x0a', --Marca donde termina cada fila
	CODEPAGE = '1252',--Traduce los bits del archivo a caracteres
	KEEPNULLS, --Mantiene los nulos 
	TABLOCK    --Bloquea la tabla para que la carga sea mas rápido
);
GO

--4.1 Update Origen 
UPDATE  stg.ReporteBienes 
SET ARCHIVO_ORIGEN = '202605'
WHERE ARCHIVO_ORIGEN IS NULL;
GO


BULK INSERT stg.vw_ReporteBienes_Raw FROM 'C:\Freelance\Proyectos\dw_peru_compras_sqlserver\data\raw\ReportePCBienes202606.csv'
WITH(
	FIELDTERMINATOR = ';', --Dilimita las columnas
	FIRSTROW = 2,
	ROWTERMINATOR = '0x0a', --Marca donde termina cada fila
	CODEPAGE = '1252',--Traduce los bits del archivo a caracteres
	KEEPNULLS, --Mantiene los nulos 
	TABLOCK    --Bloquea la tabla para que la carga sea mas rápido
);
GO

UPDATE  stg.ReporteBienes 
SET ARCHIVO_ORIGEN = '202606'
WHERE ARCHIVO_ORIGEN IS NULL;
GO

BULK INSERT stg.vw_ReporteBienes_Raw FROM 'C:\Freelance\Proyectos\dw_peru_compras_sqlserver\data\raw\ReportePCBienes202607.csv'
WITH(
	FIELDTERMINATOR = ';', --Dilimita las columnas
	FIRSTROW = 2,
	ROWTERMINATOR = '0x0a', --Marca donde termina cada fila
	CODEPAGE = '1252',--Traduce los bits del archivo a caracteres
	KEEPNULLS, --Mantiene los nulos 
	TABLOCK    --Bloquea la tabla para que la carga sea mas rápido
);
GO

UPDATE  stg.ReporteBienes 
SET ARCHIVO_ORIGEN = '202607'
WHERE ARCHIVO_ORIGEN IS NULL;
GO

BULK INSERT stg.vw_ReporteBienes_Raw FROM 'C:\Freelance\Proyectos\dw_peru_compras_sqlserver\data\raw\ReportePCBienes202608.csv'
WITH(
	FIELDTERMINATOR = ';', --Dilimita las columnas
	FIRSTROW = 2,
	ROWTERMINATOR = '0x0a', --Marca donde termina cada fila
	CODEPAGE = '1252',--Traduce los bits del archivo a caracteres
	KEEPNULLS, --Mantiene los nulos 
	TABLOCK    --Bloquea la tabla para que la carga sea mas rápido
);
GO

UPDATE  stg.ReporteBienes 
SET ARCHIVO_ORIGEN = '202608'
WHERE ARCHIVO_ORIGEN IS NULL;
GO

BULK INSERT stg.vw_ReporteBienes_Raw FROM 'C:\Freelance\Proyectos\dw_peru_compras_sqlserver\data\raw\ReportePCBienes202609.csv'
WITH(
	FIELDTERMINATOR = ';', --Dilimita las columnas
	FIRSTROW = 2,
	ROWTERMINATOR = '0x0a', --Marca donde termina cada fila
	CODEPAGE = '1252',--Traduce los bits del archivo a caracteres
	KEEPNULLS, --Mantiene los nulos 
	TABLOCK    --Bloquea la tabla para que la carga sea mas rápido
);
GO

UPDATE  stg.ReporteBienes 
SET ARCHIVO_ORIGEN = '202609'
WHERE ARCHIVO_ORIGEN IS NULL;
GO

BULK INSERT stg.vw_ReporteBienes_Raw FROM 'C:\Freelance\Proyectos\dw_peru_compras_sqlserver\data\raw\ReportePCBienes202610.csv'
WITH(
	FIELDTERMINATOR = ';', --Dilimita las columnas
	FIRSTROW = 2,
	ROWTERMINATOR = '0x0a', --Marca donde termina cada fila
	CODEPAGE = '1252',--Traduce los bits del archivo a caracteres
	KEEPNULLS, --Mantiene los nulos 
	TABLOCK    --Bloquea la tabla para que la carga sea mas rápido
);
GO

UPDATE  stg.ReporteBienes 
SET ARCHIVO_ORIGEN = '202610'
WHERE ARCHIVO_ORIGEN IS NULL;
GO

SELECT COUNT(*) FROM stg.ReporteBienes;
GO


