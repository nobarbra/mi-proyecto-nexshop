CREATE DATABASE IF NOT EXISTS nexshop;
USE nexshop;

CREATE TABLE Sede (
  id_sede      INT PRIMARY KEY AUTO_INCREMENT,
  nombre       VARCHAR(100) NOT NULL,
  tipo         ENUM('tienda_fisica', 'almacen_central') NOT NULL,
  ciudad       VARCHAR(100) NOT NULL,
  direccion    VARCHAR(255) NULL
);

CREATE TABLE Categoria (
  id_categoria INT PRIMARY KEY AUTO_INCREMENT,
  nombre       VARCHAR(100) NOT NULL
);

CREATE TABLE Subcategoria (
  id_subcategoria INT PRIMARY KEY AUTO_INCREMENT,
  nombre          VARCHAR(100) NOT NULL,
  id_categoria    INT NOT NULL,
  FOREIGN KEY (id_categoria) REFERENCES Categoria(id_categoria)
);

CREATE TABLE Cliente (
  id_cliente        INT PRIMARY KEY AUTO_INCREMENT,
  nombre            VARCHAR(100) NOT NULL,
  apellidos         VARCHAR(150) NOT NULL,
  email             VARCHAR(255) UNIQUE NOT NULL,
  contrasena_hash   VARCHAR(255) NOT NULL,
  fecha_nacimiento  DATE NULL,
  fecha_registro    DATETIME DEFAULT NOW()
);

