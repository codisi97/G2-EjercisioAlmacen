
CREATE DATABASE IF NOT EXISTS Inventario_Almacen;
USE Inventario_Almacen;

-- 1) CATEGORIAS
CREATE TABLE categorias (
    id_categoria INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL,
    descripcion  VARCHAR(255)
) ENGINE=InnoDB;

-- 2) PROVEEDORES
CREATE TABLE proveedores (
    id_proveedor     INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre_razon     VARCHAR(150) NOT NULL,
    telefono         VARCHAR(30),
    correo           VARCHAR(100),
    direccion_ciudad VARCHAR(150)
) ENGINE=InnoDB;

-- 3) USUARIOS
CREATE TABLE usuarios (
    id_usuario INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre     VARCHAR(150) NOT NULL,
    correo     VARCHAR(100) NOT NULL UNIQUE,
    username   VARCHAR(50)  NOT NULL UNIQUE,
    rol        VARCHAR(50)  NOT NULL,    -- ej: 'Administrador', 'Vendedor'
    estado     ENUM('ACTIVO','INACTIVO') NOT NULL DEFAULT 'ACTIVO'
) ENGINE=InnoDB;

-- 4) PRODUCTOS
CREATE TABLE productos (
    id_producto           INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nombre                VARCHAR(150) NOT NULL,
    descripcion           VARCHAR(255),
    codigo_sku            VARCHAR(50)  NOT NULL UNIQUE,
    precio_compra         DECIMAL(10,2) NOT NULL,
    precio_venta          DECIMAL(10,2) NOT NULL,
    stock_minimo          INT NOT NULL,
    stock_actual          INT NULL,  -- opcional; se puede mantener con triggers o desde la app
    estado                ENUM('ACTIVO','INACTIVO') NOT NULL DEFAULT 'ACTIVO',
    id_categoria          INT UNSIGNED NOT NULL,
    id_proveedor_principal INT UNSIGNED NULL,

    CONSTRAINT fk_productos_categorias
        FOREIGN KEY (id_categoria) REFERENCES categorias(id_categoria),

    CONSTRAINT fk_productos_proveedores
        FOREIGN KEY (id_proveedor_principal) REFERENCES proveedores(id_proveedor)
) ENGINE=InnoDB;

-- (Opcional) Varios proveedores por producto
CREATE TABLE productos_proveedores (
    id_producto  INT UNSIGNED NOT NULL,
    id_proveedor INT UNSIGNED NOT NULL,
    es_principal TINYINT(1) DEFAULT 0,
    PRIMARY KEY (id_producto, id_proveedor),
    CONSTRAINT fk_pp_prod FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
    CONSTRAINT fk_pp_prov FOREIGN KEY (id_proveedor) REFERENCES proveedores(id_proveedor)
) ENGINE=InnoDB;

-- 5) MOVIMIENTOS DE INVENTARIO
CREATE TABLE movimientos_inventario (
    id_movimiento   INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    id_producto     INT UNSIGNED NOT NULL,
    tipo_movimiento ENUM('ENTRADA','SALIDA') NOT NULL,
    cantidad        INT NOT NULL CHECK (cantidad > 0),
    fecha_hora      DATETIME NOT NULL,
    observaciones   VARCHAR(255),
    id_usuario      INT UNSIGNED NOT NULL,

    CONSTRAINT fk_mov_prod FOREIGN KEY (id_producto) REFERENCES productos(id_producto),
    CONSTRAINT fk_mov_usu  FOREIGN KEY (id_usuario)  REFERENCES usuarios(id_usuario)
) ENGINE=InnoDB;