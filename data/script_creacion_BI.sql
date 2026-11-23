-- Limpieza y Creacion del modelo de BI
USE GD2C_2026
GO

-- Dropeo de vistas

DROP VIEW IF EXISTS LAS_DIVINAS.BI_View_Facturacion_Mensual_Ventas
DROP VIEW IF EXISTS LAS_DIVINAS.BI_View_Ticket_Promedio_Ventas
DROP VIEW IF EXISTS LAS_DIVINAS.BI_View_Porcentaje_Ventas_Tipo_Producto
DROP VIEW IF EXISTS LAS_DIVINAS.BI_View_Promedio_Horas_Alquiler
DROP VIEW IF EXISTS LAS_DIVINAS.BI_View_Top5_Categorias_Alquiladas
DROP VIEW IF EXISTS LAS_DIVINAS.BI_View_Desvio_Promedio_Reparaciones
DROP VIEW IF EXISTS LAS_DIVINAS.BI_View_Ranking_Categorias_Repuestos
DROP VIEW IF EXISTS LAS_DIVINAS.BI_View_Porcentaje_Ingreso_Reparaciones
DROP VIEW IF EXISTS LAS_DIVINAS.BI_View_Promedio_Unidades_Compradas
DROP VIEW IF EXISTS LAS_DIVINAS.BI_View_Compras_Mensuales_Local
DROP VIEW IF EXISTS LAS_DIVINAS.BI_View_Facturacion_Mensual_Negocio
GO

-- Dropeo de procedures

DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_dim_tiempo
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_dim_rango_etario
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_dim_tipo_producto
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_dim_local
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_dim_categoria_bicicleta
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_dim_categoria_repuesto
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_dim_tipo_ingreso_reparacion
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_ventas
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_alquileres
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_reparaciones
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_ingresos_reparacion
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_repuestos_utilizados
DROP PROCEDURE IF EXISTS LAS_DIVINAS.BI_cargar_compras
GO

-- Dropeo de funciones

DROP FUNCTION IF EXISTS LAS_DIVINAS.BI_obtener_rango_etario
DROP FUNCTION IF EXISTS LAS_DIVINAS.BI_fecha_en_dias
GO

-- Dropeo de tablas

DROP TABLE IF EXISTS LAS_DIVINAS.BI_Ventas
DROP TABLE IF EXISTS LAS_DIVINAS.BI_Alquileres
DROP TABLE IF EXISTS LAS_DIVINAS.BI_Reparaciones
DROP TABLE IF EXISTS LAS_DIVINAS.BI_Ingresos_Reparacion
DROP TABLE IF EXISTS LAS_DIVINAS.BI_Repuestos_Utilizados
DROP TABLE IF EXISTS LAS_DIVINAS.BI_Compras

DROP TABLE IF EXISTS LAS_DIVINAS.BI_Dim_Tiempo
DROP TABLE IF EXISTS LAS_DIVINAS.BI_Dim_Rango_Etario
DROP TABLE IF EXISTS LAS_DIVINAS.BI_Dim_Tipo_Producto
DROP TABLE IF EXISTS LAS_DIVINAS.BI_Dim_Local
DROP TABLE IF EXISTS LAS_DIVINAS.BI_Dim_Categoria_Bicicleta
DROP TABLE IF EXISTS LAS_DIVINAS.BI_Dim_Categoria_Repuesto
DROP TABLE IF EXISTS LAS_DIVINAS.BI_Dim_Tipo_Ingreso_Reparacion
GO

-- 1) Creacion de dimensiones

-- 1.1) Tiempo, Rango_Etario

CREATE TABLE LAS_DIVINAS.BI_Dim_Tiempo (
    Tiempo_Id INT IDENTITY(1,1) PRIMARY KEY,
    Tiempo_Anio INT NOT NULL,
    Tiempo_Trimestre INT NOT NULL CHECK (Tiempo_Trimestre BETWEEN 1 AND 4),
    Tiempo_Mes INT NOT NULL CHECK (Tiempo_Mes BETWEEN 1 AND 12),
    UNIQUE (Tiempo_Anio, Tiempo_Mes)
)
GO

CREATE TABLE LAS_DIVINAS.BI_Dim_Rango_Etario (
    Rango_Etario_Id INT PRIMARY KEY,
    Rango_Etario_Descripcion VARCHAR(255) NOT NULL UNIQUE,
    Rango_Etario_Edad_Minima INT NOT NULL,
    Rango_Etario_Edad_Maxima INT NOT NULL
)
GO

-- 1.2) Tipo_Producto, Local, Categoria_Bicicleta, Categoria_Repuesto, Tipo_Ingreso_Reparacion

CREATE TABLE LAS_DIVINAS.BI_Dim_Tipo_Producto (
    Tipo_Producto_Id INT PRIMARY KEY,
    Tipo_Producto_Descripcion VARCHAR(255) NOT NULL UNIQUE
)
GO

CREATE TABLE LAS_DIVINAS.BI_Dim_Local (
    Local_Id INT PRIMARY KEY,
    Local_Nombre VARCHAR(255) NOT NULL UNIQUE
)
GO

