# Data Warehouse Perú Compras — SQL Server

## Objetivo

Implementar un modelo estrella en SQL Server para analizar las compras públicas del Estado Peruano a partir de los datos abiertos de Perú Compras (órdenes de bienes en archivos CSV delimitados por punto y coma).
El flujo cubre desde la ingesta cruda y controles de calidad hasta una capa analítica y un tablero ejecutivo automatizado en Power BI.

## Estructura del proyecto

- `data/` — Archivos CSV mensuales de órdenes electrónicas de Perú Compras, de mayo a noviembre de 2026 (`data/raw/ReportePCBienes202605.csv` a `data/raw/ReportePCBienes202611.csv`).
- `sql/` — Scripts T-SQL de staging, validaciones de calidad, modelo estrella `dw` y vistas `mart`.
- `BI/` — Tablero ejecutivo de Power BI Desktop (`BI/DW_Compras_Publicas.pbix`) y captura del tablero (`BI/Dashboard.png`).

## Scripts (orden de ejecución)

1. `sql/01CrearBaseyStagin.sql` — Crea la base de datos `compraspublicas` y los esquemas `stg`, `dw` y `mart`. Crea la tabla `stg.ReporteBienes` y carga mediante `BULK INSERT`, a través de la vista `stg.vw_ReporteBienes_Raw`, los CSV de mayo a octubre de 2026, registrando el mes de origen en `ARCHIVO_ORIGEN`.
2. `sql/02ValidacionesCalidadstg.sql` — Revisa los tipos de datos de `stg.ReporteBienes`, cuenta los nulos de `SUB_TOTAL`, `IGV` y `TOTAL`, y detecta duplicados por `ORDEN_ELECTRÓNICA`.
3. `sql/03CreaDimensionesyHechossql.sql` — Crea y carga las dimensiones `dim_proveedor`, `dim_entidad` y `dim_tiempo`, y la tabla de hechos `fact_ordenes`, en el esquema `dw`.
4. `sql/04.VistasMartKPIS.sql` — Crea el esquema `mart` si no existe y define las vistas analíticas de KPIs.

## Vistas del esquema mart

| Vista | Descripción |
| --- | --- |
| `mart.ventaspormes` | Compras mensuales agrupadas por año y mes, suma de `TOTAL` |
| `mart.rankingproveedores` | Proveedores rankeados por monto total de compra con `ROW_NUMBER` |
| `mart.comprasentidad` | Gasto total por entidad contratante |
| `mart.ticketpromedio` | Monto promedio por orden electrónica con `CAST` a `DECIMAL(18,2)` |

## Dashboard en Power BI 

- **Archivo:** `BI/DW_Compras_Publicas.pbix`
- **Título e identidad:** *Tablero de Control Compras Públicas Perú Compras* con escudo del Perú en formato PNG.
- **KPIs principales (5 tarjetas):** Gasto total, Gasto orden máxima, Gasto orden mínima, N.º de órdenes y Ticket promedio.
- **Visualizaciones y filtros:** evolución mensual ordenada cronológicamente mediante **Ordenar por columna `MES`** en `dw.dim_tiempo`, histograma de montos, gráfico circular (torta) de 2 categorías, ranking de proveedores, gasto por entidad y filtro interactivo de mes.
- **Paleta institucional:** fondo `#F4F6F9`, tarjetas `#FFFFFF`, azul institucional `#1B365D` y naranja apagado `#D97736` para alertas.
- **Formato numérico:** separador de miles, 2 decimales para montos y 0 decimales para conteos.

![Dashboard de compras públicas](BI/Dashboard.png)

## Automatización con SQL Server Agent 

- **Servicio:** SQL Server Agent habilitado en modo **Automático**.
- **Trabajo (Job):** `CargaStagingPeruCompras` (base de datos `ComprasPublicas`).
- **Paso 1 (`PasoCargaCSV`):** carga incremental sin `TRUNCATE` mediante `BULK INSERT` hacia `stg.ReporteBienes_Temp`, seguido de `DELETE` + `INSERT ... WHERE NOT EXISTS` dentro de una transacción comparando `ORDEN_ELECTRÓNICA` y `FECHA_FORMALIZACIÓN` contra `stg.ReporteBienes`.
- **Paso 2 (`PasoTransformacionDW`):** carga incremental del esquema estrella mediante 4 `INSERT ... WHERE NOT EXISTS` en orden referencial (`dw.dim_proveedor`, `dw.dim_entidad`, `dw.dim_tiempo` con `SET LANGUAGE SPANISH` y `dw.fact_ordenes`).
- **Programación (`DiarioPeruCompras`):** ejecución diaria a las 8:00 a. m., sin fecha de finalización.

## Validación de la carga incremental 

- Ejecución de prueba completada con éxito de extremo a extremo: `stg.ReporteBienes` pasó de **42,264** a **48,815** filas (6,551 órdenes nuevas sin duplicados), el esquema `dw` se actualizó incrementalmente y Power BI reflejó automáticamente los datos de **noviembre**.
