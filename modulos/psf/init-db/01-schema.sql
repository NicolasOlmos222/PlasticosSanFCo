-- Estructura de la base `insumos` (Módulos PSF), reconstruida a partir de las
-- consultas de server.js porque no había un dump en el repo.
-- Se ejecuta sola la primera vez que arranca el contenedor de MariaDB.
-- Si aparece un dump real, ponerlo como 02-insumos.sql en esta carpeta.

CREATE DATABASE IF NOT EXISTS insumos CHARACTER SET utf8mb4 COLLATE utf8mb4_general_ci;
USE insumos;

CREATE TABLE IF NOT EXISTS modulouno (
  CodArtPatron     VARCHAR(50)  NOT NULL,
  DetalleArtPatron VARCHAR(255) NULL,
  DetalleArticulo  VARCHAR(255) NULL,
  CodArticulo      VARCHAR(50)  NOT NULL,
  Pesos            DECIMAL(14,2) NOT NULL DEFAULT 0,
  Dolares          DECIMAL(14,2) NOT NULL DEFAULT 0,
  PRIMARY KEY (CodArtPatron, CodArticulo),
  KEY idx_modulouno_articulo (CodArticulo)
);

CREATE TABLE IF NOT EXISTS cotizacion (
  id          INT NOT NULL PRIMARY KEY,
  precioDolar DECIMAL(14,2) NOT NULL DEFAULT 0,
  actualizado TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
INSERT IGNORE INTO cotizacion (id, precioDolar) VALUES (1, 0);

CREATE TABLE IF NOT EXISTS formulas (
  CodFormula        VARCHAR(50)  NOT NULL PRIMARY KEY,
  Nombre            VARCHAR(255) NOT NULL,
  FechaCreacion     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FechaModificacion DATETIME NULL
);

CREATE TABLE IF NOT EXISTS formula_insumos (
  CodFormula  VARCHAR(50)   NOT NULL,
  CodArticulo VARCHAR(50)   NOT NULL,
  Cantidad    DECIMAL(14,4) NOT NULL DEFAULT 0,
  Unidad      VARCHAR(20)   NULL,
  PRIMARY KEY (CodFormula, CodArticulo)
);

CREATE TABLE IF NOT EXISTS formulas_historial (
  HistorialId  INT AUTO_INCREMENT PRIMARY KEY,
  CodFormula   VARCHAR(50)  NOT NULL,
  Nombre       VARCHAR(255) NULL,
  Detalle      LONGTEXT     NULL,
  FechaVersion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_fh_formula (CodFormula)
);

CREATE TABLE IF NOT EXISTS maquinas (
  Id            INT AUTO_INCREMENT PRIMARY KEY,
  Nombre        VARCHAR(100) NOT NULL,
  Multiplicador DECIMAL(10,2) NOT NULL DEFAULT 1
);

CREATE TABLE IF NOT EXISTS partes_diarios (
  Id            INT AUTO_INCREMENT PRIMARY KEY,
  Maquina       VARCHAR(100) NULL,
  Observaciones TEXT         NULL,
  Fecha         VARCHAR(30)  NULL,
  Detalle       LONGTEXT     NULL,
  Creado        DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS productos_terminados (
  CodProducto       VARCHAR(50)  NOT NULL PRIMARY KEY,
  Nombre            VARCHAR(255) NOT NULL,
  FechaCreacion     DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  FechaModificacion DATETIME NULL
);

CREATE TABLE IF NOT EXISTS producto_componentes (
  CodProducto   VARCHAR(50) NOT NULL,
  Tipo          ENUM('formula','insumo') NOT NULL,
  CodComponente VARCHAR(50) NOT NULL,
  Porcentaje    DECIMAL(7,4) NOT NULL DEFAULT 0,
  PRIMARY KEY (CodProducto, Tipo, CodComponente)
);

CREATE TABLE IF NOT EXISTS productos_terminados_historial (
  HistorialId  INT AUTO_INCREMENT PRIMARY KEY,
  CodProducto  VARCHAR(50)  NOT NULL,
  Nombre       VARCHAR(255) NULL,
  Detalle      LONGTEXT     NULL,
  FechaVersion DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
  KEY idx_pth_producto (CodProducto)
);

-- El usuario de la app (MYSQL_USER) recibe permisos sobre MYSQL_DATABASE automáticamente.
