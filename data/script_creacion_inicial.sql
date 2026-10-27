-- Limpieza y Creacion del esquema
USE GD2C_2026
GO

-- Dropeo de procedures

DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_provincia
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_localidad
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_local
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_puesto
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_empleado
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_cliente
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_proveedor
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_forma_pago
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_marca
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_categoria_bicicleta
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_modelo_bicicleta
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_tipo_producto
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_producto
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_bicicleta_venta
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_categoria_accesorio
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_accesorio
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_venta
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_item_venta
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_compra
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_detalle_compra
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_estado_alquiler_bicicleta
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_bicicleta_alquiler
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_estado_alquiler
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_alquiler
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_estado_reparacion
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_reparacion
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_categoria_repuesto
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_repuesto
DROP PROCEDURE IF EXISTS LAS_DIVINAS.migrar_detalle_reparacion
GO

-- Dropear de tablas

DROP TABLE IF EXISTS LAS_DIVINAS.Detalle_Reparacion
DROP TABLE IF EXISTS LAS_DIVINAS.Repuesto
DROP TABLE IF EXISTS LAS_DIVINAS.Categoria_Repuesto
DROP TABLE IF EXISTS LAS_DIVINAS.Reparacion
DROP TABLE IF EXISTS LAS_DIVINAS.Estado_Reparacion

DROP TABLE IF EXISTS LAS_DIVINAS.Alquiler
DROP TABLE IF EXISTS LAS_DIVINAS.Estado_Alquiler
DROP TABLE IF EXISTS LAS_DIVINAS.Bicicleta_Alquiler
DROP TABLE IF EXISTS LAS_DIVINAS.Estado_Alquiler_Bicicleta

DROP TABLE IF EXISTS LAS_DIVINAS.Detalle_Compra
DROP TABLE IF EXISTS LAS_DIVINAS.Compra
DROP TABLE IF EXISTS LAS_DIVINAS.Item_Venta
DROP TABLE IF EXISTS LAS_DIVINAS.Venta

DROP TABLE IF EXISTS LAS_DIVINAS.Accesorio
DROP TABLE IF EXISTS LAS_DIVINAS.Categoria_Accesorio
DROP TABLE IF EXISTS LAS_DIVINAS.Bicicleta_Venta
DROP TABLE IF EXISTS LAS_DIVINAS.Producto
DROP TABLE IF EXISTS LAS_DIVINAS.Tipo_Producto
DROP TABLE IF EXISTS LAS_DIVINAS.Modelo_Bicicleta
DROP TABLE IF EXISTS LAS_DIVINAS.Categoria_Bicicleta
DROP TABLE IF EXISTS LAS_DIVINAS.Marca

DROP TABLE IF EXISTS LAS_DIVINAS.Forma_Pago
DROP TABLE IF EXISTS LAS_DIVINAS.Proveedor
DROP TABLE IF EXISTS LAS_DIVINAS.Cliente
DROP TABLE IF EXISTS LAS_DIVINAS.Empleado
DROP TABLE IF EXISTS LAS_DIVINAS.Puesto
DROP TABLE IF EXISTS LAS_DIVINAS.Local

DROP TABLE IF EXISTS LAS_DIVINAS.Localidad
DROP TABLE IF EXISTS LAS_DIVINAS.Provincia
GO

-- Crea el esquema del grupo si todavía no existe
IF NOT EXISTS (SELECT * FROM sys.schemas WHERE name = 'LAS_DIVINAS') EXEC('CREATE SCHEMA LAS_DIVINAS')
GO

-- 1.1) Provincia y Localidad

CREATE TABLE LAS_DIVINAS.Provincia (
	Provincia_Nombre VARCHAR(255) PRIMARY KEY
)
GO

CREATE TABLE LAS_DIVINAS.Localidad (
	Localidad_Id INT IDENTITY(1,1) PRIMARY KEY,
	Localidad_Nombre VARCHAR(255) NOT NULL,
	Localidad_Provincia VARCHAR(255) NOT NULL,
	FOREIGN KEY (Localidad_Provincia) REFERENCES LAS_DIVINAS.Provincia(Provincia_Nombre)
)
GO

-- 1.2) Local, Puesto, Empleado, Cliente, Provedor, Forma de Pago

CREATE TABLE LAS_DIVINAS.Local (
    Local_Nro INT IDENTITY(1,1) PRIMARY KEY,
    Local_Nombre VARCHAR(255) NOT NULL UNIQUE,
    Local_Direccion VARCHAR(255),
    Local_Email VARCHAR(255),
    Local_Telefono VARCHAR(255),
    Local_Localidad INT,
    FOREIGN KEY (Local_Localidad) REFERENCES LAS_DIVINAS.Localidad(Localidad_Id)
)
GO

CREATE TABLE LAS_DIVINAS.Puesto (
    Puesto_Id INT IDENTITY(1,1) PRIMARY KEY,
    Puesto_Nombre VARCHAR(255) NOT NULL UNIQUE
)
GO

CREATE TABLE LAS_DIVINAS.Empleado (
    Empleado_Nro INT IDENTITY(1,1) PRIMARY KEY,
    Empleado_Nro_Local INT,
    Empleado_Dni VARCHAR(255) NOT NULL,
    Empleado_Nombre VARCHAR(255) NOT NULL,
    Empleado_Apellido VARCHAR(255) NOT NULL,
    Empleado_Domicilio VARCHAR(255),
    Empleado_Email VARCHAR(255),
    Empleado_Telefono VARCHAR(255),
    Empleado_Fecha_Ingreso DATETIME2(6),
    Empleado_Fecha_Nac DATETIME2(6),
    Empleado_Localidad_Id INT,
    Empleado_Puesto INT,
    FOREIGN KEY (Empleado_Nro_Local) REFERENCES LAS_DIVINAS.Local(Local_Nro),
    FOREIGN KEY (Empleado_Localidad_Id) REFERENCES LAS_DIVINAS.Localidad(Localidad_Id),
    FOREIGN KEY (Empleado_Puesto) REFERENCES LAS_DIVINAS.Puesto(Puesto_Id)
)
GO

CREATE TABLE LAS_DIVINAS.Cliente (
    Cliente_Nro INT IDENTITY(1,1) PRIMARY KEY,
    Cliente_Nombre VARCHAR(255) NOT NULL,
    Cliente_Apellido VARCHAR(255) NOT NULL,
    Cliente_Dni VARCHAR(255) NOT NULL,
    Cliente_Fecha_Nac DATETIME2(6),
    Cliente_Telefono VARCHAR(255),
    Cliente_Email VARCHAR(255),
    Cliente_Direccion VARCHAR(255),
    Cliente_Localidad INT,
    FOREIGN KEY (Cliente_Localidad) REFERENCES LAS_DIVINAS.Localidad(Localidad_Id)
)
GO

CREATE TABLE LAS_DIVINAS.Proveedor (
    Proveedor_Cuit VARCHAR(255) PRIMARY KEY,
    Proveedor_Razon_Social VARCHAR(255),
    Proveedor_Direccion VARCHAR(255),
    Proveedor_Email VARCHAR(255),
    Proveedor_Telefono VARCHAR(255),
    Proveedor_Localidad INT,
    FOREIGN KEY (Proveedor_Localidad) REFERENCES LAS_DIVINAS.Localidad(Localidad_Id)
)
GO

