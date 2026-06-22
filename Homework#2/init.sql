CREATE DATABASE IF NOT EXISTS fleetsync;
USE fleetsync;

-- 1. TABLA DE USUARIOS / CONDUCTORES
CREATE TABLE IF NOT EXISTS usuario (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    telefono VARCHAR(20),
    is_active BOOLEAN DEFAULT TRUE
) ENGINE=InnoDB;

-- 2. TABLA DE VEHÍCULOS
CREATE TABLE IF NOT EXISTS vehiculos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    patente_placa VARCHAR(15) UNIQUE NOT NULL,
    modelo VARCHAR(50) NOT NULL,
    capacidad_kg DECIMAL(6,2) NOT NULL,
    usuario_id INT,
    FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- 3. TABLA DE RUTAS
CREATE TABLE IF NOT EXISTS rutas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    origen_lat DECIMAL(10, 7) NOT NULL,
    origen_lon DECIMAL(10, 7) NOT NULL,
    destino_lat DECIMAL(10, 7) NOT NULL,
    destino_lon DECIMAL(10, 7) NOT NULL
) ENGINE=InnoDB;

-- 4. TABLA DE VIAJES / ENTREGAS
CREATE TABLE IF NOT EXISTS viaje (
    id INT AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT NOT NULL,
    ruta_id INT NOT NULL,
    vehiculo_id INT,
    fecha_salida DATETIME NOT NULL,
    fecha_llegada DATETIME,
    estado ENUM('pendiente', 'en_curso', 'completado', 'fallido') DEFAULT 'pendiente',
    FOREIGN KEY (usuario_id) REFERENCES usuario(id) ON DELETE CASCADE,
    FOREIGN KEY (ruta_id) REFERENCES rutas(id) ON DELETE CASCADE,
    FOREIGN KEY (vehiculo_id) REFERENCES vehiculos(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

-- 5. TABLA DE HISTORIAL DE ESTADOS
CREATE TABLE IF NOT EXISTS historial_estados (
    id INT AUTO_INCREMENT PRIMARY KEY,
    viaje_id INT NOT NULL,
    estado_anterior VARCHAR(20),
    estado_nuevo VARCHAR(20) NOT NULL,
    fecha_cambio TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (viaje_id) REFERENCES viaje(id) ON DELETE CASCADE
) ENGINE=InnoDB;