CREATE DATABASE cadena_hotelera;
USE cadena_hotelera;

-- Categoría
CREATE TABLE categoria (
    id_categoria INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    iva DECIMAL(5,2)
);

-- Hotel
CREATE TABLE hotel (
    id_hotel INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    direccion VARCHAR(150),
    telefono VARCHAR(20),
    anio_construccion INT,
    id_categoria INT,
    FOREIGN KEY (id_categoria) REFERENCES categoria(id_categoria)
);

-- Tipo de habitación
CREATE TABLE tipo_habitacion (
    id_tipo INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50)
);

-- Habitación
CREATE TABLE habitacion (
    id_habitacion INT AUTO_INCREMENT PRIMARY KEY,
    numero INT,
    piso INT,
    id_hotel INT,
    id_tipo INT,
    FOREIGN KEY (id_hotel) REFERENCES hotel(id_hotel),
    FOREIGN KEY (id_tipo) REFERENCES tipo_habitacion(id_tipo)
);

-- Cliente
CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    direccion VARCHAR(150),
    telefono VARCHAR(20)
);

-- Agencia
CREATE TABLE agencia (
    id_agencia INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100),
    direccion VARCHAR(150),
    telefono VARCHAR(20)
);

-- Reservación
CREATE TABLE reservacion (
    id_reservacion INT AUTO_INCREMENT PRIMARY KEY,
    fecha_inicio DATE,
    fecha_fin DATE,
    id_cliente INT NULL,
    id_agencia INT NULL,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_agencia) REFERENCES agencia(id_agencia)
);

-- Estancia
CREATE TABLE estancia (
    id_estancia INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT,
    id_habitacion INT,
    fecha_inicio DATE,
    fecha_fin DATE,
    FOREIGN KEY (id_cliente) REFERENCES cliente(id_cliente),
    FOREIGN KEY (id_habitacion) REFERENCES habitacion(id_habitacion)
);

-- Factura
CREATE TABLE factura (
    id_factura INT AUTO_INCREMENT PRIMARY KEY,
    id_estancia INT,
    total DECIMAL(10,2),
    FOREIGN KEY (id_estancia) REFERENCES estancia(id_estancia)
);

-- Temporada
CREATE TABLE temporada (
    id_temporada INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50)
);

-- Tarifa
CREATE TABLE tarifa (
    id_tarifa INT AUTO_INCREMENT PRIMARY KEY,
    id_hotel INT,
    id_tipo INT,
    id_temporada INT,
    precio DECIMAL(10,2),
    FOREIGN KEY (id_hotel) REFERENCES hotel(id_hotel),
    FOREIGN KEY (id_tipo) REFERENCES tipo_habitacion(id_tipo),
    FOREIGN KEY (id_temporada) REFERENCES temporada(id_temporada)
);