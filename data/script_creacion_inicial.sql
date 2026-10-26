-- Selecciona la base de datos de trabajo
USE GD2C_2026
GO

-- Dropeo de procedures
IF OBJECT_ID('LAS_DIVINAS.migrar_provincia', 'P')                 IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_provincia;
IF OBJECT_ID('LAS_DIVINAS.migrar_localidad', 'P')                 IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_localidad;
IF OBJECT_ID('LAS_DIVINAS.migrar_local', 'P')                     IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_local;
IF OBJECT_ID('LAS_DIVINAS.migrar_puesto', 'P')                    IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_puesto;
IF OBJECT_ID('LAS_DIVINAS.migrar_empleado', 'P')                  IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_empleado;
IF OBJECT_ID('LAS_DIVINAS.migrar_cliente', 'P')                   IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_cliente;
IF OBJECT_ID('LAS_DIVINAS.migrar_proveedor', 'P')                 IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_proveedor;
IF OBJECT_ID('LAS_DIVINAS.migrar_forma_pago', 'P')                IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_forma_pago;
IF OBJECT_ID('LAS_DIVINAS.migrar_marca', 'P')                     IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_marca;
IF OBJECT_ID('LAS_DIVINAS.migrar_categoria_bicicleta', 'P')       IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_categoria_bicicleta;
IF OBJECT_ID('LAS_DIVINAS.migrar_modelo_bicicleta', 'P')          IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_modelo_bicicleta;
IF OBJECT_ID('LAS_DIVINAS.migrar_tipo_producto', 'P')             IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_tipo_producto;
IF OBJECT_ID('LAS_DIVINAS.migrar_producto', 'P')                  IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_producto;
IF OBJECT_ID('LAS_DIVINAS.migrar_bicicleta_venta', 'P')           IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_bicicleta_venta;
IF OBJECT_ID('LAS_DIVINAS.migrar_categoria_accesorio', 'P')       IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_categoria_accesorio;
IF OBJECT_ID('LAS_DIVINAS.migrar_accesorio', 'P')                 IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_accesorio;
IF OBJECT_ID('LAS_DIVINAS.migrar_venta', 'P')                     IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_venta;
IF OBJECT_ID('LAS_DIVINAS.migrar_item_venta', 'P')                IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_item_venta;
IF OBJECT_ID('LAS_DIVINAS.migrar_compra', 'P')                    IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_compra;
IF OBJECT_ID('LAS_DIVINAS.migrar_detalle_compra', 'P')            IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_detalle_compra;
IF OBJECT_ID('LAS_DIVINAS.migrar_estado_alquiler_bicicleta', 'P') IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_estado_alquiler_bicicleta;
IF OBJECT_ID('LAS_DIVINAS.migrar_bicicleta_alquiler', 'P')        IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_bicicleta_alquiler;
IF OBJECT_ID('LAS_DIVINAS.migrar_estado_alquiler', 'P')           IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_estado_alquiler;
IF OBJECT_ID('LAS_DIVINAS.migrar_alquiler', 'P')                  IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_alquiler;
IF OBJECT_ID('LAS_DIVINAS.migrar_estado_reparacion', 'P')         IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_estado_reparacion;
IF OBJECT_ID('LAS_DIVINAS.migrar_reparacion', 'P')                IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_reparacion;
IF OBJECT_ID('LAS_DIVINAS.migrar_categoria_repuesto', 'P')        IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_categoria_repuesto;
IF OBJECT_ID('LAS_DIVINAS.migrar_repuesto', 'P')                  IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_repuesto;
IF OBJECT_ID('LAS_DIVINAS.migrar_detalle_reparacion', 'P')        IS NOT NULL DROP PROCEDURE LAS_DIVINAS.migrar_detalle_reparacion;
GO

-- Dropear de tablas

-- Reparaciones
IF OBJECT_ID('LAS_DIVINAS.Detalle_Reparacion', 'U')        IS NOT NULL DROP TABLE LAS_DIVINAS.Detalle_Reparacion;
IF OBJECT_ID('LAS_DIVINAS.Repuesto', 'U')                  IS NOT NULL DROP TABLE LAS_DIVINAS.Repuesto;
IF OBJECT_ID('LAS_DIVINAS.Categoria_Repuesto', 'U')        IS NOT NULL DROP TABLE LAS_DIVINAS.Categoria_Repuesto;
IF OBJECT_ID('LAS_DIVINAS.Reparacion', 'U')                IS NOT NULL DROP TABLE LAS_DIVINAS.Reparacion;
IF OBJECT_ID('LAS_DIVINAS.Estado_Reparacion', 'U')         IS NOT NULL DROP TABLE LAS_DIVINAS.Estado_Reparacion;

-- Alquileres
IF OBJECT_ID('LAS_DIVINAS.Alquiler', 'U')                  IS NOT NULL DROP TABLE LAS_DIVINAS.Alquiler;
IF OBJECT_ID('LAS_DIVINAS.Estado_Alquiler', 'U')           IS NOT NULL DROP TABLE LAS_DIVINAS.Estado_Alquiler;
IF OBJECT_ID('LAS_DIVINAS.Bicicleta_Alquiler', 'U')        IS NOT NULL DROP TABLE LAS_DIVINAS.Bicicleta_Alquiler;
IF OBJECT_ID('LAS_DIVINAS.Estado_Alquiler_Bicicleta', 'U') IS NOT NULL DROP TABLE LAS_DIVINAS.Estado_Alquiler_Bicicleta;

-- Compras y ventas
IF OBJECT_ID('LAS_DIVINAS.Detalle_Compra', 'U')            IS NOT NULL DROP TABLE LAS_DIVINAS.Detalle_Compra;
IF OBJECT_ID('LAS_DIVINAS.Compra', 'U')                    IS NOT NULL DROP TABLE LAS_DIVINAS.Compra;
IF OBJECT_ID('LAS_DIVINAS.Item_Venta', 'U')                IS NOT NULL DROP TABLE LAS_DIVINAS.Item_Venta;
IF OBJECT_ID('LAS_DIVINAS.Venta', 'U')                     IS NOT NULL DROP TABLE LAS_DIVINAS.Venta;

-- Catálogo
IF OBJECT_ID('LAS_DIVINAS.Accesorio', 'U')                 IS NOT NULL DROP TABLE LAS_DIVINAS.Accesorio;
IF OBJECT_ID('LAS_DIVINAS.Categoria_Accesorio', 'U')       IS NOT NULL DROP TABLE LAS_DIVINAS.Categoria_Accesorio;
IF OBJECT_ID('LAS_DIVINAS.Bicicleta_Venta', 'U')           IS NOT NULL DROP TABLE LAS_DIVINAS.Bicicleta_Venta;
IF OBJECT_ID('LAS_DIVINAS.Producto', 'U')                  IS NOT NULL DROP TABLE LAS_DIVINAS.Producto;
IF OBJECT_ID('LAS_DIVINAS.Tipo_Producto', 'U')             IS NOT NULL DROP TABLE LAS_DIVINAS.Tipo_Producto;
IF OBJECT_ID('LAS_DIVINAS.Modelo_Bicicleta', 'U')          IS NOT NULL DROP TABLE LAS_DIVINAS.Modelo_Bicicleta;
IF OBJECT_ID('LAS_DIVINAS.Categoria_Bicicleta', 'U')       IS NOT NULL DROP TABLE LAS_DIVINAS.Categoria_Bicicleta;
IF OBJECT_ID('LAS_DIVINAS.Marca', 'U')                     IS NOT NULL DROP TABLE LAS_DIVINAS.Marca;

