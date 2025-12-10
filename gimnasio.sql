/* Crear base de datos (MySQL lo usa, SQLite lo ignora sin error) */
/*DROP DATABASE IF EXISTS gimnasio;
CREATE DATABASE gimnasio;
USE gimnasio;*/

/* TABLA SALAS */
CREATE TABLE IF NOT EXISTS salas (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre VARCHAR(50) NOT NULL,
    aforo INTEGER NOT NULL
);

/* TABLA TRABAJADORES */
CREATE TABLE IF NOT EXISTS trabajadores (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    dni VARCHAR(10) NOT NULL,
    telefono VARCHAR(15) NOT NULL,
    fecha_alta DATE NOT NULL,
    fecha_nac DATE NOT NULL
);

/* TABLA ALUMNOS (usuarios) */
CREATE TABLE IF NOT EXISTS usuarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre VARCHAR(50) NOT NULL,
    apellido VARCHAR(50) NOT NULL,
    dni VARCHAR(10) NOT NULL,
    fecha_alta DATE NOT NULL,
    fecha_baja DATE
);

/* TABLA CLASES */
CREATE TABLE IF NOT EXISTS clases (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    nombre VARCHAR(50) NOT NULL,
    descripcion VARCHAR(100) NOT NULL,
    duracion INTEGER NOT NULL,
    sala_id INTEGER,
    FOREIGN KEY (sala_id) REFERENCES salas(id)
);

/* TABLA HORARIOS */
CREATE TABLE IF NOT EXISTS horarios (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    clase_id INTEGER NOT NULL,
    monitor_id INTEGER NOT NULL,
    horaInicio TIME NOT NULL,
    horaFin TIME NOT NULL,
    FOREIGN KEY (clase_id) REFERENCES clases(id),
    FOREIGN KEY (monitor_id) REFERENCES trabajadores(id)
);

/* TABLA CLASES POR USUARIO */
CREATE TABLE IF NOT EXISTS clases_usuario (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    usuario_id INTEGER NOT NULL,
    clase_id INTEGER NOT NULL,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id),
    FOREIGN KEY (clase_id) REFERENCES clases(id)
);

/* ------------ INSERTS DE EJEMPLO ---------------- */

/* SALAS */
INSERT INTO salas (nombre, aforo)
VALUES 
('Sala Principal', 40),
('Sala Yoga', 25);

/* TRABAJADORES */
INSERT INTO trabajadores (nombre, apellido, dni, telefono, fecha_alta, fecha_nac)
VALUES 
('Laura', 'García', '12345678A', '600111222', '2023-04-01', '1990-05-15'),
('Pedro', 'Martín', '87654321B', '600333444', '2022-09-12', '1987-11-02');

/* USUARIOS */
INSERT INTO usuarios (nombre, apellido, dni, fecha_alta)
VALUES 
('Sofía', 'Ruiz', '45678912C', '2024-01-10'),
('Carlos', 'López', '78912345D', '2024-02-20');

/* CLASES */
INSERT INTO clases (nombre, descripcion, duracion, sala_id)
VALUES 
('Yoga', 'Clase de relajación y estiramientos', 60, 2),
('Spinning', 'Entrenamiento en bicicleta', 45, 1);

/* HORARIOS */
INSERT INTO horarios (clase_id, monitor_id, horaInicio, horaFin)
VALUES 
(1, 1, '10:00', '11:00'),
(2, 2, '17:00', '17:45');

/* CLASES POR USUARIO */
INSERT INTO clases_usuario (usuario_id, clase_id)
VALUES 
(1, 1),
(1, 2),
(2, 2);
