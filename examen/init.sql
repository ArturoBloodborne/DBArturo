-- Creacion de estructura de tabla para empleados
CREATE TABLE empleados (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(50),
    departamento VARCHAR(50)
);

-- Insercion de datos iniciales en la tabla empleados
INSERT INTO empleados (nombre, departamento) VALUES ('Juan Perez', 'Logistica');
INSERT INTO empleados (nombre, departamento) VALUES ('Maria Gomez', 'Operaciones');