-- Actores y estructura
IF OBJECT_ID('LAS_DIVINAS.Forma_Pago', 'U')                IS NOT NULL DROP TABLE LAS_DIVINAS.Forma_Pago;
IF OBJECT_ID('LAS_DIVINAS.Proveedor', 'U')                 IS NOT NULL DROP TABLE LAS_DIVINAS.Proveedor;
IF OBJECT_ID('LAS_DIVINAS.Cliente', 'U')                   IS NOT NULL DROP TABLE LAS_DIVINAS.Cliente;
IF OBJECT_ID('LAS_DIVINAS.Empleado', 'U')                  IS NOT NULL DROP TABLE LAS_DIVINAS.Empleado;
IF OBJECT_ID('LAS_DIVINAS.Puesto', 'U')                    IS NOT NULL DROP TABLE LAS_DIVINAS.Puesto;
IF OBJECT_ID('LAS_DIVINAS.Local', 'U')                     IS NOT NULL DROP TABLE LAS_DIVINAS.Local;

-- Ubicación
IF OBJECT_ID('LAS_DIVINAS.Localidad', 'U')                 IS NOT NULL DROP TABLE LAS_DIVINAS.Localidad;
IF OBJECT_ID('LAS_DIVINAS.Provincia', 'U')                 IS NOT NULL DROP TABLE LAS_DIVINAS.Provincia;
GO


-- Crea el esquema del grupo si todavía no existe
IF SCHEMA_ID('LAS_DIVINAS') IS NULL
BEGIN
    EXEC('CREATE SCHEMA LAS_DIVINAS;');
END
GO

-- 1.1) Provincia y Localidad

-- Provincia: identificada por su nombre
CREATE TABLE LAS_DIVINAS.Provincia (
	Provincia_Nombre VARCHAR(255) PRIMARY KEY
);
GO

-- Localidad: pertenece a una provincia
CREATE TABLE LAS_DIVINAS.Localidad (
	Localidad_Id        INT IDENTITY(1,1) PRIMARY KEY,
	Localidad_Nombre    VARCHAR(255) NOT NULL,
	Localidad_Provincia VARCHAR(255) NOT NULL,
	FOREIGN KEY (Localidad_Provincia) REFERENCES LAS_DIVINAS.Provincia(Provincia_Nombre)
);
GO

-- 1.2) Estructuras y Actores de Negocio: Local, Puesto, Empleado, Cliente, Provedor, Forma de Pago

-- Local de la bicicletería, identificado por un número propio y con nombre único
CREATE TABLE LAS_DIVINAS.Local (
    Local_Nro       INT IDENTITY(1,1) PRIMARY KEY,
    Local_Nombre    VARCHAR(255) NOT NULL UNIQUE,
    Local_Direccion VARCHAR(255),
    Local_Email     VARCHAR(255),
    Local_Telefono  VARCHAR(255),
    Local_Localidad INT,
    FOREIGN KEY (Local_Localidad) REFERENCES LAS_DIVINAS.Localidad(Localidad_Id)
);
GO

-- Puesto de trabajo de los empleados
CREATE TABLE LAS_DIVINAS.Puesto (
    Puesto_Id     INT IDENTITY(1,1) PRIMARY KEY,
    Puesto_Nombre VARCHAR(255) NOT NULL UNIQUE
);
GO

-- Empleado: pertenece a un único local y tiene un puesto
CREATE TABLE LAS_DIVINAS.Empleado (
    Empleado_Nro           INT IDENTITY(1,1) PRIMARY KEY,
    Empleado_Nro_Local     INT,
    Empleado_Dni           VARCHAR(255) NOT NULL,
    Empleado_Nombre        VARCHAR(255) NOT NULL,
    Empleado_Apellido      VARCHAR(255) NOT NULL,
    Empleado_Domicilio     VARCHAR(255),
    Empleado_Email         VARCHAR(255),
    Empleado_Telefono      VARCHAR(255),
    Empleado_Fecha_Ingreso DATETIME2(6),
    Empleado_Fecha_Nac     DATETIME2(6),
    Empleado_Localidad_Id  INT,
    Empleado_Puesto        INT,
    FOREIGN KEY (Empleado_Nro_Local)    REFERENCES LAS_DIVINAS.Local(Local_Nro),
    FOREIGN KEY (Empleado_Localidad_Id) REFERENCES LAS_DIVINAS.Localidad(Localidad_Id),
    FOREIGN KEY (Empleado_Puesto)       REFERENCES LAS_DIVINAS.Puesto(Puesto_Id)
);
GO

-- Cliente: realiza ventas, alquileres y reparaciones
CREATE TABLE LAS_DIVINAS.Cliente (
    Cliente_Nro       INT IDENTITY(1,1) PRIMARY KEY,
    Cliente_Nombre    VARCHAR(255) NOT NULL,
    Cliente_Apellido  VARCHAR(255) NOT NULL,
    Cliente_Dni       VARCHAR(255) NOT NULL,
    Cliente_Fecha_Nac DATETIME2(6),
    Cliente_Telefono  VARCHAR(255),
    Cliente_Email     VARCHAR(255),
    Cliente_Direccion VARCHAR(255),
    Cliente_Localidad INT,
    FOREIGN KEY (Cliente_Localidad) REFERENCES LAS_DIVINAS.Localidad(Localidad_Id)
);
GO

-- Proveedor: identificado por su CUIT
CREATE TABLE LAS_DIVINAS.Proveedor (
    Proveedor_Cuit         VARCHAR(255) PRIMARY KEY,
    Proveedor_Razon_Social VARCHAR(255),
    Proveedor_Direccion    VARCHAR(255),
    Proveedor_Email        VARCHAR(255),
    Proveedor_Telefono     VARCHAR(255),
    Proveedor_Localidad    INT,
    CONSTRAINT FK_Proveedor_Localidad FOREIGN KEY (Proveedor_Localidad) REFERENCES LAS_DIVINAS.Localidad(Localidad_Id)
);
GO

-- Forma de pago usada en ventas y alquileres
CREATE TABLE LAS_DIVINAS.Forma_Pago (
    Forma_Pago_Id          INT IDENTITY(1,1) PRIMARY KEY,
    Forma_Pago_Descripcion VARCHAR(255) NOT NULL UNIQUE
);
GO

-- 1.3) Catalogo de Productos: Marca, Categoria_Bicileta, Modelo_Bicicleta, Tipo_Producto, Producto, Bicicleta_Venta, Categoria_Accesorio, Accesorio
 
-- Marca de bicicletas y accesorios, identificada por su nombre
CREATE TABLE LAS_DIVINAS.Marca (
    Marca_Nombre          VARCHAR(255) PRIMARY KEY
);
GO

-- Categoría de bicicleta
CREATE TABLE LAS_DIVINAS.Categoria_Bicicleta (
    Categoria_Bicicleta_Id          INT IDENTITY(1,1) PRIMARY KEY,
    Categoria_Bicicleta_Descripcion VARCHAR(255) NOT NULL UNIQUE
);
GO

-- Modelo de bicicleta: compartido por bicis de venta, de alquiler y de reparación
CREATE TABLE LAS_DIVINAS.Modelo_Bicicleta (
    Modelo_Bicicleta_Nro       INT IDENTITY(1,1) PRIMARY KEY,
    Modelo_Bicicleta_Modelo    VARCHAR(255) NOT NULL,
    Modelo_Bicicleta_Color     VARCHAR(255),
    Modelo_Bicicleta_Cuadro    VARCHAR(255),
    Modelo_Bicicleta_Rodado    VARCHAR(255),
    Modelo_Bicicleta_Categoria_Bicicleta INT,
    Modelo_Bicicleta_Marca     VARCHAR(255),
    FOREIGN KEY (Modelo_Bicicleta_Categoria_Bicicleta) REFERENCES LAS_DIVINAS.Categoria_Bicicleta(Categoria_Bicicleta_Id),
    FOREIGN KEY (Modelo_Bicicleta_Marca)               REFERENCES LAS_DIVINAS.Marca(Marca_Nombre)
);
GO