CREATE TABLE DireccionCliente (
  id_direccion    INT PRIMARY KEY AUTO_INCREMENT,
  id_cliente      INT NOT NULL,
  tipo            ENUM('domicilio','trabajo','otro') NOT NULL DEFAULT 'otro',
  calle           VARCHAR(255) NOT NULL,
  numero          VARCHAR(20) NOT NULL,
  piso            VARCHAR(20) NULL,
  codigo_postal   VARCHAR(10) NOT NULL,
  ciudad          VARCHAR(100) NOT NULL,
  pais            VARCHAR(100) NOT NULL DEFAULT 'España',
  FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

CREATE TABLE Empleado (
  id_empleado           INT PRIMARY KEY AUTO_INCREMENT,
  nombre                VARCHAR(100) NOT NULL,
  apellidos             VARCHAR(150) NOT NULL,
  dni                   VARCHAR(20) UNIQUE NOT NULL,
  email_corporativo     VARCHAR(255) UNIQUE NOT NULL,
  fecha_incorporacion   DATE NOT NULL,
  id_sede               INT NOT NULL,
  FOREIGN KEY (id_sede) REFERENCES Sede(id_sede)
);

CREATE TABLE Producto (
  id_producto     INT PRIMARY KEY AUTO_INCREMENT,
  nombre          VARCHAR(200) NOT NULL,
  descripcion     TEXT NULL,
  pvp_actual      DECIMAL(10,2) NOT NULL CHECK (pvp_actual >= 0),
  id_subcategoria INT NOT NULL,
  FOREIGN KEY (id_subcategoria) REFERENCES Subcategoria(id_subcategoria)
);

CREATE TABLE HistoricoPrecioProducto (
  id_historico  INT PRIMARY KEY AUTO_INCREMENT,
  id_producto   INT NOT NULL,
  pvp           DECIMAL(10,2) NOT NULL CHECK (pvp >= 0),
  fecha_desde   DATETIME NOT NULL,
  fecha_hasta   DATETIME NULL,
  FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

CREATE TABLE Promocion (
  id_promocion      INT PRIMARY KEY AUTO_INCREMENT,
  id_producto       INT NOT NULL,
  descuento_pct     DECIMAL(5,2) NOT NULL CHECK (descuento_pct > 0 AND descuento_pct <= 100),
  fecha_inicio      DATE NOT NULL,
  fecha_fin         DATE NOT NULL,
  FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

CREATE TABLE Proveedor (
  id_proveedor        INT PRIMARY KEY AUTO_INCREMENT,
  nombre              VARCHAR(200) NOT NULL,
  cif                 VARCHAR(20) UNIQUE NOT NULL,
  telefono            VARCHAR(20) NULL,
  email               VARCHAR(255) NULL,
  id_representante    INT NULL,
  FOREIGN KEY (id_representante) REFERENCES Empleado(id_empleado)
);

CREATE TABLE HistoricoCondicionProveedor (
  id_condicion       INT PRIMARY KEY AUTO_INCREMENT,
  id_producto        INT NOT NULL,
  id_proveedor       INT NOT NULL,
  precio_coste       DECIMAL(10,2) NOT NULL CHECK (precio_coste >= 0),
  plazo_entrega_dias INT NOT NULL CHECK (plazo_entrega_dias >= 0),
  fecha_desde        DATETIME NOT NULL,
  fecha_hasta        DATETIME NULL,
  FOREIGN KEY (id_producto)  REFERENCES Producto(id_producto),
  FOREIGN KEY (id_proveedor) REFERENCES Proveedor(id_proveedor)
);

CREATE TABLE StockUbicacion (
  id_stock    INT PRIMARY KEY AUTO_INCREMENT,
  id_producto INT NOT NULL,
  id_sede     INT NOT NULL,
  cantidad    INT NOT NULL DEFAULT 0 CHECK (cantidad >= 0),
  UNIQUE KEY uq_producto_sede (id_producto, id_sede),
  FOREIGN KEY (id_producto) REFERENCES Producto(id_producto),
  FOREIGN KEY (id_sede)     REFERENCES Sede(id_sede)
);

CREATE TABLE PedidoOnline (
  id_pedido             INT PRIMARY KEY AUTO_INCREMENT,
  id_cliente            INT NOT NULL,
  id_direccion_entrega  INT NOT NULL,
  fecha_pedido          DATETIME DEFAULT NOW(),
  estado                ENUM('pendiente','confirmado','enviado','entregado','cancelado') NOT NULL DEFAULT 'pendiente',
  puntos_canjeados      INT DEFAULT 0 CHECK (puntos_canjeados >= 0),
  FOREIGN KEY (id_cliente)           REFERENCES Cliente(id_cliente),
  FOREIGN KEY (id_direccion_entrega) REFERENCES DireccionCliente(id_direccion)
);

CREATE TABLE LineaPedido (
  id_pedido          INT NOT NULL,
  id_producto        INT NOT NULL,
  cantidad           INT NOT NULL CHECK (cantidad > 0),
  precio_unitario    DECIMAL(10,2) NOT NULL,
  descuento_aplicado DECIMAL(5,2) DEFAULT 0,
  PRIMARY KEY (id_pedido, id_producto),
  FOREIGN KEY (id_pedido)   REFERENCES PedidoOnline(id_pedido),
  FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

CREATE TABLE Envio (
  id_envio           INT PRIMARY KEY AUTO_INCREMENT,
  id_pedido          INT NOT NULL,
  id_sede_origen     INT NOT NULL,
  numero_seguimiento VARCHAR(100) UNIQUE NOT NULL,
  transportista      VARCHAR(100) NOT NULL,
  fecha_estimada     DATE NOT NULL,
  fecha_entrega_real DATE NULL,
  estado             ENUM('preparando','en_transito','entregado','devuelto') DEFAULT 'preparando',
  FOREIGN KEY (id_pedido)      REFERENCES PedidoOnline(id_pedido),
  FOREIGN KEY (id_sede_origen) REFERENCES Sede(id_sede)
);

CREATE TABLE VentaPresencial (
  id_venta    INT PRIMARY KEY AUTO_INCREMENT,
  id_sede     INT NOT NULL,
  id_empleado INT NOT NULL,
  id_cliente  INT NULL,
  fecha_venta DATETIME DEFAULT NOW(),
  FOREIGN KEY (id_sede)     REFERENCES Sede(id_sede),
  FOREIGN KEY (id_empleado) REFERENCES Empleado(id_empleado),
  FOREIGN KEY (id_cliente)  REFERENCES Cliente(id_cliente)
);

CREATE TABLE LineaVentaPresencial (
  id_venta        INT NOT NULL,
  id_producto     INT NOT NULL,
  cantidad        INT NOT NULL CHECK (cantidad > 0),
  precio_unitario DECIMAL(10,2) NOT NULL,
  PRIMARY KEY (id_venta, id_producto),
  FOREIGN KEY (id_venta)    REFERENCES VentaPresencial(id_venta),
  FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

CREATE TABLE DevolucionPresencial (
  id_devolucion    INT PRIMARY KEY AUTO_INCREMENT,
  id_venta         INT NOT NULL,
  id_producto      INT NOT NULL,
  cantidad         INT NOT NULL CHECK (cantidad > 0),
  fecha_devolucion DATE NOT NULL,
  motivo           TEXT NULL,
  FOREIGN KEY (id_venta)    REFERENCES VentaPresencial(id_venta),
  FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

CREATE TABLE TransferenciaStock (
  id_transferencia     INT PRIMARY KEY AUTO_INCREMENT,
  id_producto          INT NOT NULL,
  id_sede_origen       INT NOT NULL,
  id_sede_destino      INT NOT NULL,
  cantidad             INT NOT NULL CHECK (cantidad > 0),
  fecha                DATETIME DEFAULT NOW(),
  id_empleado_autoriza INT NOT NULL,
  FOREIGN KEY (id_producto)          REFERENCES Producto(id_producto),
  FOREIGN KEY (id_sede_origen)       REFERENCES Sede(id_sede),
  FOREIGN KEY (id_sede_destino)      REFERENCES Sede(id_sede),
  FOREIGN KEY (id_empleado_autoriza) REFERENCES Empleado(id_empleado)
);

CREATE TABLE TicketIncidencia (
  id_ticket       INT PRIMARY KEY AUTO_INCREMENT,
  id_cliente      INT NULL,
  id_pedido       INT NULL,
  id_agente       INT NOT NULL,
  asunto          VARCHAR(255) NOT NULL,
  descripcion     TEXT NOT NULL,
  estado          ENUM('abierto','en_gestion','resuelto') NOT NULL DEFAULT 'abierto',
  fecha_apertura  DATETIME DEFAULT NOW(),
  fecha_cierre    DATETIME NULL,
  nota_resolucion TEXT NULL,
  FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
  FOREIGN KEY (id_pedido)  REFERENCES PedidoOnline(id_pedido),
  FOREIGN KEY (id_agente)  REFERENCES Empleado(id_empleado)
);

CREATE TABLE Valoracion (
  id_valoracion INT PRIMARY KEY AUTO_INCREMENT,
  id_cliente    INT NOT NULL,
  id_producto   INT NOT NULL,
  puntuacion    TINYINT NOT NULL CHECK (puntuacion BETWEEN 1 AND 5),
  comentario    TEXT NULL,
  fecha         DATETIME DEFAULT NOW(),
  verificada    BOOLEAN DEFAULT FALSE,
  UNIQUE KEY uq_cliente_producto (id_cliente, id_producto),
  FOREIGN KEY (id_cliente)  REFERENCES Cliente(id_cliente),
  FOREIGN KEY (id_producto) REFERENCES Producto(id_producto)
);

CREATE TABLE MovimientoPuntos (
  id_movimiento INT PRIMARY KEY AUTO_INCREMENT,
  id_cliente    INT NOT NULL,
  id_pedido     INT NULL,
  tipo          ENUM('ganado','canjeado') NOT NULL,
  puntos        INT NOT NULL CHECK (puntos > 0),
  fecha         DATETIME DEFAULT NOW(),
  concepto      VARCHAR(255) NULL,
  FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente),
  FOREIGN KEY (id_pedido)  REFERENCES PedidoOnline(id_pedido)
);