CREATE TABLE LAS_DIVINAS.Forma_Pago (
    Forma_Pago_Id INT IDENTITY(1,1) PRIMARY KEY,
    Forma_Pago_Descripcion VARCHAR(255) NOT NULL UNIQUE
)
GO

-- 1.3) Marca, Categoria_Bicileta, Modelo_Bicicleta, Tipo_Producto, Producto, Bicicleta_Venta, Categoria_Accesorio, Accesorio

CREATE TABLE LAS_DIVINAS.Marca (
    Marca_Nombre VARCHAR(255) PRIMARY KEY
)
GO

CREATE TABLE LAS_DIVINAS.Categoria_Bicicleta (
    Categoria_Bicicleta_Id INT IDENTITY(1,1) PRIMARY KEY,
    Categoria_Bicicleta_Descripcion VARCHAR(255) NOT NULL UNIQUE
)
GO

CREATE TABLE LAS_DIVINAS.Modelo_Bicicleta (
    Modelo_Bicicleta_Nro INT IDENTITY(1,1) PRIMARY KEY,
    Modelo_Bicicleta_Modelo VARCHAR(255) NOT NULL,
    Modelo_Bicicleta_Color VARCHAR(255),
    Modelo_Bicicleta_Cuadro VARCHAR(255),
    Modelo_Bicicleta_Rodado VARCHAR(255),
    Modelo_Bicicleta_Categoria_Bicicleta INT,
    Modelo_Bicicleta_Marca VARCHAR(255),
    FOREIGN KEY (Modelo_Bicicleta_Categoria_Bicicleta) REFERENCES LAS_DIVINAS.Categoria_Bicicleta(Categoria_Bicicleta_Id),
    FOREIGN KEY (Modelo_Bicicleta_Marca) REFERENCES LAS_DIVINAS.Marca(Marca_Nombre)
)
GO

CREATE TABLE LAS_DIVINAS.Tipo_Producto (
    Tipo_Producto_Nro INT IDENTITY(1,1) PRIMARY KEY,
    Tipo_Producto_Descripcion VARCHAR(255) NOT NULL UNIQUE
)
GO

CREATE TABLE LAS_DIVINAS.Producto (
    Producto_Cod VARCHAR(255) PRIMARY KEY,
    Producto_Nombre VARCHAR(255),
    Producto_Descripcion VARCHAR(255),
    Producto_Precio NUMERIC(38,2) CHECK (Producto_Precio >= 0),
    Producto_Nro_Tipo_Producto INT,
    FOREIGN KEY (Producto_Nro_Tipo_Producto) REFERENCES LAS_DIVINAS.Tipo_Producto(Tipo_Producto_Nro)
)
GO

CREATE TABLE LAS_DIVINAS.Bicicleta_Venta (
    Bicicleta_Venta_Nro_Bicicleta VARCHAR(255) PRIMARY KEY,
    Bicicleta_Venta_Meses_Garantia INT,
    Bicicleta_Venta_Modelo INT,
    FOREIGN KEY (Bicicleta_Venta_Nro_Bicicleta) REFERENCES LAS_DIVINAS.Producto(Producto_Cod),
    FOREIGN KEY (Bicicleta_Venta_Modelo) REFERENCES LAS_DIVINAS.Modelo_Bicicleta(Modelo_Bicicleta_Nro)
)
GO

CREATE TABLE LAS_DIVINAS.Categoria_Accesorio (
    Categoria_Accesorio_Id INT IDENTITY(1,1) PRIMARY KEY,
    Categoria_Accesorio_Descripcion VARCHAR(255) NOT NULL UNIQUE
)
GO

CREATE TABLE LAS_DIVINAS.Accesorio (
    Accesorio_Nro VARCHAR(255) PRIMARY KEY,
    Accesorio_Color VARCHAR(255),
    Accesorio_Talle VARCHAR(255),
    Accesorio_Id_Categoria_Accesorio INT,
    Accesorio_Marca_Accesorio VARCHAR(255),
    FOREIGN KEY (Accesorio_Nro) REFERENCES LAS_DIVINAS.Producto(Producto_Cod),
    FOREIGN KEY (Accesorio_Id_Categoria_Accesorio) REFERENCES LAS_DIVINAS.Categoria_Accesorio(Categoria_Accesorio_Id),
    FOREIGN KEY (Accesorio_Marca_Accesorio) REFERENCES LAS_DIVINAS.Marca(Marca_Nombre)
)
GO

-- 1.4) Venta, Item_Venta

CREATE TABLE LAS_DIVINAS.Venta (
    Venta_Nro INT PRIMARY KEY,
    Venta_Nro_Local INT,
    Venta_Nro_Cliente INT,
    Venta_Nro_Empleado INT,
    Venta_Fecha_Hora DATETIME2(6),
    Venta_Forma_Pago INT,
    Venta_Total NUMERIC(38,2) CHECK (Venta_Total >= 0),
    FOREIGN KEY (Venta_Nro_Local) REFERENCES LAS_DIVINAS.Local(Local_Nro),
    FOREIGN KEY (Venta_Nro_Cliente) REFERENCES LAS_DIVINAS.Cliente(Cliente_Nro),
    FOREIGN KEY (Venta_Nro_Empleado) REFERENCES LAS_DIVINAS.Empleado(Empleado_Nro),
    FOREIGN KEY (Venta_Forma_Pago) REFERENCES LAS_DIVINAS.Forma_Pago(Forma_Pago_Id)
)
GO

CREATE TABLE LAS_DIVINAS.Item_Venta (
    Venta_Nro INT,
    Producto_Codigo VARCHAR(255),
    Detalle_Venta_Cantidad INT CHECK (Detalle_Venta_Cantidad > 0),
    Detalle_Venta_Precio_Unitario NUMERIC(38,2),
    Detalle_Venta_Subtotal NUMERIC(38,2),
    PRIMARY KEY (Venta_Nro, Producto_Codigo),
    FOREIGN KEY (Venta_Nro) REFERENCES LAS_DIVINAS.Venta(Venta_Nro),
    FOREIGN KEY (Producto_Codigo) REFERENCES LAS_DIVINAS.Producto(Producto_Cod)
)
GO

-- 1.5) Compra, Detalle_Compra

CREATE TABLE LAS_DIVINAS.Compra (
    Compra_Nro INT PRIMARY KEY,
    Compra_Nro_Proveedor VARCHAR(255),
    Compra_Nro_Empleado INT,
    Compra_Nro_Local INT,
    Compra_Fecha DATETIME2(6),
    Compra_Total NUMERIC(38,2) CHECK (Compra_Total >= 0),
    FOREIGN KEY (Compra_Nro_Proveedor) REFERENCES LAS_DIVINAS.Proveedor(Proveedor_Cuit),
    FOREIGN KEY (Compra_Nro_Empleado) REFERENCES LAS_DIVINAS.Empleado(Empleado_Nro),
    FOREIGN KEY (Compra_Nro_Local) REFERENCES LAS_DIVINAS.Local(Local_Nro)
)
GO