-- Tipo de producto (bicicleta o accesorio)
CREATE TABLE LAS_DIVINAS.Tipo_Producto (
    Tipo_Producto_Nro         INT IDENTITY(1,1) PRIMARY KEY,
    Tipo_Producto_Descripcion VARCHAR(255) NOT NULL UNIQUE
);
GO

-- Producto del catálogo
CREATE TABLE LAS_DIVINAS.Producto (
    Producto_Cod               VARCHAR(255) PRIMARY KEY,
    Producto_Nombre            VARCHAR(255),
    Producto_Descripcion       VARCHAR(255), 
    Producto_Precio            NUMERIC(38,2),
    Producto_Nro_Tipo_Producto INT,
    CONSTRAINT CK_Producto_Precio CHECK (Producto_Precio >= 0),
    FOREIGN KEY (Producto_Nro_Tipo_Producto) REFERENCES LAS_DIVINAS.Tipo_Producto(Tipo_Producto_Nro)
);
GO

-- Bicicleta en venta (subtipo de Producto)
CREATE TABLE LAS_DIVINAS.Bicicleta_Venta (
    Bicicleta_Venta_Nro_Bicicleta  VARCHAR(255) PRIMARY KEY,
    Bicicleta_Venta_Meses_Garantia INT,
    Bicicleta_Venta_Modelo         INT,
    FOREIGN KEY (Bicicleta_Venta_Nro_Bicicleta) REFERENCES LAS_DIVINAS.Producto(Producto_Cod),
    FOREIGN KEY (Bicicleta_Venta_Modelo)        REFERENCES LAS_DIVINAS.Modelo_Bicicleta(Modelo_Bicicleta_Nro)
);
GO

-- Categoría de accesorio
CREATE TABLE LAS_DIVINAS.Categoria_Accesorio (
    Categoria_Accesorio_Id          INT IDENTITY(1,1) PRIMARY KEY,
    Categoria_Accesorio_Descripcion VARCHAR(255) NOT NULL UNIQUE
);
GO

-- Accesorio (subtipo de Producto)
CREATE TABLE LAS_DIVINAS.Accesorio (
    Accesorio_Nro                    VARCHAR(255) PRIMARY KEY,
    Accesorio_Color                  VARCHAR(255),
    Accesorio_Talle                  VARCHAR(255),
    Accesorio_Id_Categoria_Accesorio INT,
    Accesorio_Marca_Accesorio     VARCHAR(255),
    FOREIGN KEY (Accesorio_Nro)                    REFERENCES LAS_DIVINAS.Producto(Producto_Cod),
    FOREIGN KEY (Accesorio_Id_Categoria_Accesorio) REFERENCES LAS_DIVINAS.Categoria_Accesorio(Categoria_Accesorio_Id),
    FOREIGN KEY (Accesorio_Marca_Accesorio)     REFERENCES LAS_DIVINAS.Marca(Marca_Nombre)
);
GO

-- 1.4) Ventas: Venta, Item_Venta

-- Venta: cabecera con local, cliente, empleado, forma de pago y total
CREATE TABLE LAS_DIVINAS.Venta (
    Venta_Nro          INT PRIMARY KEY,
    Venta_Nro_Local    INT,
    Venta_Nro_Cliente  INT,
    Venta_Nro_Empleado INT,
    Venta_Fecha_Hora   DATETIME2(6),
    Venta_Forma_Pago   INT,
    Venta_Total        NUMERIC(38,2),
    CONSTRAINT CK_Venta_Total CHECK (Venta_Total >= 0),
    FOREIGN KEY (Venta_Nro_Local)    REFERENCES LAS_DIVINAS.Local(Local_Nro),
    FOREIGN KEY (Venta_Nro_Cliente)  REFERENCES LAS_DIVINAS.Cliente(Cliente_Nro),
    FOREIGN KEY (Venta_Nro_Empleado) REFERENCES LAS_DIVINAS.Empleado(Empleado_Nro),
    FOREIGN KEY (Venta_Forma_Pago)   REFERENCES LAS_DIVINAS.Forma_Pago(Forma_Pago_Id)
);
GO

-- Ítem de venta: cada producto vendido dentro de una venta
CREATE TABLE LAS_DIVINAS.Item_Venta (
    Venta_Nro                     INT,
    Producto_Codigo               VARCHAR(255),
    Detalle_Venta_Cantidad        INT,
    Detalle_Venta_Precio_Unitario NUMERIC(38,2),
    Detalle_Venta_Subtotal        NUMERIC(38,2),
    CONSTRAINT CK_Item_Venta_Cantidad CHECK (Detalle_Venta_Cantidad > 0),
    PRIMARY KEY (Venta_Nro, Producto_Codigo),
    FOREIGN KEY (Venta_Nro)       REFERENCES LAS_DIVINAS.Venta(Venta_Nro),
    FOREIGN KEY (Producto_Codigo) REFERENCES LAS_DIVINAS.Producto(Producto_Cod)
);
GO

-- 1.5) Compras: Compra, Detalle_Compra

-- Compra: cabecera con proveedor, empleado, local y total
CREATE TABLE LAS_DIVINAS.Compra (
    Compra_Nro           INT PRIMARY KEY,
    Compra_Nro_Proveedor VARCHAR(255),
    Compra_Nro_Empleado  INT,
    Compra_Nro_Local     INT,
    Compra_Fecha         DATETIME2(6),
    Compra_Total         NUMERIC(38,2),
    CONSTRAINT CK_Compra_Total CHECK (Compra_Total >= 0),
    FOREIGN KEY (Compra_Nro_Proveedor) REFERENCES LAS_DIVINAS.Proveedor(Proveedor_Cuit),
    FOREIGN KEY (Compra_Nro_Empleado)  REFERENCES LAS_DIVINAS.Empleado(Empleado_Nro),
    FOREIGN KEY (Compra_Nro_Local)     REFERENCES LAS_DIVINAS.Local(Local_Nro)
);
GO

-- Detalle de compra: cada producto comprado, con su precio de costo
CREATE TABLE LAS_DIVINAS.Detalle_Compra (
    Detalle_Compra_Nro_Compra       INT,
    Detalle_Compra_Cod_Producto     VARCHAR(255),
    Detalle_Compra_Cantidad         INT,
    Detalle_Compra_Precio_Unitario  NUMERIC(38,2),
    Detalle_Compra_Subtotal         NUMERIC(38,2),
    CONSTRAINT CK_Detalle_Compra_Cantidad CHECK (Detalle_Compra_Cantidad > 0),
    PRIMARY KEY (Detalle_Compra_Nro_Compra, Detalle_Compra_Cod_Producto),
    FOREIGN KEY (Detalle_Compra_Nro_Compra)   REFERENCES LAS_DIVINAS.Compra(Compra_Nro),
    FOREIGN KEY (Detalle_Compra_Cod_Producto) REFERENCES LAS_DIVINAS.Producto(Producto_Cod)
);
GO

-- 1.6) Alquileres: (Estado_Alquiler_Bicicleta, Bicicleta_Alquiler, Estado_Alquiler, Alquiler)

-- Estado de la bici de flota (disponible, alquilada, de baja)
CREATE TABLE LAS_DIVINAS.Estado_Alquiler_Bicicleta (
    Estado_Alquiler_Bicicleta VARCHAR(255) PRIMARY KEY
);
GO