CREATE TABLE LAS_DIVINAS.BI_Dim_Categoria_Bicicleta (
    Categoria_Bicicleta_Id INT PRIMARY KEY,
    Categoria_Bicicleta_Descripcion VARCHAR(255) NOT NULL UNIQUE
)
GO

CREATE TABLE LAS_DIVINAS.BI_Dim_Categoria_Repuesto (
    Categoria_Repuesto_Id INT PRIMARY KEY,
    Categoria_Repuesto_Descripcion VARCHAR(255) NOT NULL UNIQUE
)
GO

CREATE TABLE LAS_DIVINAS.BI_Dim_Tipo_Ingreso_Reparacion (
    Tipo_Ingreso_Id INT PRIMARY KEY,
    Tipo_Ingreso_Descripcion VARCHAR(255) NOT NULL UNIQUE
)
GO

-- 2) Creacion de tablas de medicion

-- 2.1) Venta, Alquiler

CREATE TABLE LAS_DIVINAS.BI_Ventas (
    Tiempo_Id INT NOT NULL,
    Local_Id INT NOT NULL,
    Rango_Etario_Id INT NOT NULL,
    Tipo_Producto_Id INT NOT NULL,
    Cantidad_Ventas INT NOT NULL,
    Cantidad_Unidades INT NOT NULL,
    Importe_Total NUMERIC(38,2) NOT NULL,
    PRIMARY KEY (Tiempo_Id, Local_Id, Rango_Etario_Id, Tipo_Producto_Id),
    FOREIGN KEY (Tiempo_Id) REFERENCES LAS_DIVINAS.BI_Dim_Tiempo(Tiempo_Id),
    FOREIGN KEY (Local_Id) REFERENCES LAS_DIVINAS.BI_Dim_Local(Local_Id),
    FOREIGN KEY (Rango_Etario_Id) REFERENCES LAS_DIVINAS.BI_Dim_Rango_Etario(Rango_Etario_Id),
    FOREIGN KEY (Tipo_Producto_Id) REFERENCES LAS_DIVINAS.BI_Dim_Tipo_Producto(Tipo_Producto_Id)
)
GO

CREATE TABLE LAS_DIVINAS.BI_Alquileres (
    Tiempo_Id INT NOT NULL,
    Local_Id INT NOT NULL,
    Rango_Etario_Id INT NOT NULL,
    Categoria_Bicicleta_Id INT NOT NULL,
    Cantidad_Alquileres INT NOT NULL,
    Horas_Totales NUMERIC(38,2) NOT NULL,
    Importe_Total NUMERIC(38,2) NOT NULL,
    PRIMARY KEY (Tiempo_Id, Local_Id, Rango_Etario_Id, Categoria_Bicicleta_Id),
    FOREIGN KEY (Tiempo_Id) REFERENCES LAS_DIVINAS.BI_Dim_Tiempo(Tiempo_Id),
    FOREIGN KEY (Local_Id) REFERENCES LAS_DIVINAS.BI_Dim_Local(Local_Id),
    FOREIGN KEY (Rango_Etario_Id) REFERENCES LAS_DIVINAS.BI_Dim_Rango_Etario(Rango_Etario_Id),
    FOREIGN KEY (Categoria_Bicicleta_Id) REFERENCES LAS_DIVINAS.BI_Dim_Categoria_Bicicleta(Categoria_Bicicleta_Id)
)
GO

-- 2.2) Reparacion, Ingreso_Reparacion, Repuesto_Utilizado

CREATE TABLE LAS_DIVINAS.BI_Reparaciones (
    Tiempo_Id INT NOT NULL,
    Local_Id INT NOT NULL,
    Rango_Etario_Id INT NOT NULL,
    Cantidad_Reparaciones INT NOT NULL,
    Cantidad_Entregadas INT NOT NULL,
    Dias_Desvio_Total INT NOT NULL,
    PRIMARY KEY (Tiempo_Id, Local_Id, Rango_Etario_Id),
    FOREIGN KEY (Tiempo_Id) REFERENCES LAS_DIVINAS.BI_Dim_Tiempo(Tiempo_Id),
    FOREIGN KEY (Local_Id) REFERENCES LAS_DIVINAS.BI_Dim_Local(Local_Id),
    FOREIGN KEY (Rango_Etario_Id) REFERENCES LAS_DIVINAS.BI_Dim_Rango_Etario(Rango_Etario_Id)
)
GO

CREATE TABLE LAS_DIVINAS.BI_Ingresos_Reparacion (
    Tiempo_Id INT NOT NULL,
    Local_Id INT NOT NULL,
    Tipo_Ingreso_Id INT NOT NULL,
    Importe_Total NUMERIC(38,2) NOT NULL,
    PRIMARY KEY (Tiempo_Id, Local_Id, Tipo_Ingreso_Id),
    FOREIGN KEY (Tiempo_Id) REFERENCES LAS_DIVINAS.BI_Dim_Tiempo(Tiempo_Id),
    FOREIGN KEY (Local_Id) REFERENCES LAS_DIVINAS.BI_Dim_Local(Local_Id),
    FOREIGN KEY (Tipo_Ingreso_Id) REFERENCES LAS_DIVINAS.BI_Dim_Tipo_Ingreso_Reparacion(Tipo_Ingreso_Id)
)
GO

