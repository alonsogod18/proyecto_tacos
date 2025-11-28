PRAGMA foreign_keys = ON;


CREATE TABLE cliente (
    cliente_id TEXT PRIMARY KEY,
    nombre TEXT,
    apellido TEXT,
    telefono TEXT,
    email TEXT,
    direccion TEXT,
    fecha_registro TEXT
);

CREATE TABLE empleado (
    empleado_id TEXT PRIMARY KEY,
    nombre TEXT,
    apellido TEXT,
    rol TEXT,
    telefono TEXT,
    usuario TEXT,
    fecha_contratacion TEXT
);


CREATE TABLE producto (
    producto_id TEXT PRIMARY KEY,
    nombre TEXT,
    descripcion TEXT,
    tipo TEXT,
    precio_unitario REAL,
    unidad_medida INTEGER,
    activo INTEGER
);


CREATE TABLE pedido (
    pedido_id TEXT PRIMARY KEY,
    cliente_id TEXT,
    fecha TEXT,
    tipo_pago TEXT,
    estado TEXT,
    total REAL,
    empleado_id TEXT,
    FOREIGN KEY (cliente_id) REFERENCES cliente(cliente_id),
    FOREIGN KEY (empleado_id) REFERENCES empleado(empleado_id)
);

CREATE TABLE detalle_pedido (
    detalle_id TEXT PRIMARY KEY,
    pedido_id TEXT,
    producto_id TEXT,
    cantidad INTEGER,
    precio_unitario REAL,
    sub_total REAL,
    FOREIGN KEY (pedido_id) REFERENCES pedido(pedido_id),
    FOREIGN KEY (producto_id) REFERENCES producto(producto_id)
);


CREATE TABLE inventario (
    inventario_id TEXT PRIMARY KEY,
    producto_id TEXT,
    stock_actual INTEGER,
    stock_minimo INTEGER,
    ultima_actualizacion TEXT,
    ubicacion TEXT,
    FOREIGN KEY (producto_id) REFERENCES producto(producto_id)
);


CREATE TABLE pago (
    pago_id TEXT PRIMARY KEY,
    pedido_id TEXT,
    fecha TEXT,
    monto REAL,
    metodo_pago TEXT,
    referencia TEXT,
    FOREIGN KEY (pedido_id) REFERENCES pedido(pedido_id)
);

CREATE TABLE evento (
    evento_id TEXT PRIMARY KEY,
    pedido_id TEXT,
    fecha TEXT,
    lugar TEXT,
    numero_personas INTEGER,
    estado TEXT,
    notas TEXT,
    FOREIGN KEY (pedido_id) REFERENCES pedido(pedido_id)
);


INSERT INTO cliente VALUES
('C001','Juan','Pérez','6641234567','juan@mail.com','Av. Revolución #123','2025-01-05'),
('C002','María','López','6649876543','maria@mail.com','Calle Hidalgo #45','2025-01-10');


INSERT INTO empleado VALUES
('E001','Luis','Ramírez','Cocinero','6645551111','lramirez','2024-12-01'),
('E002','Ana','Torres','Cajera','6642223333','atorres','2025-02-15');


INSERT INTO producto VALUES
('P001','Taco de Maíz','Taco a vapor en tortilla de maíz','Comida',12.00,1,1),
('P002','Taco de Harina','Taco a vapor en tortilla de harina','Comida',14.00,1,1),
('P003','Agua de Horchata','Agua fresca de horchata','Bebida',15.00,1,1),
('P004','Agua de Cebada','Agua fresca de cebada','Bebida',15.00,1,1);


INSERT INTO inventario VALUES
('I001','P001',200,50,'2025-02-01','Bodega'),
('I002','P002',150,40,'2025-02-01','Bodega'),
('I003','P003',80,20,'2025-02-01','Refrigerador'),
('I004','P004',70,20,'2025-02-01','Refrigerador');


INSERT INTO pedido VALUES
('PED001','C001','2025-02-20','Efectivo','Completado',68.00,'E002');


INSERT INTO detalle_pedido VALUES
('D001','PED001','P001',2,12.00,24.00),
('D002','PED001','P002',2,14.00,28.00),
('D003','PED001','P003',1,15.00,15.00);


INSERT INTO pago VALUES
('PAG001','PED001','2025-02-20',68.00,'Efectivo','123456');


INSERT INTO evento VALUES
('EV001','PED001','2025-02-20','Sucursal Centro',5,'Entregado','Cliente frecuente');