-- Bicicleta de la flota de alquiler, identificada por su número de serie
CREATE TABLE LAS_DIVINAS.Bicicleta_Alquiler (
    Bicicleta_Alquiler_Nro_Serie                 VARCHAR(255) PRIMARY KEY,
    Bicicleta_Alquiler_Precio_Por_Dia            NUMERIC(38,2),
    Bicicleta_Alquiler_Precio_Por_Hora           NUMERIC(38,2),
    Bicicleta_Alquiler_Estado_Alquiler_Bicicleta VARCHAR(255),
    Bicicleta_Alquiler_Modelo_Bicicleta          INT,
    Bicicleta_Alquiler_Nro_Local                 INT,
    CONSTRAINT CK_Bicicleta_Alquiler_Precios CHECK (Bicicleta_Alquiler_Precio_Por_Dia >= 0 AND Bicicleta_Alquiler_Precio_Por_Hora >= 0),
    FOREIGN KEY (Bicicleta_Alquiler_Estado_Alquiler_Bicicleta) REFERENCES LAS_DIVINAS.Estado_Alquiler_Bicicleta(Estado_Alquiler_Bicicleta),
    FOREIGN KEY (Bicicleta_Alquiler_Modelo_Bicicleta)             REFERENCES LAS_DIVINAS.Modelo_Bicicleta(Modelo_Bicicleta_Nro),
    FOREIGN KEY (Bicicleta_Alquiler_Nro_Local)                    REFERENCES LAS_DIVINAS.Local(Local_Nro)
);
GO

-- Estado del alquiler (reservado, en curso, devuelto, vencido)
CREATE TABLE LAS_DIVINAS.Estado_Alquiler (
    Estado_Alquiler VARCHAR(255) PRIMARY KEY
);
GO

-- Alquiler: Fecha_Fin es la devolución pactada y Fecha_Devolucion la real
CREATE TABLE LAS_DIVINAS.Alquiler (
    Alquiler_Nro                    INT PRIMARY KEY,
    Alquiler_Nro_Cliente            INT,
    Alquiler_Nro_Empleado           INT,
    Alquiler_Nro_Bicicleta_Alquiler VARCHAR(255),
    Alquiler_Nro_Local              INT,
    Alquiler_Fecha_Inicio           DATETIME2(6),
    Alquiler_Fecha_Fin              DATETIME2(6),
    Alquiler_Fecha_Devolucion       DATETIME2(6),
    Alquiler_Estado_Alquiler        VARCHAR(255),
    Alquiler_Forma_Pago_Id          INT,
    Alquiler_Importe_Total          NUMERIC(38,2),
    CONSTRAINT CK_Alquiler_Fechas CHECK (Alquiler_Fecha_Fin >= Alquiler_Fecha_Inicio AND (Alquiler_Fecha_Devolucion IS NULL OR Alquiler_Fecha_Devolucion >= Alquiler_Fecha_Inicio)),
    FOREIGN KEY (Alquiler_Nro_Cliente)            REFERENCES LAS_DIVINAS.Cliente(Cliente_Nro),
    FOREIGN KEY (Alquiler_Nro_Empleado)           REFERENCES LAS_DIVINAS.Empleado(Empleado_Nro),
    FOREIGN KEY (Alquiler_Nro_Bicicleta_Alquiler) REFERENCES LAS_DIVINAS.Bicicleta_Alquiler(Bicicleta_Alquiler_Nro_Serie),
    FOREIGN KEY (Alquiler_Nro_Local)              REFERENCES LAS_DIVINAS.Local(Local_Nro),
    FOREIGN KEY (Alquiler_Estado_Alquiler)     REFERENCES LAS_DIVINAS.Estado_Alquiler(Estado_Alquiler),
    FOREIGN KEY (Alquiler_Forma_Pago_Id)          REFERENCES LAS_DIVINAS.Forma_Pago(Forma_Pago_Id)
);
GO

-- 1.7) Reparaciones: Estado_Reparacion, Reparacion, Categoria_Repuesto, Repuesto, Detalle_Reparacion

-- Estado de la reparación (presupuestada, en proceso, lista, entregada)
CREATE TABLE LAS_DIVINAS.Estado_Reparacion (
    Estado_Reparacion VARCHAR(255) PRIMARY KEY
);
GO

-- Reparación: bici del cliente (modelo y nro de serie), fechas, diagnóstico y precios
CREATE TABLE LAS_DIVINAS.Reparacion (
    Reparacion_Nro                      INT PRIMARY KEY,
    Reparacion_Nro_Cliente              INT,
    Reparacion_Nro_Empleado             INT,
    Reparacion_Nro_Bicicleta            INT,
    Reparacion_Nro_Serie_Bicicleta      VARCHAR(255),
    Reparacion_Nro_Local                INT,
    Reparacion_Fecha_Ingreso            DATETIME2(6),
    Reparacion_Fecha_Entrega_Estimada   DATETIME2(6),
    Reparacion_Fecha_Entrega_Real       DATETIME2(6),
    Reparacion_Diagnostico              VARCHAR(255),
    Reparacion_Estado_Reparacion        VARCHAR(255),
    Reparacion_Precio_Mano_Obra         NUMERIC(38,2),
    Reparacion_Precio_Repuestos         NUMERIC(38,2),
    Reparacion_Precio_Total_Reparacion NUMERIC(38,2),
    CONSTRAINT CK_Reparacion_Fechas CHECK (Reparacion_Fecha_Entrega_Estimada >= Reparacion_Fecha_Ingreso AND (Reparacion_Fecha_Entrega_Real IS NULL OR Reparacion_Fecha_Entrega_Real >= Reparacion_Fecha_Ingreso)),
    FOREIGN KEY (Reparacion_Nro_Cliente)       REFERENCES LAS_DIVINAS.Cliente(Cliente_Nro),
    FOREIGN KEY (Reparacion_Nro_Empleado)      REFERENCES LAS_DIVINAS.Empleado(Empleado_Nro),
    FOREIGN KEY (Reparacion_Nro_Bicicleta)     REFERENCES LAS_DIVINAS.Modelo_Bicicleta(Modelo_Bicicleta_Nro),
    FOREIGN KEY (Reparacion_Nro_Local)         REFERENCES LAS_DIVINAS.Local(Local_Nro),
    FOREIGN KEY (Reparacion_Estado_Reparacion) REFERENCES LAS_DIVINAS.Estado_Reparacion(Estado_Reparacion)
);
GO

-- Categoría de repuesto
CREATE TABLE LAS_DIVINAS.Categoria_Repuesto (
    Categoria_Repuesto_Id          INT IDENTITY(1,1) PRIMARY KEY,
    Categoria_Repuesto_Descripcion VARCHAR(255) NOT NULL UNIQUE
);
GO

-- Repuesto del taller
CREATE TABLE LAS_DIVINAS.Repuesto (
    Repuesto_Cod                   VARCHAR(255) PRIMARY KEY,
    Repuesto_Descripcion           VARCHAR(255),
    Repuesto_Precio                NUMERIC(38,2),
    Repuesto_Categoria_Repuesto_Id INT,
    Repuesto_Compatibilidad        VARCHAR(255),
    FOREIGN KEY (Repuesto_Categoria_Repuesto_Id) REFERENCES LAS_DIVINAS.Categoria_Repuesto(Categoria_Repuesto_Id)
);
GO

-- Detalle de reparación: repuestos usados en cada reparación
CREATE TABLE LAS_DIVINAS.Detalle_Reparacion (
    Detalle_Reparacion_Nro_Reparacion  INT,
    Detalle_Reparacion_Cod_Repuesto    VARCHAR(255),
    Detalle_Reparacion_Cantidad        INT,
    Detalle_Reparacion_Precio_Unitario NUMERIC(38,2),
    Detalle_Reparacion_Subtotal        NUMERIC(38,2),
    CONSTRAINT CK_Detalle_Reparacion_Cantidad CHECK (Detalle_Reparacion_Cantidad > 0),
    PRIMARY KEY (Detalle_Reparacion_Nro_Reparacion, Detalle_Reparacion_Cod_Repuesto),
    FOREIGN KEY (Detalle_Reparacion_Nro_Reparacion) REFERENCES LAS_DIVINAS.Reparacion(Reparacion_Nro),
    FOREIGN KEY (Detalle_Reparacion_Cod_Repuesto)   REFERENCES LAS_DIVINAS.Repuesto(Repuesto_Cod)
);
GO