CREATE TABLE LAS_DIVINAS.BI_Repuestos_Utilizados (
    Tiempo_Id INT NOT NULL,
    Local_Id INT NOT NULL,
    Categoria_Repuesto_Id INT NOT NULL,
    Cantidad_Unidades INT NOT NULL,
    Importe_Total NUMERIC(38,2) NOT NULL,
    PRIMARY KEY (Tiempo_Id, Local_Id, Categoria_Repuesto_Id),
    FOREIGN KEY (Tiempo_Id) REFERENCES LAS_DIVINAS.BI_Dim_Tiempo(Tiempo_Id),
    FOREIGN KEY (Local_Id) REFERENCES LAS_DIVINAS.BI_Dim_Local(Local_Id),
    FOREIGN KEY (Categoria_Repuesto_Id) REFERENCES LAS_DIVINAS.BI_Dim_Categoria_Repuesto(Categoria_Repuesto_Id)
)
GO

-- 2.3) Compra

CREATE TABLE LAS_DIVINAS.BI_Compras (
    Tiempo_Id INT NOT NULL,
    Local_Id INT NOT NULL,
    Tipo_Producto_Id INT NOT NULL,
    Cantidad_Compras INT NOT NULL,
    Cantidad_Unidades INT NOT NULL,
    Importe_Total NUMERIC(38,2) NOT NULL,
    PRIMARY KEY (Tiempo_Id, Local_Id, Tipo_Producto_Id),
    FOREIGN KEY (Tiempo_Id) REFERENCES LAS_DIVINAS.BI_Dim_Tiempo(Tiempo_Id),
    FOREIGN KEY (Local_Id) REFERENCES LAS_DIVINAS.BI_Dim_Local(Local_Id),
    FOREIGN KEY (Tipo_Producto_Id) REFERENCES LAS_DIVINAS.BI_Dim_Tipo_Producto(Tipo_Producto_Id)
)
GO

-- 3) Creacion de funciones

-- Devuelve el rango etario del cliente segun su edad a la fecha de la operacion
CREATE FUNCTION LAS_DIVINAS.BI_obtener_rango_etario (@fecha_nac DATETIME2(6), @fecha DATETIME2(6))
RETURNS INT
AS
BEGIN

    DECLARE @edad INT = -1

    IF @fecha_nac IS NOT NULL AND @fecha IS NOT NULL
    BEGIN
        SET @edad = YEAR(@fecha) - YEAR(@fecha_nac)

        IF MONTH(@fecha) < MONTH(@fecha_nac)
           OR (MONTH(@fecha) = MONTH(@fecha_nac) AND DAY(@fecha) < DAY(@fecha_nac))
            SET @edad = @edad - 1
    END

    RETURN (SELECT Rango_Etario_Id FROM LAS_DIVINAS.BI_Dim_Rango_Etario
            WHERE @edad BETWEEN Rango_Etario_Edad_Minima AND Rango_Etario_Edad_Maxima)

END
GO

-- Devuelve la fecha como cantidad de dias desde el 01/01/1900 (la hora queda como parte decimal)
CREATE FUNCTION LAS_DIVINAS.BI_fecha_en_dias (@fecha DATETIME2(6))
RETURNS DECIMAL(18,8)
AS
BEGIN

    RETURN CAST(CAST(@fecha AS DATETIME) AS DECIMAL(18,8))

END
GO

-- 4) Creacion de stored procedures

-- Carga los meses en los que hubo ventas, compras, alquileres o reparaciones
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_dim_tiempo AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Dim_Tiempo (Tiempo_Anio, Tiempo_Trimestre, Tiempo_Mes)
    SELECT f.Anio, (f.Mes - 1) / 3 + 1, f.Mes
    FROM (
        SELECT YEAR(Venta_Fecha_Hora) AS Anio, MONTH(Venta_Fecha_Hora) AS Mes
        FROM LAS_DIVINAS.Venta WHERE Venta_Fecha_Hora IS NOT NULL
        UNION
        SELECT YEAR(Compra_Fecha), MONTH(Compra_Fecha)
        FROM LAS_DIVINAS.Compra WHERE Compra_Fecha IS NOT NULL
        UNION
        SELECT YEAR(Alquiler_Fecha_Inicio), MONTH(Alquiler_Fecha_Inicio)
        FROM LAS_DIVINAS.Alquiler WHERE Alquiler_Fecha_Inicio IS NOT NULL
        UNION
        SELECT YEAR(Reparacion_Fecha_Ingreso), MONTH(Reparacion_Fecha_Ingreso)
        FROM LAS_DIVINAS.Reparacion WHERE Reparacion_Fecha_Ingreso IS NOT NULL
    ) f

END
GO

-- Carga los rangos etarios de los clientes
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_dim_rango_etario AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Dim_Rango_Etario
        (Rango_Etario_Id, Rango_Etario_Descripcion, Rango_Etario_Edad_Minima, Rango_Etario_Edad_Maxima)
    VALUES
        (1, 'Hasta 25', 0,  25),
        (2, 'Entre 26 y 35', 26, 35),
        (3, 'Entre 36 y 50', 36, 50),
        (4, 'Mayores de 50', 51, 200),
        (5, 'Sin datos', -1, -1)

