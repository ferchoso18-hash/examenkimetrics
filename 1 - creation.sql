
-- create dimensions
CREATE TABLE DIM_TIENDA (
  Id_Tienda INTEGER PRIMARY KEY,
  Region VARCHAR(30) NOT NULL,
  Nombre_Tienda VARCHAR(30) NOT NULL,
  Horario_Tienda VARCHAR(30) NOT NULL,
  Direccion VARCHAR(50) NOT NULL,
  Telefono BIGINT NOT NULL,
  Estado VARCHAR(30) NOT NULL,
  Fecha_Alta DATE NOT NULL,
  Estatus_Tienda VARCHAR(15) NOT NULL
);

CREATE TABLE DIM_PRODUCTO (
  Id_Producto INTEGER PRIMARY KEY,
  Nombre_Producto VARCHAR(30) NOT NULL,
  Categoria VARCHAR(30) NOT NULL,
  Marca VARCHAR(30) NOT NULL,
  Peso VARCHAR(50) NOT NULL,
  Costo_Unitario NUMERIC(10,2) NOT NULL,
  Fecha_Carga DATE NOT NULL
);

CREATE TABLE DIM_CLIENTE (
  Id_Cliente INTEGER PRIMARY KEY,
  Nombre_Cliente VARCHAR(30) NOT NULL,
  Genero VARCHAR(1) NOT NULL,
  Direccion VARCHAR(50) NOT NULL,
  Telefono BIGINT NOT NULL,
  Email VARCHAR(100) NOT NULL,
  Edad INTEGER NOT NULL,
  Fecha_Alta DATE NOT NULL,
  Fecha_Cumpleanios DATE NOT NULL
);

CREATE TABLE DIM_FECHA (
  Id_Fecha_Transaccion INTEGER PRIMARY KEY,
  Fecha DATE NOT NULL,
  Dia VARCHAR(2) NOT NULL,
  Mes VARCHAR(2) NOT NULL,
  Anio VARCHAR(4) NOT NULL,
  Temporada VARCHAR(30) NOT NULL
);

CREATE TABLE DIM_VENDEDOR (
  Id_Vendedor INTEGER PRIMARY KEY,
  Nombre_Vendedor VARCHAR(30) NOT NULL,
  Fecha_Alta DATE NOT NULL,
  Direccion VARCHAR(30) NOT NULL,
  Genero VARCHAR(50) NOT NULL,
  Celular BIGINT NOT NULL,
  Fecha_Cumpleanios DATE NOT NULL,
  Fecha_Baja DATE,
  Estatus_Vendedor VARCHAR(15) NOT NULL,
  Id_Tienda_Alta INTEGER NOT NULL, 
  Id_Tienda_Actual INTEGER NOT NULL
);

-- create facts 
CREATE TABLE HECHOS_VENTAS (
  Id_Transaccion INTEGER PRIMARY KEY,
  Id_Tienda INTEGER,
  Id_Producto INTEGER,
  Id_Cliente INTEGER,
  Id_Vendedor INTEGER,
  Unidades_Producto INTEGER,
  Monto_Total NUMERIC(10,2) NOT NULL,
  Id_Fecha_Transaccion INTEGER
);


/*create index*/
CREATE INDEX PK_DIM_TIENDA ON DIM_TIENDA(Id_Tienda,Nombre_Tienda);
CREATE INDEX PK_DIM_PRODUCTO ON DIM_PRODUCTO(Id_Producto,Nombre_Producto);
CREATE INDEX PK_DIM_CLIENTE ON DIM_CLIENTE(Id_Cliente,Nombre_Cliente);
CREATE INDEX PK_DIM_FECHA ON DIM_FECHA(Id_Fecha_Transaccion,Fecha);
CREATE INDEX PK_DIM_VENDEDOR ON DIM_VENDEDOR(Id_Vendedor,Nombre_Vendedor);
CREATE INDEX PK_HECHOS_VENTAS ON HECHOS_VENTAS(Id_Transaccion);

/*creation comments*/
COMMENT ON TABLE DIM_TIENDA IS 'Tabla que almacena información de Tiendas.';
COMMENT ON COLUMN DIM_TIENDA.Id_Tienda IS 'Clave que identifica la Tienda';
COMMENT ON COLUMN DIM_TIENDA.Region IS 'Nombre de la Region donde se encuentra la tienda.';
COMMENT ON COLUMN DIM_TIENDA.Nombre_Tienda IS 'Nombre completo de la tienda.';
COMMENT ON COLUMN DIM_TIENDA.Horario_Tienda IS 'Horario en el que la Tienda esta laborando.';
COMMENT ON COLUMN DIM_TIENDA.Direccion IS 'Direccion Fisica de la Tienda.';
COMMENT ON COLUMN DIM_TIENDA.Telefono IS 'Telefono de la Tienda.';
COMMENT ON COLUMN DIM_TIENDA.Estado IS 'Estado de la Tienda.';
COMMENT ON COLUMN DIM_TIENDA.Fecha_Alta IS 'Fecha que se dio de alta la tiendad.';
COMMENT ON COLUMN DIM_TIENDA.Estatus_Tienda IS 'Estatus activo o inactivo de la tienda.';