CREATE TABLE LAS_DIVINAS.Detalle_Compra (
    Detalle_Compra_Nro_Compra INT,
    Detalle_Compra_Cod_Producto VARCHAR(255),
    Detalle_Compra_Cantidad INT CHECK (Detalle_Compra_Cantidad > 0),
    Detalle_Compra_Precio_Unitario NUMERIC(38,2),
    Detalle_Compra_Subtotal NUMERIC(38,2),
    PRIMARY KEY (Detalle_Compra_Nro_Compra, Detalle_Compra_Cod_Producto),
    FOREIGN KEY (Detalle_Compra_Nro_Compra) REFERENCES LAS_DIVINAS.Compra(Compra_Nro),
    FOREIGN KEY (Detalle_Compra_Cod_Producto) REFERENCES LAS_DIVINAS.Producto(Producto_Cod)
)
GO

-- 1.6) Estado_Alquiler_Bicicleta, Bicicleta_Alquiler, Estado_Alquiler, Alquiler

CREATE TABLE LAS_DIVINAS.Estado_Alquiler_Bicicleta (
    Estado_Alquiler_Bicicleta VARCHAR(255) PRIMARY KEY
)
GO

CREATE TABLE LAS_DIVINAS.Bicicleta_Alquiler (
    Bicicleta_Alquiler_Nro_Serie VARCHAR(255) PRIMARY KEY,
    Bicicleta_Alquiler_Precio_Por_Dia NUMERIC(38,2) CHECK (Bicicleta_Alquiler_Precio_Por_Dia >= 0),
    Bicicleta_Alquiler_Precio_Por_Hora NUMERIC(38,2) CHECK (Bicicleta_Alquiler_Precio_Por_Hora >= 0),
    Bicicleta_Alquiler_Estado_Alquiler_Bicicleta VARCHAR(255),
    Bicicleta_Alquiler_Modelo_Bicicleta INT,
    Bicicleta_Alquiler_Nro_Local INT,
    FOREIGN KEY (Bicicleta_Alquiler_Estado_Alquiler_Bicicleta) REFERENCES LAS_DIVINAS.Estado_Alquiler_Bicicleta(Estado_Alquiler_Bicicleta),
    FOREIGN KEY (Bicicleta_Alquiler_Modelo_Bicicleta) REFERENCES LAS_DIVINAS.Modelo_Bicicleta(Modelo_Bicicleta_Nro),
    FOREIGN KEY (Bicicleta_Alquiler_Nro_Local) REFERENCES LAS_DIVINAS.Local(Local_Nro)
)
GO

CREATE TABLE LAS_DIVINAS.Estado_Alquiler (
    Estado_Alquiler VARCHAR(255) PRIMARY KEY
)
GO

CREATE TABLE LAS_DIVINAS.Alquiler (
    Alquiler_Nro INT PRIMARY KEY,
    Alquiler_Nro_Cliente INT,
    Alquiler_Nro_Empleado INT,
    Alquiler_Nro_Bicicleta_Alquiler VARCHAR(255),
    Alquiler_Nro_Local INT,
    Alquiler_Fecha_Inicio DATETIME2(6),
    Alquiler_Fecha_Fin DATETIME2(6),
    Alquiler_Fecha_Devolucion DATETIME2(6),
    Alquiler_Estado_Alquiler VARCHAR(255),
    Alquiler_Forma_Pago_Id INT,
    Alquiler_Importe_Total NUMERIC(38,2),
    CHECK (Alquiler_Fecha_Fin >= Alquiler_Fecha_Inicio),
    CHECK (Alquiler_Fecha_Devolucion >= Alquiler_Fecha_Inicio),
    FOREIGN KEY (Alquiler_Nro_Cliente) REFERENCES LAS_DIVINAS.Cliente(Cliente_Nro),
    FOREIGN KEY (Alquiler_Nro_Empleado) REFERENCES LAS_DIVINAS.Empleado(Empleado_Nro),
    FOREIGN KEY (Alquiler_Nro_Bicicleta_Alquiler) REFERENCES LAS_DIVINAS.Bicicleta_Alquiler(Bicicleta_Alquiler_Nro_Serie),
    FOREIGN KEY (Alquiler_Nro_Local) REFERENCES LAS_DIVINAS.Local(Local_Nro),
    FOREIGN KEY (Alquiler_Estado_Alquiler) REFERENCES LAS_DIVINAS.Estado_Alquiler(Estado_Alquiler),
    FOREIGN KEY (Alquiler_Forma_Pago_Id) REFERENCES LAS_DIVINAS.Forma_Pago(Forma_Pago_Id)
)
GO

-- 1.7) Estado_Reparacion, Reparacion, Categoria_Repuesto, Repuesto, Detalle_Reparacion

CREATE TABLE LAS_DIVINAS.Estado_Reparacion (
    Estado_Reparacion VARCHAR(255) PRIMARY KEY
)
GO

CREATE TABLE LAS_DIVINAS.Reparacion (
    Reparacion_Nro INT PRIMARY KEY,
    Reparacion_Nro_Cliente INT,
    Reparacion_Nro_Empleado INT,
    Reparacion_Nro_Bicicleta INT,
    Reparacion_Nro_Serie_Bicicleta VARCHAR(255),
    Reparacion_Nro_Local INT,
    Reparacion_Fecha_Ingreso DATETIME2(6),
    Reparacion_Fecha_Entrega_Estimada DATETIME2(6),
    Reparacion_Fecha_Entrega_Real DATETIME2(6),
    Reparacion_Diagnostico VARCHAR(255),
    Reparacion_Estado_Reparacion VARCHAR(255),
    Reparacion_Precio_Mano_Obra NUMERIC(38,2),
    Reparacion_Precio_Repuestos NUMERIC(38,2),
    Reparacion_Precio_Total_Reparacion NUMERIC(38,2),
    CHECK (Reparacion_Fecha_Entrega_Estimada >= Reparacion_Fecha_Ingreso),
    CHECK (Reparacion_Fecha_Entrega_Real >= Reparacion_Fecha_Ingreso),
    FOREIGN KEY (Reparacion_Nro_Cliente) REFERENCES LAS_DIVINAS.Cliente(Cliente_Nro),
    FOREIGN KEY (Reparacion_Nro_Empleado) REFERENCES LAS_DIVINAS.Empleado(Empleado_Nro),
    FOREIGN KEY (Reparacion_Nro_Bicicleta) REFERENCES LAS_DIVINAS.Modelo_Bicicleta(Modelo_Bicicleta_Nro),
    FOREIGN KEY (Reparacion_Nro_Local) REFERENCES LAS_DIVINAS.Local(Local_Nro),
    FOREIGN KEY (Reparacion_Estado_Reparacion) REFERENCES LAS_DIVINAS.Estado_Reparacion(Estado_Reparacion)
)
GO

CREATE TABLE LAS_DIVINAS.Categoria_Repuesto (
    Categoria_Repuesto_Id INT IDENTITY(1,1) PRIMARY KEY,
    Categoria_Repuesto_Descripcion VARCHAR(255) NOT NULL UNIQUE
)
GO