END
GO

-- Carga los tipos de producto
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_dim_tipo_producto AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Dim_Tipo_Producto (Tipo_Producto_Id, Tipo_Producto_Descripcion)
    SELECT Tipo_Producto_Nro, Tipo_Producto_Descripcion
    FROM LAS_DIVINAS.Tipo_Producto

END
GO

-- Carga los locales
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_dim_local AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Dim_Local (Local_Id, Local_Nombre)
    SELECT Local_Nro, Local_Nombre
    FROM LAS_DIVINAS.Local

END
GO

-- Carga las categorias de bicicleta
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_dim_categoria_bicicleta AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Dim_Categoria_Bicicleta (Categoria_Bicicleta_Id, Categoria_Bicicleta_Descripcion)
    SELECT Categoria_Bicicleta_Id, Categoria_Bicicleta_Descripcion
    FROM LAS_DIVINAS.Categoria_Bicicleta

END
GO

-- Carga las categorias de repuesto
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_dim_categoria_repuesto AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Dim_Categoria_Repuesto (Categoria_Repuesto_Id, Categoria_Repuesto_Descripcion)
    SELECT Categoria_Repuesto_Id, Categoria_Repuesto_Descripcion
    FROM LAS_DIVINAS.Categoria_Repuesto

END
GO

-- Carga los tipos de ingreso de una reparacion
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_dim_tipo_ingreso_reparacion AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Dim_Tipo_Ingreso_Reparacion (Tipo_Ingreso_Id, Tipo_Ingreso_Descripcion)
    VALUES (1, 'Mano de Obra'), (2, 'Repuestos')

END
GO

-- Carga las ventas por mes, local, rango etario y tipo de producto
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_ventas AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Ventas
        (Tiempo_Id, Local_Id, Rango_Etario_Id, Tipo_Producto_Id, Cantidad_Ventas, Cantidad_Unidades, Importe_Total)
    SELECT
        t.Tiempo_Id,
        x.Local_Id,
        x.Rango_Etario_Id,
        x.Tipo_Producto_Id,
        COUNT(DISTINCT x.Venta_Nro),
        SUM(x.Cantidad),
        SUM(x.Subtotal)
    FROM (
        SELECT
            v.Venta_Nro,
            v.Venta_Nro_Local AS Local_Id,
            YEAR(v.Venta_Fecha_Hora) AS Anio,
            MONTH(v.Venta_Fecha_Hora) AS Mes,
            LAS_DIVINAS.BI_obtener_rango_etario(c.Cliente_Fecha_Nac, v.Venta_Fecha_Hora) AS Rango_Etario_Id,
            p.Producto_Nro_Tipo_Producto AS Tipo_Producto_Id,
            iv.Detalle_Venta_Cantidad AS Cantidad,
            iv.Detalle_Venta_Subtotal AS Subtotal
        FROM LAS_DIVINAS.Venta v
        JOIN LAS_DIVINAS.Item_Venta iv ON iv.Venta_Nro = v.Venta_Nro
        JOIN LAS_DIVINAS.Producto p ON p.Producto_Cod = iv.Producto_Codigo
        JOIN LAS_DIVINAS.Cliente c ON c.Cliente_Nro = v.Venta_Nro_Cliente
    ) x
    JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Anio = x.Anio AND t.Tiempo_Mes = x.Mes
    GROUP BY t.Tiempo_Id, x.Local_Id, x.Rango_Etario_Id, x.Tipo_Producto_Id

END
GO

-- Carga los alquileres por mes, local, rango etario y categoria de bicicleta
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_alquileres AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Alquileres
        (Tiempo_Id, Local_Id, Rango_Etario_Id, Categoria_Bicicleta_Id, Cantidad_Alquileres, Horas_Totales, Importe_Total)
    SELECT
        t.Tiempo_Id,
        x.Local_Id,
        x.Rango_Etario_Id,
        x.Categoria_Bicicleta_Id,
        COUNT(*),
        SUM(x.Horas),
        SUM(x.Importe)
    FROM (
        SELECT
            a.Alquiler_Nro_Local AS Local_Id,
            YEAR(a.Alquiler_Fecha_Inicio) AS Anio,
            MONTH(a.Alquiler_Fecha_Inicio) AS Mes,
            LAS_DIVINAS.BI_obtener_rango_etario(c.Cliente_Fecha_Nac, a.Alquiler_Fecha_Inicio) AS Rango_Etario_Id,
            mb.Modelo_Bicicleta_Categoria_Bicicleta AS Categoria_Bicicleta_Id,
            CAST(
                (LAS_DIVINAS.BI_fecha_en_dias(
                    CASE WHEN a.Alquiler_Fecha_Devolucion IS NULL THEN a.Alquiler_Fecha_Fin
                    ELSE a.Alquiler_Fecha_Devolucion END)
                  - LAS_DIVINAS.BI_fecha_en_dias(a.Alquiler_Fecha_Inicio)) * 24 AS NUMERIC(38,2)
            ) AS Horas,
            a.Alquiler_Importe_Total AS Importe
        FROM LAS_DIVINAS.Alquiler a
        JOIN LAS_DIVINAS.Cliente c ON c.Cliente_Nro = a.Alquiler_Nro_Cliente
        JOIN LAS_DIVINAS.Bicicleta_Alquiler b ON b.Bicicleta_Alquiler_Nro_Serie = a.Alquiler_Nro_Bicicleta_Alquiler
        JOIN LAS_DIVINAS.Modelo_Bicicleta mb ON mb.Modelo_Bicicleta_Nro = b.Bicicleta_Alquiler_Modelo_Bicicleta
    ) x
    JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Anio = x.Anio AND t.Tiempo_Mes = x.Mes
    GROUP BY t.Tiempo_Id, x.Local_Id, x.Rango_Etario_Id, x.Categoria_Bicicleta_Id