COMMENT ON TABLE DIM_PRODUCTO IS 'Tabla que almacena información de los Productos.';
COMMENT ON COLUMN DIM_PRODUCTO.Id_Producto IS 'Clave que identifica el Producto';
COMMENT ON COLUMN DIM_PRODUCTO.Nombre_Producto IS 'Nombre del producto.';
COMMENT ON COLUMN DIM_PRODUCTO.Categoria IS 'Categoría del producto.';
COMMENT ON COLUMN DIM_PRODUCTO.Marca IS 'Marca del Producto.';
COMMENT ON COLUMN DIM_PRODUCTO.Peso IS 'Peso Físico en gramos del Producto';
COMMENT ON COLUMN DIM_PRODUCTO.Fecha_Carga IS 'Fecha que se cargó el producto.';

COMMENT ON TABLE DIM_CLIENTE IS 'Tabla que almacena información de los Clientes.';
COMMENT ON COLUMN DIM_CLIENTE.Id_Cliente IS 'Clave que identifica al Cliente';
COMMENT ON COLUMN DIM_CLIENTE.Nombre_Cliente IS 'Nombre Completo del Cliente.';
COMMENT ON COLUMN DIM_CLIENTE.Genero IS 'Género del Cliente (M para Masculino F para Femenino).';
COMMENT ON COLUMN DIM_CLIENTE.Direccion IS 'Dirección física del cliente.';
COMMENT ON COLUMN DIM_CLIENTE.Telefono IS 'Teléfono de contacto del Cliente';
COMMENT ON COLUMN DIM_CLIENTE.Email IS 'Correo registrado por el cliente.';
COMMENT ON COLUMN DIM_CLIENTE.Edad IS 'Edad del cliente.';
COMMENT ON COLUMN DIM_CLIENTE.Fecha_Alta IS 'Fecha de Alta del Cliente.';
COMMENT ON COLUMN DIM_CLIENTE.Fecha_Cumpleanios IS 'Fecha Cumpleaños del Cliente.';

COMMENT ON TABLE DIM_FECHA IS 'Tabla que almacena el Calendario de las Fechas.';
COMMENT ON COLUMN DIM_FECHA.Id_Fecha_Transaccion IS 'Identificador de la Fecha del Calendario';
COMMENT ON COLUMN DIM_FECHA.Fecha IS 'Fecha del Calendario.';
COMMENT ON COLUMN DIM_FECHA.Dia IS 'Extracción del Día de la Fecha.';
COMMENT ON COLUMN DIM_FECHA.Mes IS 'Extracción del Mes de la Fecha.';
COMMENT ON COLUMN DIM_FECHA.Anio IS 'Extracción del Año de la Fecha';
COMMENT ON COLUMN DIM_FECHA.Temporada IS 'Temporada de la Fecha: Primavera , Verano, Otoño , Invierno.';

COMMENT ON TABLE DIM_VENDEDOR IS 'Tabla que almacena información de los Vendedores.';
COMMENT ON COLUMN DIM_VENDEDOR.Id_Vendedor IS 'Clave que identifica al Vendedor';
COMMENT ON COLUMN DIM_VENDEDOR.Nombre_Vendedor IS 'Nombre completo del Vendedor.';
COMMENT ON COLUMN DIM_VENDEDOR.Fecha_Alta IS 'Fecha de Alta del Vendedor.';
COMMENT ON COLUMN DIM_VENDEDOR.Direccion IS 'Dirección Física del Vendedor.';
COMMENT ON COLUMN DIM_VENDEDOR.Genero IS 'Genero del Vendedor (M para Masculino y F para Femenino)';
COMMENT ON COLUMN DIM_VENDEDOR.Celular IS 'Numero registrado del Vendedor.';
COMMENT ON COLUMN DIM_VENDEDOR.Fecha_Cumpleanios IS 'Fecha Cumpleaños del Vendedor.';
COMMENT ON COLUMN DIM_VENDEDOR.Fecha_Baja IS 'Fecha Baja del Vendedor.';
COMMENT ON COLUMN DIM_VENDEDOR.Estatus_Vendedor IS 'Estatus del Vendedor.';
COMMENT ON COLUMN DIM_VENDEDOR.Id_Tienda_Alta IS 'Identificador de la Tienda Alta del Vendedor.';
COMMENT ON COLUMN DIM_VENDEDOR.Id_Tienda_Actual IS 'Identificador de la Tienda en la que el vendedor esta actualmente.';

COMMENT ON TABLE HECHOS_VENTAS IS 'Tabla que almacena las transacciones realizadas de las tiendas.';
COMMENT ON COLUMN HECHOS_VENTAS.Id_Transaccion IS 'Clave que identifica la Transacción';
COMMENT ON COLUMN HECHOS_VENTAS.Id_Tienda IS 'Clave que identifica la Tienda.';
COMMENT ON COLUMN HECHOS_VENTAS.Id_Producto IS 'Clave que identifica el Producto.';
COMMENT ON COLUMN HECHOS_VENTAS.Id_Cliente IS 'Clave que identifica el Cliente.';
COMMENT ON COLUMN HECHOS_VENTAS.Id_Vendedor IS 'Clave que identifica al Vendedor';
COMMENT ON COLUMN HECHOS_VENTAS.Unidades_Producto IS 'Unidades Vendidas por Producto.';
COMMENT ON COLUMN HECHOS_VENTAS.Monto_Total IS 'Monto Total de la Venta.';
COMMENT ON COLUMN HECHOS_VENTAS.Id_Fecha_Transaccion IS 'Id de la fecha cuando se realizó la venta.';