CREATE TABLE LAS_DIVINAS.Repuesto (
    Repuesto_Cod VARCHAR(255) PRIMARY KEY,
    Repuesto_Descripcion VARCHAR(255),
    Repuesto_Precio NUMERIC(38,2),
    Repuesto_Categoria_Repuesto_Id INT,
    Repuesto_Compatibilidad VARCHAR(255),
    FOREIGN KEY (Repuesto_Categoria_Repuesto_Id) REFERENCES LAS_DIVINAS.Categoria_Repuesto(Categoria_Repuesto_Id)
)
GO

CREATE TABLE LAS_DIVINAS.Detalle_Reparacion (
    Detalle_Reparacion_Nro_Reparacion INT,
    Detalle_Reparacion_Cod_Repuesto VARCHAR(255),
    Detalle_Reparacion_Cantidad INT CHECK (Detalle_Reparacion_Cantidad > 0),
    Detalle_Reparacion_Precio_Unitario NUMERIC(38,2),
    Detalle_Reparacion_Subtotal NUMERIC(38,2),
    PRIMARY KEY (Detalle_Reparacion_Nro_Reparacion, Detalle_Reparacion_Cod_Repuesto),
    FOREIGN KEY (Detalle_Reparacion_Nro_Reparacion) REFERENCES LAS_DIVINAS.Reparacion(Reparacion_Nro),
    FOREIGN KEY (Detalle_Reparacion_Cod_Repuesto) REFERENCES LAS_DIVINAS.Repuesto(Repuesto_Cod)
)
GO

-- 2) Creación de Indices

-- Búsqueda de clientes en la migración
CREATE INDEX I_Cliente_Dni ON LAS_DIVINAS.Cliente (Cliente_Dni, Cliente_Nombre, Cliente_Apellido)

-- Búsqueda de empleados en la migración
CREATE INDEX I_Empleado_Dni ON LAS_DIVINAS.Empleado (Empleado_Dni, Empleado_Nombre, Empleado_Apellido, Empleado_Nro_Local)

-- Búsqueda de modelos de bicicleta en la migración
CREATE INDEX I_Modelo_Bicicleta ON LAS_DIVINAS.Modelo_Bicicleta (Modelo_Bicicleta_Modelo, Modelo_Bicicleta_Marca, Modelo_Bicicleta_Categoria_Bicicleta)

-- Ventas por local y fecha
CREATE INDEX I_Venta_Local_Fecha ON LAS_DIVINAS.Venta (Venta_Nro_Local, Venta_Fecha_Hora)

-- Compras por local y fecha
CREATE INDEX I_Compra_Local_Fecha ON LAS_DIVINAS.Compra (Compra_Nro_Local, Compra_Fecha)

-- Alquileres de cada bicicleta (lo usa el trigger)
CREATE INDEX I_Alquiler_Bicicleta ON LAS_DIVINAS.Alquiler (Alquiler_Nro_Bicicleta_Alquiler, Alquiler_Fecha_Inicio)

-- Alquileres por local y fecha
CREATE INDEX I_Alquiler_Local_Fecha ON LAS_DIVINAS.Alquiler (Alquiler_Nro_Local, Alquiler_Fecha_Inicio)

-- Reparaciones por local y fecha
CREATE INDEX I_Reparacion_Local_Fecha ON LAS_DIVINAS.Reparacion (Reparacion_Nro_Local, Reparacion_Fecha_Ingreso)
GO

-- 3) Creación de Stored Procedures

-- Migra las provincias de locales, clientes, empleados y proveedores
CREATE PROCEDURE LAS_DIVINAS.migrar_provincia AS
BEGIN

    INSERT INTO LAS_DIVINAS.Provincia (Provincia_Nombre)
    SELECT Local_Provincia FROM gd_esquema.Maestra WHERE Local_Provincia IS NOT NULL
    UNION
    SELECT Cliente_Provincia FROM gd_esquema.Maestra WHERE Cliente_Provincia IS NOT NULL
    UNION
    SELECT Empleado_Provincia FROM gd_esquema.Maestra WHERE Empleado_Provincia IS NOT NULL
    UNION
    SELECT Proveedor_Provincia FROM gd_esquema.Maestra WHERE Proveedor_Provincia IS NOT NULL

END
GO

-- Migra las localidades de locales, clientes, empleados y proveedores
CREATE PROCEDURE LAS_DIVINAS.migrar_localidad AS
BEGIN

    INSERT INTO LAS_DIVINAS.Localidad (Localidad_Nombre, Localidad_Provincia)
    SELECT Local_Localidad, Local_Provincia FROM gd_esquema.Maestra
    WHERE Local_Localidad IS NOT NULL AND Local_Provincia IS NOT NULL
    UNION
    SELECT Cliente_Localidad, Cliente_Provincia FROM gd_esquema.Maestra
    WHERE Cliente_Localidad IS NOT NULL AND Cliente_Provincia IS NOT NULL
    UNION
    SELECT Empleado_Localidad, Empleado_Provincia FROM gd_esquema.Maestra
    WHERE Empleado_Localidad IS NOT NULL AND Empleado_Provincia IS NOT NULL
    UNION
    SELECT Proveedor_Localidad, Proveedor_Provincia FROM gd_esquema.Maestra
    WHERE Proveedor_Localidad IS NOT NULL AND Proveedor_Provincia IS NOT NULL

END
GO

-- Migra los locales con sus datos de contacto y su localidad
CREATE PROCEDURE LAS_DIVINAS.migrar_local AS
BEGIN

    INSERT INTO LAS_DIVINAS.Local (Local_Nombre, Local_Direccion, Local_Email, Local_Telefono, Local_Localidad)
    SELECT
    DISTINCT m.Local_Nombre_Local,
    m.Local_Direccion_Local,
    m.Local_Email_Local,
    m.Local_Telefono_Local,
    l.Localidad_Id
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Localidad l
    ON l.Localidad_Nombre = m.Local_Localidad
    AND l.Localidad_Provincia = m.Local_Provincia
    WHERE m.Local_Nombre_Local IS NOT NULL

END
GO

-- Migra los puestos de los empleados
CREATE PROCEDURE LAS_DIVINAS.migrar_puesto AS
BEGIN
    INSERT INTO LAS_DIVINAS.Puesto (Puesto_Nombre)
    SELECT DISTINCT m.Empleado_Puesto_Empleado FROM gd_esquema.Maestra m
    WHERE m.Empleado_Puesto_Empleado IS NOT NULL
END
GO