END
GO

-- Carga las reparaciones por mes, local y rango etario, con los dias de desvio de la entrega
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_reparaciones AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Reparaciones
        (Tiempo_Id, Local_Id, Rango_Etario_Id, Cantidad_Reparaciones, Cantidad_Entregadas, Dias_Desvio_Total)
    SELECT
        t.Tiempo_Id,
        x.Local_Id,
        x.Rango_Etario_Id,
        COUNT(*),
        SUM(CASE WHEN x.Dias_Desvio IS NULL THEN 0 ELSE 1 END),
        SUM(CASE WHEN x.Dias_Desvio IS NULL THEN 0 ELSE x.Dias_Desvio END)
    FROM (
        SELECT
            r.Reparacion_Nro_Local AS Local_Id,
            YEAR(r.Reparacion_Fecha_Ingreso) AS Anio,
            MONTH(r.Reparacion_Fecha_Ingreso) AS Mes,
            LAS_DIVINAS.BI_obtener_rango_etario(c.Cliente_Fecha_Nac, r.Reparacion_Fecha_Ingreso) AS Rango_Etario_Id,
            CAST(
                LAS_DIVINAS.BI_fecha_en_dias(CAST(r.Reparacion_Fecha_Entrega_Real AS DATE))
                 - LAS_DIVINAS.BI_fecha_en_dias(CAST(r.Reparacion_Fecha_Entrega_Estimada AS DATE)) AS INT
            ) AS Dias_Desvio
        FROM LAS_DIVINAS.Reparacion r
        JOIN LAS_DIVINAS.Cliente c ON c.Cliente_Nro = r.Reparacion_Nro_Cliente
    ) x
    JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Anio = x.Anio AND t.Tiempo_Mes = x.Mes
    GROUP BY t.Tiempo_Id, x.Local_Id, x.Rango_Etario_Id

END
GO

-- Carga lo facturado en reparaciones por mes, local y tipo de ingreso (mano de obra o repuestos)
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_ingresos_reparacion AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Ingresos_Reparacion (Tiempo_Id, Local_Id, Tipo_Ingreso_Id, Importe_Total)
    SELECT
        t.Tiempo_Id,
        x.Local_Id,
        x.Tipo_Ingreso_Id,
        SUM(x.Importe)
    FROM (
        SELECT r.Reparacion_Nro_Local AS Local_Id, r.Reparacion_Fecha_Ingreso AS Fecha,
               1 AS Tipo_Ingreso_Id, r.Reparacion_Precio_Mano_Obra AS Importe
        FROM LAS_DIVINAS.Reparacion r
        UNION ALL
        SELECT r.Reparacion_Nro_Local, r.Reparacion_Fecha_Ingreso,
               2, r.Reparacion_Precio_Repuestos
        FROM LAS_DIVINAS.Reparacion r
    ) x
    JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Anio = YEAR(x.Fecha) AND t.Tiempo_Mes = MONTH(x.Fecha)
    GROUP BY t.Tiempo_Id, x.Local_Id, x.Tipo_Ingreso_Id

END
GO

-- Carga los repuestos utilizados por mes, local y categoria de repuesto
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_repuestos_utilizados AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Repuestos_Utilizados
        (Tiempo_Id, Local_Id, Categoria_Repuesto_Id, Cantidad_Unidades, Importe_Total)
    SELECT
        t.Tiempo_Id,
        r.Reparacion_Nro_Local,
        rp.Repuesto_Categoria_Repuesto_Id,
        SUM(dr.Detalle_Reparacion_Cantidad),
        SUM(dr.Detalle_Reparacion_Subtotal)
    FROM LAS_DIVINAS.Detalle_Reparacion dr
    JOIN LAS_DIVINAS.Reparacion r ON r.Reparacion_Nro = dr.Detalle_Reparacion_Nro_Reparacion
    JOIN LAS_DIVINAS.Repuesto rp ON rp.Repuesto_Cod = dr.Detalle_Reparacion_Cod_Repuesto
    JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Anio = YEAR(r.Reparacion_Fecha_Ingreso) AND t.Tiempo_Mes = MONTH(r.Reparacion_Fecha_Ingreso)
    GROUP BY t.Tiempo_Id, r.Reparacion_Nro_Local, rp.Repuesto_Categoria_Repuesto_Id

END
GO