-- 2) Creación de Indices

-- Búsqueda de clientes por DNI + nombre + apellido (la usan los JOIN de la migración)
CREATE INDEX I_Cliente_Natural           
ON LAS_DIVINAS.Cliente  
(Cliente_Dni, Cliente_Nombre, Cliente_Apellido);

-- Búsqueda de empleados por DNI + nombre + apellido + local
CREATE INDEX I_Empleado_Natural          
ON LAS_DIVINAS.Empleado 
(Empleado_Dni, Empleado_Nombre, Empleado_Apellido, Empleado_Nro_Local);

-- Búsqueda de modelos de bicicleta por sus atributos principales
CREATE INDEX I_Modelo_Bicicleta_Natural  
ON LAS_DIVINAS.Modelo_Bicicleta (Modelo_Bicicleta_Modelo, Modelo_Bicicleta_Marca, Modelo_Bicicleta_Categoria_Bicicleta);

-- Consultas de ventas por local y fecha
CREATE INDEX I_Venta_Local_Fecha         
ON LAS_DIVINAS.Venta (Venta_Nro_Local, Venta_Fecha_Hora);

-- Consultas de compras por local y fecha
CREATE INDEX I_Compra_Local_Fecha        
ON LAS_DIVINAS.Compra (Compra_Nro_Local, Compra_Fecha);

-- Consultas de alquileres de una misma bicicleta por fecha
CREATE INDEX I_Alquiler_Bicicleta        
ON LAS_DIVINAS.Alquiler (Alquiler_Nro_Bicicleta_Alquiler, Alquiler_Fecha_Inicio);

-- Consultas de alquileres por local y fecha
CREATE INDEX I_Alquiler_Local_Fecha      
ON LAS_DIVINAS.Alquiler (Alquiler_Nro_Local, Alquiler_Fecha_Inicio);

-- Consultas de reparaciones por local y fecha de ingreso
CREATE INDEX I_Reparacion_Local_Fecha    
ON LAS_DIVINAS.Reparacion (Reparacion_Nro_Local, Reparacion_Fecha_Ingreso);

GO

-- 3) Creación de Stored Procedures

-- Migra las provincias de locales, clientes, empleados y proveedores (UNION elimina repetidas)
CREATE PROCEDURE LAS_DIVINAS.migrar_provincia AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Provincia (Provincia_Nombre)
    SELECT p.provincia
    FROM (
        SELECT m.Local_Provincia AS provincia FROM gd_esquema.Maestra m
        UNION
        SELECT m.Cliente_Provincia AS provincia FROM gd_esquema.Maestra m
        UNION
        SELECT m.Empleado_Provincia AS provincia FROM gd_esquema.Maestra m
        UNION
        SELECT m.Proveedor_Provincia AS provincia FROM gd_esquema.Maestra m
    ) p
    WHERE p.provincia IS NOT NULL
 
END;
GO
 
-- Migra las localidades (par localidad + provincia) de locales, clientes, empleados y proveedores
CREATE PROCEDURE LAS_DIVINAS.migrar_localidad AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Localidad (Localidad_Nombre, Localidad_Provincia)
    SELECT l.localidad, l.provincia
    FROM (
        SELECT m.Local_Localidad AS localidad, m.Local_Provincia AS provincia FROM gd_esquema.Maestra m
        UNION
        SELECT m.Cliente_Localidad AS localidad, m.Cliente_Provincia AS provincia FROM gd_esquema.Maestra m
        UNION
        SELECT m.Empleado_Localidad AS localidad, m.Empleado_Provincia AS provincia FROM gd_esquema.Maestra m
        UNION
        SELECT m.Proveedor_Localidad AS localidad, m.Proveedor_Provincia AS provincia FROM gd_esquema.Maestra m
    ) l
    WHERE l.localidad IS NOT NULL AND l.provincia IS NOT NULL
 
END;
GO
 
-- Migra los locales con sus datos de contacto y su localidad
CREATE PROCEDURE LAS_DIVINAS.migrar_local AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Local (Local_Nombre, Local_Direccion, Local_Email, Local_Telefono, Local_Localidad)
    SELECT DISTINCT
    m.Local_Nombre_Local AS nombre,
    m.Local_Direccion_Local AS direccion,
    m.Local_Email_Local AS email,
    m.Local_Telefono_Local AS telefono,
    l.Localidad_Id AS localidad
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Localidad l ON l.Localidad_Nombre = m.Local_Localidad AND l.Localidad_Provincia = m.Local_Provincia
    WHERE m.Local_Nombre_Local IS NOT NULL
 
END;
GO
 
-- Migra los puestos de los empleados
CREATE PROCEDURE LAS_DIVINAS.migrar_puesto AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Puesto (Puesto_Nombre)
    SELECT DISTINCT m.Empleado_Puesto_Empleado
    FROM gd_esquema.Maestra m
    WHERE m.Empleado_Puesto_Empleado IS NOT NULL
 
END;
GO
 
-- Migra los empleados; su local es el de sus ventas, compras y reparaciones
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
 
    SELECT DISTINCT
        lo.Local_Nro AS local,
        m.Empleado_Dni_Empleado AS dni,
        m.Empleado_Nombre_Empleado AS nombre,
        m.Empleado_Apellido_Empleado AS apellido,
        m.Empleado_Domicilio_Empleado AS domicilio,
        m.Empleado_Email_Empleado AS email,
        m.Empleado_Telefono_Empleado AS telefono,
        m.Empleado_Fecha_Ingreso_Empleado AS fecha_ingreso,
        m.Empleado_Fecha_Nac_Empleado AS fecha_nac,
        l.Localidad_Id AS localidad,
        p.Puesto_Id AS puesto
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Localidad l ON l.Localidad_Nombre = m.Empleado_Localidad AND l.Localidad_Provincia = m.Empleado_Provincia
    JOIN LAS_DIVINAS.Puesto p ON p.Puesto_Nombre = m.Empleado_Puesto_Empleado
    WHERE m.Empleado_Dni_Empleado IS NOT NULL
      AND m.Alquiler_Nro_Alquiler IS NULL
 
END;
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
 
    SELECT DISTINCT
        m.Cliente_Nombre_Cliente AS nombre,
        m.Cliente_Apellido_Cliente AS apellido,
        m.Cliente_Dni_Cliente AS dni,
        m.Cliente_Fecha_Nacimiento_Cliente AS fecha_nac,
        m.Cliente_Telefono_Cliente AS telefono,
        m.Cliente_Email_Cliente AS email,
        m.Cliente_Direccion_Cliente AS direccion,
        l.Localidad_Id AS localidad
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Localidad l ON l.Localidad_Nombre = m.Cliente_Localidad AND l.Localidad_Provincia = m.Cliente_Provincia
    WHERE m.Cliente_Dni_Cliente IS NOT NULL
 
END;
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
        m.Proveedor_Cuit_Proveedor AS cuit,
        m.Proveedor_Razon_Social_Proveedor AS razon_social,
        m.Proveedor_Direccion_Proveedor AS direccion,
        m.Proveedor_Email_Proveedor AS email,
        m.Proveedor_Telefono_Proveedor AS telefono,
        l.Localidad_Id AS localidad
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Localidad l ON l.Localidad_Nombre = m.Proveedor_Localidad AND l.Localidad_Provincia = m.Proveedor_Provincia
    WHERE m.Proveedor_Cuit_Proveedor IS NOT NULL
 