-- Migra los empleados, su local es el de sus ventas, compras y reparaciones
-- (los alquileres no se usan porque aparecen gestionados en todos los locales)
CREATE PROCEDURE LAS_DIVINAS.migrar_empleado AS
BEGIN

    INSERT INTO LAS_DIVINAS.Empleado (
        Empleado_Nro_Local,
        Empleado_Dni,
        Empleado_Nombre,
        Empleado_Apellido,
        Empleado_Domicilio,
        Empleado_Email,
        Empleado_Telefono,
        Empleado_Fecha_Ingreso,
        Empleado_Fecha_Nac,
        Empleado_Localidad_Id,
        Empleado_Puesto
    )
    SELECT DISTINCT lo.Local_Nro,
        m.Empleado_Dni_Empleado,
        m.Empleado_Nombre_Empleado,
        m.Empleado_Apellido_Empleado,
        m.Empleado_Domicilio_Empleado,
        m.Empleado_Email_Empleado,
        m.Empleado_Telefono_Empleado,
        m.Empleado_Fecha_Ingreso_Empleado,
        m.Empleado_Fecha_Nac_Empleado,
        l.Localidad_Id,
        p.Puesto_Id
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Localidad l
    ON l.Localidad_Nombre = m.Empleado_Localidad
    AND l.Localidad_Provincia = m.Empleado_Provincia
    JOIN LAS_DIVINAS.Puesto p ON p.Puesto_Nombre = m.Empleado_Puesto_Empleado
    WHERE m.Empleado_Dni_Empleado IS NOT NULL
    AND m.Alquiler_Nro_Alquiler IS NULL

END
GO

-- Migra los clientes con sus datos personales y su localidad
CREATE PROCEDURE LAS_DIVINAS.migrar_cliente AS
BEGIN

    INSERT INTO LAS_DIVINAS.Cliente (
        Cliente_Nombre,
        Cliente_Apellido,
        Cliente_Dni,
        Cliente_Fecha_Nac,
        Cliente_Telefono,
        Cliente_Email,
        Cliente_Direccion,
        Cliente_Localidad
    )
    SELECT DISTINCT m.Cliente_Nombre_Cliente,
        m.Cliente_Apellido_Cliente,
        m.Cliente_Dni_Cliente,
        m.Cliente_Fecha_Nacimiento_Cliente,
        m.Cliente_Telefono_Cliente,
        m.Cliente_Email_Cliente,
        m.Cliente_Direccion_Cliente,
        l.Localidad_Id
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Localidad l ON l.Localidad_Nombre = m.Cliente_Localidad
    AND l.Localidad_Provincia = m.Cliente_Provincia
    WHERE m.Cliente_Dni_Cliente IS NOT NULL

END
GO

-- Migra los proveedores con sus datos de contacto y su localidad
CREATE PROCEDURE LAS_DIVINAS.migrar_proveedor AS
BEGIN

    INSERT INTO LAS_DIVINAS.Proveedor (
        Proveedor_Cuit,
        Proveedor_Razon_Social,
        Proveedor_Direccion,
        Proveedor_Email,
        Proveedor_Telefono,
        Proveedor_Localidad
    )
    SELECT DISTINCT
        m.Proveedor_Cuit_Proveedor,
        m.Proveedor_Razon_Social_Proveedor,
        m.Proveedor_Direccion_Proveedor,
        m.Proveedor_Email_Proveedor,
        m.Proveedor_Telefono_Proveedor,
        l.Localidad_Id
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Localidad l
    ON l.Localidad_Nombre = m.Proveedor_Localidad
    AND l.Localidad_Provincia = m.Proveedor_Provincia
    WHERE m.Proveedor_Cuit_Proveedor IS NOT NULL

END
GO

-- Migra las formas de pago
CREATE PROCEDURE LAS_DIVINAS.migrar_forma_pago AS
BEGIN

    INSERT INTO LAS_DIVINAS.Forma_Pago (Forma_Pago_Descripcion)
    SELECT DISTINCT m.Forma_Pago_Forma_Pago FROM gd_esquema.Maestra m
    WHERE m.Forma_Pago_Forma_Pago IS NOT NULL

END
GO

-- Migra las marcas de bicicletas y accesorios
CREATE PROCEDURE LAS_DIVINAS.migrar_marca AS
BEGIN

    INSERT INTO LAS_DIVINAS.Marca (Marca_Nombre)
    SELECT DISTINCT m.Marca_Marca FROM gd_esquema.Maestra m
    WHERE m.Marca_Marca IS NOT NULL

END
GO

-- Migra las categorías de bicicleta
CREATE PROCEDURE LAS_DIVINAS.migrar_categoria_bicicleta AS
BEGIN
    INSERT INTO LAS_DIVINAS.Categoria_Bicicleta (Categoria_Bicicleta_Descripcion)
    SELECT DISTINCT m.Categoria_Bicicleta_Categoria_Bicicleta FROM gd_esquema.Maestra m
    WHERE m.Categoria_Bicicleta_Categoria_Bicicleta IS NOT NULL
END
GO

-- Migra los modelos de bicicleta
CREATE PROCEDURE LAS_DIVINAS.migrar_modelo_bicicleta AS
BEGIN

    INSERT INTO LAS_DIVINAS.Modelo_Bicicleta (
        Modelo_Bicicleta_Modelo,
        Modelo_Bicicleta_Color,
        Modelo_Bicicleta_Cuadro,
        Modelo_Bicicleta_Rodado,
        Modelo_Bicicleta_Categoria_Bicicleta,
        Modelo_Bicicleta_Marca
    )
    SELECT DISTINCT m.Modelo_Bicicleta_Modelo_Bicicleta,
        m.Modelo_Bicicleta_Color_Modelo_Bicicleta,
        m.Modelo_Bicicleta_Cuadro_Modelo_Bicicleta,
        m.Modelo_Bicicleta_Rodado_Modelo_Bicicleta,
        c.Categoria_Bicicleta_Id,
        m.Marca_Marca
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Categoria_Bicicleta c ON c.Categoria_Bicicleta_Descripcion = m.Categoria_Bicicleta_Categoria_Bicicleta
    WHERE m.Modelo_Bicicleta_Modelo_Bicicleta IS NOT NULL

END
GO

-- Migra los tipos de producto
CREATE PROCEDURE LAS_DIVINAS.migrar_tipo_producto AS
BEGIN

    INSERT INTO LAS_DIVINAS.Tipo_Producto (Tipo_Producto_Descripcion)
    SELECT DISTINCT m.Tipo_Producto_Tipo_Producto FROM gd_esquema.Maestra m
    WHERE m.Tipo_Producto_Tipo_Producto IS NOT NULL

END
GO

-- Migra los productos del catálogo
CREATE PROCEDURE LAS_DIVINAS.migrar_producto AS
BEGIN

    INSERT INTO LAS_DIVINAS.Producto (
        Producto_Cod,
        Producto_Nombre,
        Producto_Descripcion,
        Producto_Precio,
        Producto_Nro_Tipo_Producto
    )
    SELECT
        DISTINCT m.Producto_Cod_Producto,
        m.Producto_Nombre_Producto,
        m.Producto_Descripcion_Producto,
        m.Producto_Precio_Venta_Producto,
        t.Tipo_Producto_Nro
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Tipo_Producto t ON t.Tipo_Producto_Descripcion = m.Tipo_Producto_Tipo_Producto
    WHERE m.Producto_Cod_Producto IS NOT NULL

END
GO