-- Carga las compras por mes, local y tipo de producto
CREATE PROCEDURE LAS_DIVINAS.BI_cargar_compras AS
BEGIN

    INSERT INTO LAS_DIVINAS.BI_Compras
        (Tiempo_Id, Local_Id, Tipo_Producto_Id, Cantidad_Compras, Cantidad_Unidades, Importe_Total)
    SELECT
        t.Tiempo_Id,
        c.Compra_Nro_Local,
        p.Producto_Nro_Tipo_Producto,
        COUNT(DISTINCT c.Compra_Nro),
        SUM(dc.Detalle_Compra_Cantidad),
        SUM(dc.Detalle_Compra_Subtotal)
    FROM LAS_DIVINAS.Compra c
    JOIN LAS_DIVINAS.Detalle_Compra dc ON dc.Detalle_Compra_Nro_Compra = c.Compra_Nro
    JOIN LAS_DIVINAS.Producto p ON p.Producto_Cod = dc.Detalle_Compra_Cod_Producto
    JOIN LAS_DIVINAS.BI_Dim_Tiempo t
    ON t.Tiempo_Anio = YEAR(c.Compra_Fecha) AND t.Tiempo_Mes = MONTH(c.Compra_Fecha)
    GROUP BY t.Tiempo_Id, c.Compra_Nro_Local, p.Producto_Nro_Tipo_Producto

END
GO

-- 5) Carga del modelo de BI

BEGIN TRANSACTION

    EXECUTE LAS_DIVINAS.BI_cargar_dim_tiempo
    EXECUTE LAS_DIVINAS.BI_cargar_dim_rango_etario
    EXECUTE LAS_DIVINAS.BI_cargar_dim_tipo_producto
    EXECUTE LAS_DIVINAS.BI_cargar_dim_local
    EXECUTE LAS_DIVINAS.BI_cargar_dim_categoria_bicicleta
    EXECUTE LAS_DIVINAS.BI_cargar_dim_categoria_repuesto
    EXECUTE LAS_DIVINAS.BI_cargar_dim_tipo_ingreso_reparacion
    EXECUTE LAS_DIVINAS.BI_cargar_ventas
    EXECUTE LAS_DIVINAS.BI_cargar_alquileres
    EXECUTE LAS_DIVINAS.BI_cargar_reparaciones
    EXECUTE LAS_DIVINAS.BI_cargar_ingresos_reparacion
    EXECUTE LAS_DIVINAS.BI_cargar_repuestos_utilizados
    EXECUTE LAS_DIVINAS.BI_cargar_compras

COMMIT TRANSACTION
GO

-- 6) Creacion de vistas

-- 1. Facturacion total mensual en ventas de cada local
CREATE VIEW LAS_DIVINAS.BI_View_Facturacion_Mensual_Ventas AS
SELECT
    l.Local_Nombre,
    t.Tiempo_Anio AS Anio,
    t.Tiempo_Mes AS Mes,
    SUM(hv.Importe_Total) AS Facturacion_Total
FROM LAS_DIVINAS.BI_Ventas hv
JOIN LAS_DIVINAS.BI_Dim_Local l ON l.Local_Id = hv.Local_Id
JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Id = hv.Tiempo_Id
GROUP BY l.Local_Nombre, t.Tiempo_Anio, t.Tiempo_Mes
GO

-- 2. Ticket promedio de venta mensual por tipo de producto y rango etario del cliente
CREATE VIEW LAS_DIVINAS.BI_View_Ticket_Promedio_Ventas AS
SELECT
    t.Tiempo_Anio AS Anio,
    t.Tiempo_Mes AS Mes,
    tp.Tipo_Producto_Descripcion AS Tipo_Producto,
    r.Rango_Etario_Descripcion AS Rango_Etario,
    CAST(SUM(hv.Importe_Total) / SUM(hv.Cantidad_Ventas) AS NUMERIC(38,2)) AS Ticket_Promedio
FROM LAS_DIVINAS.BI_Ventas hv
JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Id = hv.Tiempo_Id
JOIN LAS_DIVINAS.BI_Dim_Tipo_Producto tp ON tp.Tipo_Producto_Id = hv.Tipo_Producto_Id
JOIN LAS_DIVINAS.BI_Dim_Rango_Etario r ON r.Rango_Etario_Id = hv.Rango_Etario_Id
GROUP BY t.Tiempo_Anio, t.Tiempo_Mes, tp.Tipo_Producto_Descripcion, r.Rango_Etario_Descripcion
GO

-- 3. Porcentaje de ventas trimestrales segun tipo de producto por local
CREATE VIEW LAS_DIVINAS.BI_View_Porcentaje_Ventas_Tipo_Producto AS
SELECT
    l.Local_Nombre,
    t.Tiempo_Anio AS Anio,
    t.Tiempo_Trimestre AS Trimestre,
    tp.Tipo_Producto_Descripcion AS Tipo_Producto,
    SUM(hv.Importe_Total) AS Importe_Ventas,
    CAST(SUM(hv.Importe_Total) * 100.0 / total.Total AS NUMERIC(5,2)) AS Porcentaje
