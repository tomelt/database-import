gitUSE GD2C_2026
GO

-- 1) LOCALIDAD /PROVINCIA

CREATE TABLE LAS_DIVINAS.Provincia (
	Provincia_Nombre NVARCHAR(255) PRIMARY KEY
)

CREATE TABLE LAS_DIVINAS.Localidad (
	Localidad_Id BIGINT IDENTITY(1,1) PRIMARY KEY,
	Localidad_Nombre NVARCHAR(255),
	Localidad_Provincia NVARCHAR(255),
	FOREIGN KEY (provincia) REFERENCES DB_2025.Provincia(provincia_nombre)
)