-- Migra las bicicletas en venta
CREATE PROCEDURE LAS_DIVINAS.migrar_bicicleta_venta AS
BEGIN

    INSERT INTO LAS_DIVINAS.Bicicleta_Venta (
        Bicicleta_Venta_Nro_Bicicleta,
        Bicicleta_Venta_Meses_Garantia,
        Bicicleta_Venta_Modelo
    )

    SELECT DISTINCT p.Producto_Cod, m.Bicicleta_Venta_Meses_Garantia_Bici_Venta, mb.Modelo_Bicicleta_Nro FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Producto p ON p.Producto_Cod = m.Producto_Cod_Producto
    JOIN LAS_DIVINAS.Categoria_Bicicleta c ON c.Categoria_Bicicleta_Descripcion = m.Categoria_Bicicleta_Categoria_Bicicleta
    JOIN LAS_DIVINAS.Modelo_Bicicleta mb
    ON mb.Modelo_Bicicleta_Modelo = m.Modelo_Bicicleta_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Color = m.Modelo_Bicicleta_Color_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Cuadro = m.Modelo_Bicicleta_Cuadro_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Rodado = m.Modelo_Bicicleta_Rodado_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Categoria_Bicicleta = c.Categoria_Bicicleta_Id
    AND mb.Modelo_Bicicleta_Marca = m.Marca_Marca

END
GO

-- Migra las categorías de accesorio
CREATE PROCEDURE LAS_DIVINAS.migrar_categoria_accesorio AS
BEGIN

    INSERT INTO LAS_DIVINAS.Categoria_Accesorio (Categoria_Accesorio_Descripcion)
    SELECT DISTINCT m.Categoria_Accesorios_Categoria_Accesorio FROM gd_esquema.Maestra m
    WHERE m.Categoria_Accesorios_Categoria_Accesorio IS NOT NULL

END
GO

-- Migra los accesorios
CREATE PROCEDURE LAS_DIVINAS.migrar_accesorio AS
BEGIN

    INSERT INTO LAS_DIVINAS.Accesorio (
        Accesorio_Nro,
        Accesorio_Color,
        Accesorio_Talle,
        Accesorio_Id_Categoria_Accesorio,
        Accesorio_Marca_Accesorio
    )
    SELECT
        DISTINCT p.Producto_Cod,
        m.Accesorio_Color_Accesorio,
        m.Accesorio_Talle_Accesorio,
        c.Categoria_Accesorio_Id,
        m.Marca_Marca
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Producto p ON p.Producto_Cod = m.Producto_Cod_Producto
    JOIN LAS_DIVINAS.Categoria_Accesorio c ON c.Categoria_Accesorio_Descripcion = m.Categoria_Accesorios_Categoria_Accesorio

END
GO

-- Migra las ventas
CREATE PROCEDURE LAS_DIVINAS.migrar_venta AS
BEGIN

    INSERT INTO LAS_DIVINAS.Venta (
        Venta_Nro,
        Venta_Nro_Local,
        Venta_Nro_Cliente,
        Venta_Nro_Empleado,
        Venta_Fecha_Hora,
        Venta_Forma_Pago,
        Venta_Total
    )
    SELECT
        DISTINCT m.Venta_Nro_Venta,
        lo.Local_Nro,
        c.Cliente_Nro,
        e.Empleado_Nro,
        m.Venta_Fecha_Hora_Venta,
        fp.Forma_Pago_Id,
        m.Venta_Total_Venta
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Cliente c ON c.Cliente_Dni = m.Cliente_Dni_Cliente
    AND c.Cliente_Nombre = m.Cliente_Nombre_Cliente
    AND c.Cliente_Apellido = m.Cliente_Apellido_Cliente
    JOIN LAS_DIVINAS.Empleado e ON e.Empleado_Dni = m.Empleado_Dni_Empleado
    AND e.Empleado_Nombre = m.Empleado_Nombre_Empleado
    AND e.Empleado_Apellido = m.Empleado_Apellido_Empleado
    AND e.Empleado_Nro_Local = lo.Local_Nro
    JOIN LAS_DIVINAS.Forma_Pago fp ON fp.Forma_Pago_Descripcion = m.Forma_Pago_Forma_Pago
    WHERE m.Venta_Nro_Venta IS NOT NULL

END
GO

-- Migra los productos vendidos
CREATE PROCEDURE LAS_DIVINAS.migrar_item_venta AS
BEGIN

    INSERT INTO LAS_DIVINAS.Item_Venta (Venta_Nro, Producto_Codigo,Detalle_Venta_Cantidad, Detalle_Venta_Precio_Unitario,Detalle_Venta_Subtotal)
    SELECT v.Venta_Nro, p.Producto_Cod, SUM(m.Detalle_Venta_Cantidad_Prod_Venta), MAX(m.Detalle_Venta_Precio_Unitario_Prod_Venta), SUM(m.Detalle_Venta_Subtotal_Prod_Venta)
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Venta v ON v.Venta_Nro = m.Venta_Nro_Venta
    JOIN LAS_DIVINAS.Producto p ON p.Producto_Cod = m.Producto_Cod_Producto
    GROUP BY v.Venta_Nro, p.Producto_Cod

END
GO

-- Migra las compras
CREATE PROCEDURE LAS_DIVINAS.migrar_compra AS
BEGIN

    INSERT INTO LAS_DIVINAS.Compra (
        Compra_Nro,
        Compra_Nro_Proveedor,
        Compra_Nro_Empleado,
        Compra_Nro_Local,
        Compra_Fecha,
        Compra_Total
    )

    SELECT
        DISTINCT m.Compra_Nro_Compra,
        pr.Proveedor_Cuit,
        e.Empleado_Nro,
        lo.Local_Nro,
        m.Compra_Fecha_Compra,
        m.Compra_Total_Compra
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Proveedor pr ON pr.Proveedor_Cuit = m.Proveedor_Cuit_Proveedor
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Empleado e ON e.Empleado_Dni = m.Empleado_Dni_Empleado
    AND e.Empleado_Nombre = m.Empleado_Nombre_Empleado
    AND e.Empleado_Apellido = m.Empleado_Apellido_Empleado
    AND e.Empleado_Nro_Local = lo.Local_Nro
    WHERE m.Compra_Nro_Compra IS NOT NULL

END
GO

-- Migra los productos de cada compra
CREATE PROCEDURE LAS_DIVINAS.migrar_detalle_compra AS
BEGIN

    INSERT INTO LAS_DIVINAS.Detalle_Compra (
        Detalle_Compra_Nro_Compra,
        Detalle_Compra_Cod_Producto,
        Detalle_Compra_Cantidad,
        Detalle_Compra_Precio_Unitario,
        Detalle_Compra_Subtotal
    )
    SELECT
        DISTINCT c.Compra_Nro,
        p.Producto_Cod,
        m.Detalle_Compra_Cantidad_Prod_Compra,
        m.Detalle_Compra_Precio_Unitario_Prod_Compra,
        m.Detalle_Compra_Cantidad_Prod_Compra * m.Detalle_Compra_Precio_Unitario_Prod_Compra
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Compra c ON c.Compra_Nro = m.Compra_Nro_Compra
    JOIN LAS_DIVINAS.Producto p ON p.Producto_Cod = m.Producto_Cod_Producto

END
GO

-- Migra los estados posibles de las bicicletas
CREATE PROCEDURE LAS_DIVINAS.migrar_estado_alquiler_bicicleta AS
BEGIN

    INSERT INTO LAS_DIVINAS.Estado_Alquiler_Bicicleta (Estado_Alquiler_Bicicleta)
    SELECT DISTINCT m.Estado_Bici_Alquiler_Estado_Bici_Alquiler
    FROM gd_esquema.Maestra m
    WHERE m.Estado_Bici_Alquiler_Estado_Bici_Alquiler IS NOT NULL