FROM LAS_DIVINAS.BI_Ventas hv
JOIN LAS_DIVINAS.BI_Dim_Local l ON l.Local_Id = hv.Local_Id
JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Id = hv.Tiempo_Id
JOIN LAS_DIVINAS.BI_Dim_Tipo_Producto tp ON tp.Tipo_Producto_Id = hv.Tipo_Producto_Id
JOIN (
    SELECT hv2.Local_Id, t2.Tiempo_Anio, t2.Tiempo_Trimestre, SUM(hv2.Importe_Total) AS Total
    FROM LAS_DIVINAS.BI_Ventas hv2
    JOIN LAS_DIVINAS.BI_Dim_Tiempo t2 ON t2.Tiempo_Id = hv2.Tiempo_Id
    GROUP BY hv2.Local_Id, t2.Tiempo_Anio, t2.Tiempo_Trimestre
) total ON total.Local_Id = hv.Local_Id AND total.Tiempo_Anio = t.Tiempo_Anio AND total.Tiempo_Trimestre = t.Tiempo_Trimestre
GROUP BY l.Local_Nombre, t.Tiempo_Anio, t.Tiempo_Trimestre, tp.Tipo_Producto_Descripcion, total.Total
GO

-- 4. Promedio de horas de alquiler de bicicletas por local y mes
CREATE VIEW LAS_DIVINAS.BI_View_Promedio_Horas_Alquiler AS
SELECT
    l.Local_Nombre,
    t.Tiempo_Anio AS Anio,
    t.Tiempo_Mes AS Mes,
    CAST(SUM(ha.Horas_Totales) / SUM(ha.Cantidad_Alquileres) AS NUMERIC(38,2)) AS Promedio_Horas
FROM LAS_DIVINAS.BI_Alquileres ha
JOIN LAS_DIVINAS.BI_Dim_Local l ON l.Local_Id = ha.Local_Id
JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Id = ha.Tiempo_Id
GROUP BY l.Local_Nombre, t.Tiempo_Anio, t.Tiempo_Mes
GO

-- 5. Top 5 categorias de bicicleta mas alquiladas por año
CREATE VIEW LAS_DIVINAS.BI_View_Top5_Categorias_Alquiladas AS
WITH Alquileres_Por_Categoria AS (
    SELECT
        t.Tiempo_Anio AS Anio,
        cb.Categoria_Bicicleta_Descripcion AS Categoria_Bicicleta,
        SUM(ha.Cantidad_Alquileres) AS Cantidad_Alquileres
    FROM LAS_DIVINAS.BI_Alquileres ha
    JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Id = ha.Tiempo_Id
    JOIN LAS_DIVINAS.BI_Dim_Categoria_Bicicleta cb ON cb.Categoria_Bicicleta_Id = ha.Categoria_Bicicleta_Id
    GROUP BY t.Tiempo_Anio, cb.Categoria_Bicicleta_Descripcion
)
SELECT Anio, Categoria_Bicicleta, Cantidad_Alquileres, Puesto
FROM (
    SELECT
        a.Anio,
        a.Categoria_Bicicleta,
        a.Cantidad_Alquileres,
        (SELECT COUNT(*) FROM Alquileres_Por_Categoria b
         WHERE b.Anio = a.Anio AND b.Cantidad_Alquileres > a.Cantidad_Alquileres) + 1 AS Puesto
    FROM Alquileres_Por_Categoria a
) ranking
WHERE Puesto <= 5
GO

-- 6. Desvio promedio en dias entre la entrega estimada y la real de las reparaciones, por local y trimestre
CREATE VIEW LAS_DIVINAS.BI_View_Desvio_Promedio_Reparaciones AS
SELECT
    l.Local_Nombre,
    t.Tiempo_Anio AS Anio,
    t.Tiempo_Trimestre AS Trimestre,
    CASE WHEN SUM(hr.Cantidad_Entregadas) = 0 THEN NULL
         ELSE CAST(SUM(hr.Dias_Desvio_Total) * 1.0 / SUM(hr.Cantidad_Entregadas) AS NUMERIC(10,2))
    END AS Desvio_Promedio_Dias
FROM LAS_DIVINAS.BI_Reparaciones hr
JOIN LAS_DIVINAS.BI_Dim_Local l ON l.Local_Id = hr.Local_Id
JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Id = hr.Tiempo_Id
GROUP BY l.Local_Nombre, t.Tiempo_Anio, t.Tiempo_Trimestre
GO

-- 7. Ranking de categorias de repuestos mas utilizados por mes
CREATE VIEW LAS_DIVINAS.BI_View_Ranking_Categorias_Repuestos AS
WITH Repuestos_Por_Categoria AS (
    SELECT
        t.Tiempo_Anio AS Anio,
        t.Tiempo_Mes AS Mes,
        cr.Categoria_Repuesto_Descripcion AS Categoria_Repuesto,
        SUM(hr.Cantidad_Unidades) AS Unidades_Utilizadas
    FROM LAS_DIVINAS.BI_Repuestos_Utilizados hr
    JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Id = hr.Tiempo_Id
    JOIN LAS_DIVINAS.BI_Dim_Categoria_Repuesto cr ON cr.Categoria_Repuesto_Id = hr.Categoria_Repuesto_Id
    GROUP BY t.Tiempo_Anio, t.Tiempo_Mes, cr.Categoria_Repuesto_Descripcion
)
SELECT
    a.Anio,
    a.Mes,
    a.Categoria_Repuesto,
    a.Unidades_Utilizadas,
    (SELECT COUNT(*) FROM Repuestos_Por_Categoria b
     WHERE b.Anio = a.Anio AND b.Mes = a.Mes AND b.Unidades_Utilizadas > a.Unidades_Utilizadas) + 1 AS Puesto