END;
GO
 
-- Migra las formas de pago usadas en ventas y alquileres
CREATE PROCEDURE LAS_DIVINAS.migrar_forma_pago AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Forma_Pago (Forma_Pago_Descripcion)
    SELECT DISTINCT m.Forma_Pago_Forma_Pago
    FROM gd_esquema.Maestra m
    WHERE m.Forma_Pago_Forma_Pago IS NOT NULL
 
END;
GO
 
-- Migra las marcas de bicicletas y accesorios
CREATE PROCEDURE LAS_DIVINAS.migrar_marca AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Marca (Marca_Nombre)
    SELECT DISTINCT m.Marca_Marca
    FROM gd_esquema.Maestra m
    WHERE m.Marca_Marca IS NOT NULL
 
END;
GO
 
-- Migra las categorías de bicicleta
CREATE PROCEDURE LAS_DIVINAS.migrar_categoria_bicicleta AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Categoria_Bicicleta (Categoria_Bicicleta_Descripcion)
    SELECT DISTINCT m.Categoria_Bicicleta_Categoria_Bicicleta
    FROM gd_esquema.Maestra m
    WHERE m.Categoria_Bicicleta_Categoria_Bicicleta IS NOT NULL
 
END;
GO
 
-- Migra los modelos de bicicleta presentes en ventas, alquileres y reparaciones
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
 
    SELECT DISTINCT
        m.Modelo_Bicicleta_Modelo_Bicicleta AS modelo,
        m.Modelo_Bicicleta_Color_Modelo_Bicicleta AS color,
        m.Modelo_Bicicleta_Cuadro_Modelo_Bicicleta AS cuadro,
        m.Modelo_Bicicleta_Rodado_Modelo_Bicicleta AS rodado,
        c.Categoria_Bicicleta_Id AS categoria,
        m.Marca_Marca AS marca
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Categoria_Bicicleta c ON c.Categoria_Bicicleta_Descripcion = m.Categoria_Bicicleta_Categoria_Bicicleta
    WHERE m.Modelo_Bicicleta_Modelo_Bicicleta IS NOT NULL
 
END;
GO
 
-- Migra los tipos de producto (bicicleta / accesorio)
CREATE PROCEDURE LAS_DIVINAS.migrar_tipo_producto AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Tipo_Producto (Tipo_Producto_Descripcion)
    SELECT DISTINCT m.Tipo_Producto_Tipo_Producto
    FROM gd_esquema.Maestra m
    WHERE m.Tipo_Producto_Tipo_Producto IS NOT NULL
 
END;
GO
 
-- Migra los productos del catálogo (aparecen en ventas y compras)
CREATE PROCEDURE LAS_DIVINAS.migrar_producto AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Producto (
        Producto_Cod,
        Producto_Nombre,
        Producto_Descripcion,
        Producto_Precio,
        Producto_Nro_Tipo_Producto
    )
 
    SELECT DISTINCT
        m.Producto_Cod_Producto AS codigo,
        m.Producto_Nombre_Producto AS nombre,
        m.Producto_Descripcion_Producto AS descripcion,
        m.Producto_Precio_Venta_Producto AS precio,
        t.Tipo_Producto_Nro AS tipo
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Tipo_Producto t ON t.Tipo_Producto_Descripcion = m.Tipo_Producto_Tipo_Producto
    WHERE m.Producto_Cod_Producto IS NOT NULL
 
END;
GO
 
-- Migra las bicicletas en venta: productos que traen datos de modelo de bicicleta
CREATE PROCEDURE LAS_DIVINAS.migrar_bicicleta_venta AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Bicicleta_Venta (
        Bicicleta_Venta_Nro_Bicicleta,
        Bicicleta_Venta_Meses_Garantia,
        Bicicleta_Venta_Modelo
    )
 
    SELECT DISTINCT
        p.Producto_Cod AS codigo,
        m.Bicicleta_Venta_Meses_Garantia_Bici_Venta AS meses_garantia,
        mb.Modelo_Bicicleta_Nro AS modelo
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Producto p ON p.Producto_Cod = m.Producto_Cod_Producto
    JOIN LAS_DIVINAS.Categoria_Bicicleta c ON c.Categoria_Bicicleta_Descripcion = m.Categoria_Bicicleta_Categoria_Bicicleta
    JOIN LAS_DIVINAS.Modelo_Bicicleta mb ON mb.Modelo_Bicicleta_Modelo = m.Modelo_Bicicleta_Modelo_Bicicleta
                                        AND mb.Modelo_Bicicleta_Color = m.Modelo_Bicicleta_Color_Modelo_Bicicleta
                                        AND mb.Modelo_Bicicleta_Cuadro = m.Modelo_Bicicleta_Cuadro_Modelo_Bicicleta
                                        AND mb.Modelo_Bicicleta_Rodado = m.Modelo_Bicicleta_Rodado_Modelo_Bicicleta
                                        AND mb.Modelo_Bicicleta_Categoria_Bicicleta = c.Categoria_Bicicleta_Id
                                        AND mb.Modelo_Bicicleta_Marca = m.Marca_Marca
 
END;
GO
 
-- Migra las categorías de accesorio
CREATE PROCEDURE LAS_DIVINAS.migrar_categoria_accesorio AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Categoria_Accesorio (Categoria_Accesorio_Descripcion)
    SELECT DISTINCT m.Categoria_Accesorios_Categoria_Accesorio
    FROM gd_esquema.Maestra m
    WHERE m.Categoria_Accesorios_Categoria_Accesorio IS NOT NULL
 
END;
GO
 
-- Migra los accesorios: productos que traen categoría de accesorio
CREATE PROCEDURE LAS_DIVINAS.migrar_accesorio AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Accesorio (
        Accesorio_Nro,
        Accesorio_Color,
        Accesorio_Talle,
        Accesorio_Id_Categoria_Accesorio,
        Accesorio_Marca_Accesorio
    )
 
    SELECT DISTINCT
        p.Producto_Cod AS codigo,
        m.Accesorio_Color_Accesorio AS color,
        m.Accesorio_Talle_Accesorio AS talle,
        c.Categoria_Accesorio_Id AS categoria,
        m.Marca_Marca AS marca
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Producto p ON p.Producto_Cod = m.Producto_Cod_Producto
    JOIN LAS_DIVINAS.Categoria_Accesorio c ON c.Categoria_Accesorio_Descripcion = m.Categoria_Accesorios_Categoria_Accesorio
 
END;
GO
 
-- Migra las cabeceras de venta vinculando local, cliente, empleado y forma de pago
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
 
    SELECT DISTINCT
        m.Venta_Nro_Venta AS nro,
        lo.Local_Nro AS local,
        c.Cliente_Nro AS cliente,
        e.Empleado_Nro AS empleado,
        m.Venta_Fecha_Hora_Venta AS fecha_hora,
        fp.Forma_Pago_Id AS forma_pago,
        m.Venta_Total_Venta AS total
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Cliente c ON c.Cliente_Dni = m.Cliente_Dni_Cliente AND c.Cliente_Nombre = m.Cliente_Nombre_Cliente AND c.Cliente_Apellido = m.Cliente_Apellido_Cliente
    JOIN LAS_DIVINAS.Empleado e ON e.Empleado_Dni = m.Empleado_Dni_Empleado AND e.Empleado_Nombre = m.Empleado_Nombre_Empleado AND e.Empleado_Apellido = m.Empleado_Apellido_Empleado AND e.Empleado_Nro_Local = lo.Local_Nro
    JOIN LAS_DIVINAS.Forma_Pago fp ON fp.Forma_Pago_Descripcion = m.Forma_Pago_Forma_Pago
    WHERE m.Venta_Nro_Venta IS NOT NULL
 