END
GO

-- Migra las bicicletas de la flota de alquiler
CREATE PROCEDURE LAS_DIVINAS.migrar_bicicleta_alquiler AS
BEGIN

    INSERT INTO LAS_DIVINAS.Bicicleta_Alquiler (
        Bicicleta_Alquiler_Nro_Serie,
        Bicicleta_Alquiler_Precio_Por_Dia,
        Bicicleta_Alquiler_Precio_Por_Hora,
        Bicicleta_Alquiler_Estado_Alquiler_Bicicleta,
        Bicicleta_Alquiler_Modelo_Bicicleta,
        Bicicleta_Alquiler_Nro_Local
    )

    SELECT
        DISTINCT m.Bicicleta_Alquiler_Nro_Serie_Bici_Alquiler,
        m.Bicicleta_Alquiler_Precio_Bici_Alquiler_Dia,
        m.Bicicleta_Alquiler_Precio_Bici_Alquiler_Hora,
        m.Estado_Bici_Alquiler_Estado_Bici_Alquiler,
        mb.Modelo_Bicicleta_Nro,
        lo.Local_Nro
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Categoria_Bicicleta c ON c.Categoria_Bicicleta_Descripcion = m.Categoria_Bicicleta_Categoria_Bicicleta
    JOIN LAS_DIVINAS.Modelo_Bicicleta mb ON mb.Modelo_Bicicleta_Modelo = m.Modelo_Bicicleta_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Color = m.Modelo_Bicicleta_Color_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Cuadro = m.Modelo_Bicicleta_Cuadro_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Rodado = m.Modelo_Bicicleta_Rodado_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Categoria_Bicicleta = c.Categoria_Bicicleta_Id
    AND mb.Modelo_Bicicleta_Marca = m.Marca_Marca
    WHERE m.Bicicleta_Alquiler_Nro_Serie_Bici_Alquiler IS NOT NULL

END
GO

-- Migra los estados posibles de un alquiler
CREATE PROCEDURE LAS_DIVINAS.migrar_estado_alquiler AS
BEGIN

    INSERT INTO LAS_DIVINAS.Estado_Alquiler (Estado_Alquiler)
    SELECT DISTINCT m.Estado_Alquiler_Estado_Alquiler FROM gd_esquema.Maestra m
    WHERE m.Estado_Alquiler_Estado_Alquiler IS NOT NULL

END
GO

-- Migra los alquileres
-- (el empleado se busca sin exigir su local: hay alquileres gestionados en otros locales)
CREATE PROCEDURE LAS_DIVINAS.migrar_alquiler AS
BEGIN

    INSERT INTO LAS_DIVINAS.Alquiler (
        Alquiler_Nro,
        Alquiler_Nro_Cliente,
        Alquiler_Nro_Empleado,
        Alquiler_Nro_Bicicleta_Alquiler,
        Alquiler_Nro_Local,
        Alquiler_Fecha_Inicio,
        Alquiler_Fecha_Fin,
        Alquiler_Fecha_Devolucion,
        Alquiler_Estado_Alquiler,
        Alquiler_Forma_Pago_Id,
        Alquiler_Importe_Total
    )

    SELECT
        DISTINCT m.Alquiler_Nro_Alquiler,
        c.Cliente_Nro,
        e.Empleado_Nro,
        b.Bicicleta_Alquiler_Nro_Serie,
        lo.Local_Nro,
        m.Alquiler_Fecha_Inicio_Alquiler,
        m.Alquiler_Fecha_Fin_Pactada_Alquiler,
        m.Alquiler_Fecha_Devolucion_Real_Alquiler,
        ea.Estado_Alquiler,
        fp.Forma_Pago_Id,
        m.Alquiler_Importe_Total_Alquiler
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Cliente c ON c.Cliente_Dni = m.Cliente_Dni_Cliente
    AND c.Cliente_Nombre = m.Cliente_Nombre_Cliente
    AND c.Cliente_Apellido = m.Cliente_Apellido_Cliente
    JOIN LAS_DIVINAS.Empleado e ON e.Empleado_Dni = m.Empleado_Dni_Empleado
    AND e.Empleado_Nombre = m.Empleado_Nombre_Empleado
    AND e.Empleado_Apellido = m.Empleado_Apellido_Empleado
    JOIN LAS_DIVINAS.Bicicleta_Alquiler b ON b.Bicicleta_Alquiler_Nro_Serie = m.Bicicleta_Alquiler_Nro_Serie_Bici_Alquiler
    JOIN LAS_DIVINAS.Estado_Alquiler ea ON ea.Estado_Alquiler = m.Estado_Alquiler_Estado_Alquiler
    JOIN LAS_DIVINAS.Forma_Pago fp ON fp.Forma_Pago_Descripcion = m.Forma_Pago_Forma_Pago
    WHERE m.Alquiler_Nro_Alquiler IS NOT NULL

END
GO

-- Migra los estados posibles de una reparación
CREATE PROCEDURE LAS_DIVINAS.migrar_estado_reparacion AS
BEGIN

    INSERT INTO LAS_DIVINAS.Estado_Reparacion (Estado_Reparacion)
    SELECT DISTINCT m.Estado_Reparacion_Estado_Reparacion
    FROM gd_esquema.Maestra m
    WHERE m.Estado_Reparacion_Estado_Reparacion IS NOT NULL

END
GO

-- Migra las reparaciones
CREATE PROCEDURE LAS_DIVINAS.migrar_reparacion AS
BEGIN

    INSERT INTO LAS_DIVINAS.Reparacion (
        Reparacion_Nro,
        Reparacion_Nro_Cliente,
        Reparacion_Nro_Empleado,
        Reparacion_Nro_Bicicleta,
        Reparacion_Nro_Serie_Bicicleta,
        Reparacion_Nro_Local,
        Reparacion_Fecha_Ingreso,
        Reparacion_Fecha_Entrega_Estimada,
        Reparacion_Fecha_Entrega_Real,
        Reparacion_Diagnostico,
        Reparacion_Estado_Reparacion,
        Reparacion_Precio_Mano_Obra,
        Reparacion_Precio_Repuestos,
        Reparacion_Precio_Total_Reparacion
    )

    SELECT
        DISTINCT m.Reparacion_Nro_Reparacion,
        c.Cliente_Nro,
        e.Empleado_Nro,
        mb.Modelo_Bicicleta_Nro,
        m.Reparacion_Numero_Serie_Bici_Reparacion,
        lo.Local_Nro,
        m.Reparacion_Fecha_Ingreso_Reparacion,
        m.Reparacion_Fecha_Entrega_Estimada_Reparacion,
        m.Reparacion_Fecha_Entrega_Real_Reparacion,
        m.Reparacion_Diagnostico_Reparacion,
        er.Estado_Reparacion,
        m.Reparacion_Precio_Mano_Obra_Reparacion,
        m.Reparacion_Precio_Repuestos_Reparacion,
        m.Reparacion_Precio_Total_Reparacion
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Cliente c ON c.Cliente_Dni = m.Cliente_Dni_Cliente
    AND c.Cliente_Nombre = m.Cliente_Nombre_Cliente
    AND c.Cliente_Apellido = m.Cliente_Apellido_Cliente
    JOIN LAS_DIVINAS.Empleado e ON e.Empleado_Dni = m.Empleado_Dni_Empleado
    AND e.Empleado_Nombre = m.Empleado_Nombre_Empleado
    AND e.Empleado_Apellido = m.Empleado_Apellido_Empleado
    AND e.Empleado_Nro_Local = lo.Local_Nro
    JOIN LAS_DIVINAS.Estado_Reparacion er ON er.Estado_Reparacion = m.Estado_Reparacion_Estado_Reparacion
    JOIN LAS_DIVINAS.Categoria_Bicicleta cb ON cb.Categoria_Bicicleta_Descripcion = m.Categoria_Bicicleta_Categoria_Bicicleta
    JOIN LAS_DIVINAS.Modelo_Bicicleta mb ON mb.Modelo_Bicicleta_Modelo = m.Modelo_Bicicleta_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Color = m.Modelo_Bicicleta_Color_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Cuadro = m.Modelo_Bicicleta_Cuadro_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Rodado = m.Modelo_Bicicleta_Rodado_Modelo_Bicicleta
    AND mb.Modelo_Bicicleta_Categoria_Bicicleta = cb.Categoria_Bicicleta_Id
    AND mb.Modelo_Bicicleta_Marca = m.Marca_Marca
    WHERE m.Reparacion_Nro_Reparacion IS NOT NULL