FROM Repuestos_Por_Categoria a
GO

-- 8. Porcentaje de facturacion de reparaciones segun tipo de ingreso por trimestre
CREATE VIEW LAS_DIVINAS.BI_View_Porcentaje_Ingreso_Reparaciones AS
SELECT
    t.Tiempo_Anio AS Anio,
    t.Tiempo_Trimestre AS Trimestre,
    ti.Tipo_Ingreso_Descripcion AS Tipo_Ingreso,
    SUM(hi.Importe_Total) AS Importe,
    CAST(SUM(hi.Importe_Total) * 100.0 / total.Total AS NUMERIC(5,2)) AS Porcentaje
FROM LAS_DIVINAS.BI_Ingresos_Reparacion hi
JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Id = hi.Tiempo_Id
JOIN LAS_DIVINAS.BI_Dim_Tipo_Ingreso_Reparacion ti ON ti.Tipo_Ingreso_Id = hi.Tipo_Ingreso_Id
JOIN (
    SELECT t2.Tiempo_Anio, t2.Tiempo_Trimestre, SUM(hi2.Importe_Total) AS Total
    FROM LAS_DIVINAS.BI_Ingresos_Reparacion hi2
    JOIN LAS_DIVINAS.BI_Dim_Tiempo t2 ON t2.Tiempo_Id = hi2.Tiempo_Id
    GROUP BY t2.Tiempo_Anio, t2.Tiempo_Trimestre
) total ON total.Tiempo_Anio = t.Tiempo_Anio AND total.Tiempo_Trimestre = t.Tiempo_Trimestre
GROUP BY t.Tiempo_Anio, t.Tiempo_Trimestre, ti.Tipo_Ingreso_Descripcion, total.Total
GO

-- 9. Promedio de unidades compradas segun tipo de producto por trimestre
CREATE VIEW LAS_DIVINAS.BI_View_Promedio_Unidades_Compradas AS
SELECT
    t.Tiempo_Anio AS Anio,
    t.Tiempo_Trimestre AS Trimestre,
    tp.Tipo_Producto_Descripcion AS Tipo_Producto,
    CAST(SUM(hc.Cantidad_Unidades) * 1.0 / SUM(hc.Cantidad_Compras) AS NUMERIC(10,2)) AS Promedio_Unidades
FROM LAS_DIVINAS.BI_Compras hc
JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Id = hc.Tiempo_Id
JOIN LAS_DIVINAS.BI_Dim_Tipo_Producto tp ON tp.Tipo_Producto_Id = hc.Tipo_Producto_Id
GROUP BY t.Tiempo_Anio, t.Tiempo_Trimestre, tp.Tipo_Producto_Descripcion
GO

-- 10. Importe total de compras mensuales por local
CREATE VIEW LAS_DIVINAS.BI_View_Compras_Mensuales_Local AS
SELECT
    l.Local_Nombre,
    t.Tiempo_Anio AS Anio,
    t.Tiempo_Mes AS Mes,
    SUM(hc.Importe_Total) AS Importe_Total_Compras
FROM LAS_DIVINAS.BI_Compras hc
JOIN LAS_DIVINAS.BI_Dim_Local l ON l.Local_Id = hc.Local_Id
JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Id = hc.Tiempo_Id
GROUP BY l.Local_Nombre, t.Tiempo_Anio, t.Tiempo_Mes
GO

-- 11. Facturacion mensual del negocio (ventas + alquileres + reparaciones) por local
CREATE VIEW LAS_DIVINAS.BI_View_Facturacion_Mensual_Negocio AS
SELECT
    l.Local_Nombre,
    t.Tiempo_Anio AS Anio,
    t.Tiempo_Mes AS Mes,
    SUM(x.Ventas) AS Facturacion_Ventas,
    SUM(x.Alquileres) AS Facturacion_Alquileres,
    SUM(x.Reparaciones) AS Facturacion_Reparaciones,
    SUM(x.Ventas + x.Alquileres + x.Reparaciones) AS Facturacion_Total
FROM (
    SELECT Tiempo_Id, Local_Id, Importe_Total AS Ventas,
           CAST(0 AS NUMERIC(38,2)) AS Alquileres, CAST(0 AS NUMERIC(38,2)) AS Reparaciones
    FROM LAS_DIVINAS.BI_Ventas
    UNION ALL
    SELECT Tiempo_Id, Local_Id, 0, Importe_Total, 0
    FROM LAS_DIVINAS.BI_Alquileres
    UNION ALL
    SELECT Tiempo_Id, Local_Id, 0, 0, Importe_Total
    FROM LAS_DIVINAS.BI_Ingresos_Reparacion
) x
JOIN LAS_DIVINAS.BI_Dim_Local l ON l.Local_Id = x.Local_Id
JOIN LAS_DIVINAS.BI_Dim_Tiempo t ON t.Tiempo_Id = x.Tiempo_Id
GROUP BY l.Local_Nombre, t.Tiempo_Anio, t.Tiempo_Mes
GO