END;
GO
 
-- Migra los productos vendidos en cada venta con cantidad, precio y subtotal
CREATE PROCEDURE LAS_DIVINAS.migrar_item_venta AS
BEGIN

    INSERT INTO LAS_DIVINAS.Item_Venta (
        Venta_Nro,
        Producto_Codigo,
        Detalle_Venta_Cantidad,
        Detalle_Venta_Precio_Unitario,
        Detalle_Venta_Subtotal
    )

    SELECT
        v.Venta_Nro AS venta,
        p.Producto_Cod AS producto,
        SUM(m.Detalle_Venta_Cantidad_Prod_Venta) AS cantidad,
        MAX(m.Detalle_Venta_Precio_Unitario_Prod_Venta) AS precio_unitario,
        SUM(m.Detalle_Venta_Subtotal_Prod_Venta) AS subtotal
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Venta v ON v.Venta_Nro = m.Venta_Nro_Venta
    JOIN LAS_DIVINAS.Producto p ON p.Producto_Cod = m.Producto_Cod_Producto
    GROUP BY v.Venta_Nro, p.Producto_Cod

END;
GO 
-- Migra las cabeceras de compra vinculando proveedor, empleado y local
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
 
    SELECT DISTINCT
        m.Compra_Nro_Compra AS nro,
        pr.Proveedor_Cuit AS proveedor,
        e.Empleado_Nro AS empleado,
        lo.Local_Nro AS local,
        m.Compra_Fecha_Compra AS fecha,
        m.Compra_Total_Compra AS total
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Proveedor pr ON pr.Proveedor_Cuit = m.Proveedor_Cuit_Proveedor
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Empleado e ON e.Empleado_Dni = m.Empleado_Dni_Empleado AND e.Empleado_Nombre = m.Empleado_Nombre_Empleado AND e.Empleado_Apellido = m.Empleado_Apellido_Empleado AND e.Empleado_Nro_Local = lo.Local_Nro
    WHERE m.Compra_Nro_Compra IS NOT NULL
 
END;
GO
 
-- Migra los productos de cada compra; el subtotal se calcula (cantidad * precio) porque la Maestra no lo trae
CREATE PROCEDURE LAS_DIVINAS.migrar_detalle_compra AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Detalle_Compra (
        Detalle_Compra_Nro_Compra,
        Detalle_Compra_Cod_Producto,
        Detalle_Compra_Cantidad,
        Detalle_Compra_Precio_Unitario,
        Detalle_Compra_Subtotal
    )
 
    SELECT DISTINCT
        c.Compra_Nro AS compra,
        p.Producto_Cod AS producto,
        m.Detalle_Compra_Cantidad_Prod_Compra AS cantidad,
        m.Detalle_Compra_Precio_Unitario_Prod_Compra AS precio_unitario,
        m.Detalle_Compra_Cantidad_Prod_Compra * m.Detalle_Compra_Precio_Unitario_Prod_Compra AS subtotal
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Compra c ON c.Compra_Nro = m.Compra_Nro_Compra
    JOIN LAS_DIVINAS.Producto p ON p.Producto_Cod = m.Producto_Cod_Producto
 
END;
GO
 
-- Migra los estados posibles de las bicicletas de flota
CREATE PROCEDURE LAS_DIVINAS.migrar_estado_alquiler_bicicleta AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Estado_Alquiler_Bicicleta (Estado_Alquiler_Bicicleta)
    SELECT DISTINCT m.Estado_Bici_Alquiler_Estado_Bici_Alquiler
    FROM gd_esquema.Maestra m
    WHERE m.Estado_Bici_Alquiler_Estado_Bici_Alquiler IS NOT NULL
 
END;
GO
 
-- Migra las bicicletas de la flota de alquiler con sus precios, estado, modelo y local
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
 
    SELECT DISTINCT
        m.Bicicleta_Alquiler_Nro_Serie_Bici_Alquiler AS nro_serie,
        m.Bicicleta_Alquiler_Precio_Bici_Alquiler_Dia AS precio_dia,
        m.Bicicleta_Alquiler_Precio_Bici_Alquiler_Hora AS precio_hora,
        m.Estado_Bici_Alquiler_Estado_Bici_Alquiler AS estado,
        mb.Modelo_Bicicleta_Nro AS modelo,
        lo.Local_Nro AS local
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Categoria_Bicicleta c ON c.Categoria_Bicicleta_Descripcion = m.Categoria_Bicicleta_Categoria_Bicicleta
    JOIN LAS_DIVINAS.Modelo_Bicicleta mb
        ON mb.Modelo_Bicicleta_Modelo = m.Modelo_Bicicleta_Modelo_Bicicleta
        AND mb.Modelo_Bicicleta_Color = m.Modelo_Bicicleta_Color_Modelo_Bicicleta
        AND mb.Modelo_Bicicleta_Cuadro = m.Modelo_Bicicleta_Cuadro_Modelo_Bicicleta
        AND mb.Modelo_Bicicleta_Rodado = m.Modelo_Bicicleta_Rodado_Modelo_Bicicleta
        AND mb.Modelo_Bicicleta_Categoria_Bicicleta = c.Categoria_Bicicleta_Id
        AND mb.Modelo_Bicicleta_Marca = m.Marca_Marca
    WHERE m.Bicicleta_Alquiler_Nro_Serie_Bici_Alquiler IS NOT NULL
 
END;
GO
 
-- Migra los estados posibles de un alquiler
CREATE PROCEDURE LAS_DIVINAS.migrar_estado_alquiler AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Estado_Alquiler (Estado_Alquiler)
    SELECT DISTINCT m.Estado_Alquiler_Estado_Alquiler
    FROM gd_esquema.Maestra m
    WHERE m.Estado_Alquiler_Estado_Alquiler IS NOT NULL
 
END;
GO
 
-- Migra los alquileres vinculando cliente, empleado, bicicleta, local, estado y forma de pago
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
 
    SELECT DISTINCT
        m.Alquiler_Nro_Alquiler AS nro,
        c.Cliente_Nro AS cliente,
        e.Empleado_Nro AS empleado,
        b.Bicicleta_Alquiler_Nro_Serie AS bicicleta,
        lo.Local_Nro AS local,
        m.Alquiler_Fecha_Inicio_Alquiler AS fecha_inicio,
        m.Alquiler_Fecha_Fin_Pactada_Alquiler AS fecha_fin,
        m.Alquiler_Fecha_Devolucion_Real_Alquiler AS fecha_devolucion,
        ea.Estado_Alquiler AS estado,
        fp.Forma_Pago_Id AS forma_pago,
        m.Alquiler_Importe_Total_Alquiler AS importe_total
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Cliente c ON c.Cliente_Dni = m.Cliente_Dni_Cliente AND c.Cliente_Nombre = m.Cliente_Nombre_Cliente AND c.Cliente_Apellido = m.Cliente_Apellido_Cliente
    JOIN LAS_DIVINAS.Empleado e ON e.Empleado_Dni = m.Empleado_Dni_Empleado AND e.Empleado_Nombre = m.Empleado_Nombre_Empleado AND e.Empleado_Apellido = m.Empleado_Apellido_Empleado
    JOIN LAS_DIVINAS.Bicicleta_Alquiler b ON b.Bicicleta_Alquiler_Nro_Serie = m.Bicicleta_Alquiler_Nro_Serie_Bici_Alquiler
    JOIN LAS_DIVINAS.Estado_Alquiler ea ON ea.Estado_Alquiler = m.Estado_Alquiler_Estado_Alquiler
    JOIN LAS_DIVINAS.Forma_Pago fp ON fp.Forma_Pago_Descripcion = m.Forma_Pago_Forma_Pago
    WHERE m.Alquiler_Nro_Alquiler IS NOT NULL
 