END
GO

-- Migra las categorias de repuesto
CREATE PROCEDURE LAS_DIVINAS.migrar_categoria_repuesto AS
BEGIN

    INSERT INTO LAS_DIVINAS.Categoria_Repuesto (Categoria_Repuesto_Descripcion)
    SELECT DISTINCT m.Categoria_Repuestos_Categoria_Respuesto FROM gd_esquema.Maestra m
    WHERE m.Categoria_Repuestos_Categoria_Respuesto IS NOT NULL

END
GO

-- Migra los repuestos del taller
CREATE PROCEDURE LAS_DIVINAS.migrar_repuesto AS
BEGIN

    INSERT INTO LAS_DIVINAS.Repuesto (
        Repuesto_Cod,
        Repuesto_Descripcion,
        Repuesto_Precio,
        Repuesto_Categoria_Repuesto_Id,
        Repuesto_Compatibilidad
    )
    SELECT
        DISTINCT m.Repuesto_Cod_Repuesto,
        m.Repuesto_Desc_Repuesto,
        m.Repuesto_Precio_Repuesto,
        c.Categoria_Repuesto_Id,
        m.Repuesto_Compatibilidad_Repuesto
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Categoria_Repuesto c ON c.Categoria_Repuesto_Descripcion = m.Categoria_Repuestos_Categoria_Respuesto
    WHERE m.Repuesto_Cod_Repuesto IS NOT NULL

END
GO

-- Migra los repuestos usados en cada reparación
CREATE PROCEDURE LAS_DIVINAS.migrar_detalle_reparacion AS
BEGIN

    INSERT INTO LAS_DIVINAS.Detalle_Reparacion (
        Detalle_Reparacion_Nro_Reparacion,
        Detalle_Reparacion_Cod_Repuesto,
        Detalle_Reparacion_Cantidad,
        Detalle_Reparacion_Precio_Unitario,
        Detalle_Reparacion_Subtotal
    )

    SELECT r.Reparacion_Nro, rp.Repuesto_Cod, SUM(m.Detalle_Reparacion_Cantidad_Repuesto), MAX(m.Detalle_Reparacion_Precio_Unitario_Repuesto), SUM(m.Detalle_Reparacion_Subtotal_Repuesto)
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Reparacion r ON r.Reparacion_Nro = m.Reparacion_Nro_Reparacion
    JOIN LAS_DIVINAS.Repuesto rp ON rp.Repuesto_Cod = m.Repuesto_Cod_Repuesto
    GROUP BY r.Reparacion_Nro, rp.Repuesto_Cod

END
GO

-- 4) Ejecución de la migración

BEGIN TRANSACTION

    EXECUTE LAS_DIVINAS.migrar_provincia
    EXECUTE LAS_DIVINAS.migrar_localidad
    EXECUTE LAS_DIVINAS.migrar_local
    EXECUTE LAS_DIVINAS.migrar_puesto
    EXECUTE LAS_DIVINAS.migrar_empleado
    EXECUTE LAS_DIVINAS.migrar_cliente
    EXECUTE LAS_DIVINAS.migrar_proveedor
    EXECUTE LAS_DIVINAS.migrar_forma_pago
    EXECUTE LAS_DIVINAS.migrar_marca
    EXECUTE LAS_DIVINAS.migrar_categoria_bicicleta
    EXECUTE LAS_DIVINAS.migrar_modelo_bicicleta
    EXECUTE LAS_DIVINAS.migrar_tipo_producto
    EXECUTE LAS_DIVINAS.migrar_producto
    EXECUTE LAS_DIVINAS.migrar_bicicleta_venta
    EXECUTE LAS_DIVINAS.migrar_categoria_accesorio
    EXECUTE LAS_DIVINAS.migrar_accesorio
    EXECUTE LAS_DIVINAS.migrar_venta
    EXECUTE LAS_DIVINAS.migrar_item_venta
    EXECUTE LAS_DIVINAS.migrar_compra
    EXECUTE LAS_DIVINAS.migrar_detalle_compra
    EXECUTE LAS_DIVINAS.migrar_estado_alquiler_bicicleta
    EXECUTE LAS_DIVINAS.migrar_bicicleta_alquiler
    EXECUTE LAS_DIVINAS.migrar_estado_alquiler
    EXECUTE LAS_DIVINAS.migrar_alquiler
    EXECUTE LAS_DIVINAS.migrar_estado_reparacion
    EXECUTE LAS_DIVINAS.migrar_reparacion
    EXECUTE LAS_DIVINAS.migrar_categoria_repuesto
    EXECUTE LAS_DIVINAS.migrar_repuesto
    EXECUTE LAS_DIVINAS.migrar_detalle_reparacion

COMMIT TRANSACTION
GO

-- 5) Triggers

-- Impide alquilar una misma bicicleta en dos períodos que se superponen
CREATE TRIGGER LAS_DIVINAS.tr_Alquiler_Sin_Superposicion
ON LAS_DIVINAS.Alquiler
AFTER INSERT, UPDATE
AS
BEGIN
    IF EXISTS (SELECT * FROM inserted i
               JOIN LAS_DIVINAS.Alquiler a ON a.Alquiler_Nro_Bicicleta_Alquiler = i.Alquiler_Nro_Bicicleta_Alquiler
               WHERE a.Alquiler_Nro <> i.Alquiler_Nro
               AND i.Alquiler_Fecha_Inicio < a.Alquiler_Fecha_Fin
               AND a.Alquiler_Fecha_Inicio < i.Alquiler_Fecha_Fin)
        THROW 50001, 'La bicicleta ya esta alquilada en ese periodo.', 1
END
GO
