CREATE DATABASE IF NOT EXISTS DBGESTIONVIAJES;
USE DBGESTIONVIAJES;

-- Usuarios / Clientes
CREATE TABLE IF NOT EXISTS usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(20)
);

-- Vehiculos
CREATE TABLE IF NOT EXISTS vehiculo (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patente VARCHAR(20) UNIQUE NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    capacidad_kg DECIMAL(8,2) NOT NULL,
    estado ENUM('activo', 'mantenimiento', 'inactivo') DEFAULT 'activo'
);

-- Conductores
CREATE TABLE IF NOT EXISTS conductor (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    licencia VARCHAR(50) UNIQUE NOT NULL,
    telefono VARCHAR(20)
);

-- Rutas de Entrega
CREATE TABLE IF NOT EXISTS rutas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    origen_lat DECIMAL(10, 7) NOT NULL,
    origen_lon DECIMAL(10, 7) NOT NULL,
    destino_lat DECIMAL(10, 7) NOT NULL,
    destino_lon DECIMAL(10, 7) NOT NULL
);

-- 5. Viajes / Despachos / todo
CREATE TABLE IF NOT EXISTS viaje (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    ruta_id INT NOT NULL,
    vehiculo_id INT NOT NULL,
    conductor_id INT NOT NULL,
    fecha_salida DATETIME NOT NULL,
    fecha_llegada DATETIME,
    estado ENUM('pendiente', 'en_curso', 'completado', 'cancelado') DEFAULT 'pendiente',
    FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE,
    FOREIGN KEY (ruta_id) REFERENCES rutas(id) ON DELETE CASCADE,
    FOREIGN KEY (vehiculo_id) REFERENCES vehiculo(id) ON DELETE RESTRICT,
    FOREIGN KEY (conductor_id) REFERENCES conductor(id) ON DELETE RESTRICT
);