END;
GO
 
-- Migra los estados posibles de una reparación
CREATE PROCEDURE LAS_DIVINAS.migrar_estado_reparacion AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Estado_Reparacion (Estado_Reparacion)
    SELECT DISTINCT m.Estado_Reparacion_Estado_Reparacion
    FROM gd_esquema.Maestra m
    WHERE m.Estado_Reparacion_Estado_Reparacion IS NOT NULL
 
END;
GO
 
-- Migra las reparaciones vinculando cliente, empleado, modelo de bici, local y estado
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
 
    SELECT DISTINCT
        m.Reparacion_Nro_Reparacion AS nro,
        c.Cliente_Nro AS cliente,
        e.Empleado_Nro AS empleado,
        mb.Modelo_Bicicleta_Nro AS modelo,
        m.Reparacion_Numero_Serie_Bici_Reparacion AS nro_serie,
        lo.Local_Nro AS local,
        m.Reparacion_Fecha_Ingreso_Reparacion AS fecha_ingreso,
        m.Reparacion_Fecha_Entrega_Estimada_Reparacion AS fecha_entrega_estimada,
        m.Reparacion_Fecha_Entrega_Real_Reparacion AS fecha_entrega_real,
        m.Reparacion_Diagnostico_Reparacion AS diagnostico,
        er.Estado_Reparacion AS estado,
        m.Reparacion_Precio_Mano_Obra_Reparacion AS precio_mano_obra,
        m.Reparacion_Precio_Repuestos_Reparacion AS precio_repuestos,
        m.Reparacion_Precio_Total_Reparacion AS precio_total
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Local lo ON lo.Local_Nombre = m.Local_Nombre_Local
    JOIN LAS_DIVINAS.Cliente c ON c.Cliente_Dni = m.Cliente_Dni_Cliente AND c.Cliente_Nombre = m.Cliente_Nombre_Cliente AND c.Cliente_Apellido = m.Cliente_Apellido_Cliente
    JOIN LAS_DIVINAS.Empleado e ON e.Empleado_Dni = m.Empleado_Dni_Empleado AND e.Empleado_Nombre = m.Empleado_Nombre_Empleado AND e.Empleado_Apellido = m.Empleado_Apellido_Empleado AND e.Empleado_Nro_Local = lo.Local_Nro
    JOIN LAS_DIVINAS.Estado_Reparacion er ON er.Estado_Reparacion = m.Estado_Reparacion_Estado_Reparacion
    JOIN LAS_DIVINAS.Categoria_Bicicleta cb ON cb.Categoria_Bicicleta_Descripcion = m.Categoria_Bicicleta_Categoria_Bicicleta
    JOIN LAS_DIVINAS.Modelo_Bicicleta mb
        ON mb.Modelo_Bicicleta_Modelo = m.Modelo_Bicicleta_Modelo_Bicicleta
        AND mb.Modelo_Bicicleta_Color = m.Modelo_Bicicleta_Color_Modelo_Bicicleta
        AND mb.Modelo_Bicicleta_Cuadro = m.Modelo_Bicicleta_Cuadro_Modelo_Bicicleta
        AND mb.Modelo_Bicicleta_Rodado = m.Modelo_Bicicleta_Rodado_Modelo_Bicicleta
        AND mb.Modelo_Bicicleta_Categoria_Bicicleta = cb.Categoria_Bicicleta_Id
        AND mb.Modelo_Bicicleta_Marca = m.Marca_Marca
    WHERE m.Reparacion_Nro_Reparacion IS NOT NULL
 
END;
GO
 
-- Migra las categorías de repuesto
CREATE PROCEDURE LAS_DIVINAS.migrar_categoria_repuesto AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Categoria_Repuesto (Categoria_Repuesto_Descripcion)
    SELECT DISTINCT m.Categoria_Repuestos_Categoria_Respuesto
    FROM gd_esquema.Maestra m
    WHERE m.Categoria_Repuestos_Categoria_Respuesto IS NOT NULL
 
END;
GO
 
-- Migra los repuestos del taller con su precio, categoría y compatibilidad
CREATE PROCEDURE LAS_DIVINAS.migrar_repuesto AS
BEGIN
 
    INSERT INTO LAS_DIVINAS.Repuesto (
        Repuesto_Cod,
        Repuesto_Descripcion,
        Repuesto_Precio,
        Repuesto_Categoria_Repuesto_Id,
        Repuesto_Compatibilidad
    )
 
    SELECT DISTINCT
        m.Repuesto_Cod_Repuesto AS codigo,
        m.Repuesto_Desc_Repuesto AS descripcion,
        m.Repuesto_Precio_Repuesto AS precio,
        c.Categoria_Repuesto_Id AS categoria,
        m.Repuesto_Compatibilidad_Repuesto AS compatibilidad
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Categoria_Repuesto c ON c.Categoria_Repuesto_Descripcion = m.Categoria_Repuestos_Categoria_Respuesto
    WHERE m.Repuesto_Cod_Repuesto IS NOT NULL
 
END;
GO
 
-- Migra los repuestos usados en cada reparación con cantidad, precio y subtotal
CREATE PROCEDURE LAS_DIVINAS.migrar_detalle_reparacion AS
BEGIN

    INSERT INTO LAS_DIVINAS.Detalle_Reparacion (
        Detalle_Reparacion_Nro_Reparacion,
        Detalle_Reparacion_Cod_Repuesto,
        Detalle_Reparacion_Cantidad,
        Detalle_Reparacion_Precio_Unitario,
        Detalle_Reparacion_Subtotal
    )

    SELECT
        r.Reparacion_Nro AS reparacion,
        rp.Repuesto_Cod AS repuesto,
        SUM(m.Detalle_Reparacion_Cantidad_Repuesto) AS cantidad,
        MAX(m.Detalle_Reparacion_Precio_Unitario_Repuesto) AS precio_unitario,
        SUM(m.Detalle_Reparacion_Subtotal_Repuesto) AS subtotal
    FROM gd_esquema.Maestra m
    JOIN LAS_DIVINAS.Reparacion r ON r.Reparacion_Nro = m.Reparacion_Nro_Reparacion
    JOIN LAS_DIVINAS.Repuesto rp ON rp.Repuesto_Cod = m.Repuesto_Cod_Repuesto
    GROUP BY r.Reparacion_Nro, rp.Repuesto_Cod

END;
GO

-- 4) Ejecución de la migración en orden de dependencias, dentro de una única transacción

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
 
COMMIT TRANSACTION;
GO

-- 5) Triggers

-- Impide alquilar una misma bicicleta en dos períodos que se superponen
CREATE TRIGGER LAS_DIVINAS.tr_Alquiler_Sin_Superposicion
ON LAS_DIVINAS.Alquiler
AFTER INSERT, UPDATE
AS
BEGIN
    SET NOCOUNT ON;

    IF EXISTS (
        SELECT 1
        FROM inserted i
        JOIN LAS_DIVINAS.Alquiler a
          ON  a.Alquiler_Nro_Bicicleta_Alquiler = i.Alquiler_Nro_Bicicleta_Alquiler
          AND a.Alquiler_Nro <> i.Alquiler_Nro
          AND i.Alquiler_Fecha_Inicio < ISNULL(a.Alquiler_Fecha_Devolucion, a.Alquiler_Fecha_Fin)
          AND a.Alquiler_Fecha_Inicio < ISNULL(i.Alquiler_Fecha_Devolucion, i.Alquiler_Fecha_Fin)
    )
    BEGIN
        RAISERROR('La bicicleta ya está alquilada en ese período.', 16, 1);
        ROLLBACK TRANSACTION;
        RETURN;
    END
END;
GO