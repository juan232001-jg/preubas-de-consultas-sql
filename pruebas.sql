-- ============================================================
--  GUÍA DE PRÁCTICA — DESARROLLADOR JUNIOR BUCARAMANGA
--  Base de datos: Colombia (Departamentos y Municipios)
--  Compatible con: MySQL 5.7+ / MariaDB
-- ============================================================

DROP DATABASE IF EXISTS colombia_db;
CREATE DATABASE colombia_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE colombia_db;

-- ============================================================
-- TABLAS
-- ============================================================

CREATE TABLE departamentos (
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    codigo_dane     CHAR(2) UNIQUE NOT NULL,
    region          ENUM('Andina','Caribe','Pacífico','Orinoquía','Amazónica') NOT NULL,
    area_km2        DECIMAL(10,2),
    fecha_creacion  DATE
);

CREATE TABLE municipios (
    id_municipio    INT AUTO_INCREMENT PRIMARY KEY,
    nombre          VARCHAR(100) NOT NULL,
    id_departamento INT NOT NULL,
    poblacion       INT DEFAULT 0,
    es_capital      TINYINT(1) DEFAULT 0,
    altitud_msnm    INT,
    telefono_area   CHAR(3),
    FOREIGN KEY (id_departamento) REFERENCES departamentos(id_departamento)
);

CREATE TABLE usuarios (
    id_usuario   INT AUTO_INCREMENT PRIMARY KEY,
    nombre       VARCHAR(100) NOT NULL,
    email        VARCHAR(150) UNIQUE NOT NULL,
    id_municipio INT,
    activo       TINYINT(1) DEFAULT 1,
    fecha_registro DATE,
    FOREIGN KEY (id_municipio) REFERENCES municipios(id_municipio)
);

-- ============================================================
-- DATOS — DEPARTAMENTOS
-- ============================================================

INSERT INTO departamentos (nombre, codigo_dane, region, area_km2, fecha_creacion) VALUES
('Santander',       '68', 'Andina',    30537.00, '1857-05-13'),
('Antioquia',       '05', 'Andina',    63612.00, '1886-08-05'),
('Cundinamarca',    '25', 'Andina',    24210.00, '1886-08-05'),
('Atlántico',       '08', 'Caribe',     3388.00, '1905-04-11'),
('Valle del Cauca', '76', 'Pacífico',  22140.00, '1910-04-16'),
('Bolívar',         '13', 'Caribe',    25978.00, '1886-08-05'),
('Nariño',          '52', 'Pacífico',  33268.00, '1904-06-06'),
('Meta',            '50', 'Orinoquía', 85635.00, '1959-07-01'),
('Amazonas',        '91', 'Amazónica',109665.00, '1991-07-04'),
('Córdoba',         '23', 'Caribe',    25020.00, '1952-06-18');

-- ============================================================
-- DATOS — MUNICIPIOS
-- ============================================================

INSERT INTO municipios (nombre, id_departamento, poblacion, es_capital, altitud_msnm, telefono_area) VALUES
-- Santander (id=1)
('Bucaramanga',    1, 605000,  1, 959,  '7'),
('Floridablanca',  1, 280000,  0, 925,  '7'),
('Girón',          1, 185000,  0, 775,  '7'),
('Piedecuesta',    1, 165000,  0, 1020, '7'),
('Barrancabermeja',1, 200000,  0, 75,   '7'),
('San Gil',        1,  46000,  0, 1114, '7'),
('Socorro',        1,  32000,  0, 1220, '7'),
('Vélez',          1,  18000,  0, 2146, '7'),
-- Antioquia (id=2)
('Medellín',       2,2500000,  1, 1495, '4'),
('Bello',          2, 480000,  0, 1480, '4'),
('Itagüí',         2, 280000,  0, 1600, '4'),
('Envigado',       2, 220000,  0, 1580, '4'),
('Rionegro',       2,  85000,  0, 2125, '4'),
-- Cundinamarca (id=3)
('Bogotá',         3,8000000,  1, 2600, '1'),
('Soacha',         3, 700000,  0, 2565, '1'),
('Chía',           3, 130000,  0, 2562, '1'),
('Zipaquirá',      3, 125000,  0, 2652, '1'),
-- Atlántico (id=4)
('Barranquilla',   4,1200000,  1, 18,   '5'),
('Soledad',        4, 700000,  0, 6,    '5'),
('Malambo',        4,  90000,  0, 9,    '5'),
-- Valle del Cauca (id=5)
('Cali',           5,2200000,  1, 995,  '2'),
('Buenaventura',   5, 390000,  0, 7,    '2'),
('Palmira',        5, 310000,  0, 1001, '2'),
('Tuluá',          5, 210000,  0, 967,  '2'),
-- Bolívar (id=6)
('Cartagena',      6,1000000,  1, 2,    '5'),
('Magangué',       6,  95000,  0, 20,   '5'),
-- Nariño (id=7)
('Pasto',          7, 450000,  1, 2527, '2'),
('Ipiales',        7,  85000,  0, 2898, '2'),
-- Meta (id=8)
('Villavicencio',  8, 530000,  1, 467,  '8'),
('Acacías',        8,  80000,  0, 758,  '8'),
-- Amazonas (id=9)
('Leticia',        9,  45000,  1, 82,   '8'),
-- Córdoba (id=10)
('Montería',      10, 480000,  1, 18,   '4'),
('Lorica',        10,  75000,  0, 15,   '4');

-- ============================================================
-- DATOS — USUARIOS (para practicar JOINs más complejos)
-- ============================================================

INSERT INTO usuarios (nombre, email, id_municipio, activo, fecha_registro) VALUES
('Carlos Gómez',    'cgomez@email.com',    1, 1, '2023-01-15'),
('Ana Martínez',    'amartinez@email.com', 2, 1, '2023-02-20'),
('Pedro Rojas',     'projas@email.com',    1, 0, '2022-11-10'),
('Laura Sánchez',   'lsanchez@email.com',  9, 1, '2023-03-05'),
('Mateo Torres',    'mtorres@email.com',   14, 1, '2023-04-18'),
('Valentina Cruz',  'vcruz@email.com',     14, 1, '2022-09-30'),
('Andrés Vargas',   'avargas@email.com',   4, 0, '2023-05-12'),
('Camila Díaz',     'cdiaz@email.com',     21, 1, '2023-06-01'),
('Santiago Mora',   'smora@email.com',     3, 1, '2022-12-25'),
('Isabella Ruiz',   'iruiz@email.com',     18, 1, '2023-07-14'),
('Felipe Herrera',  'fherrera@email.com',  NULL, 1, '2023-08-08'), -- sin municipio asignado
('Sofía Jiménez',   'sjimenez@email.com',  NULL, 0, '2023-09-22'); -- sin municipio asignado


-- ============================================================
-- ============================================================
--  EJERCICIOS DE PRÁCTICA
-- ============================================================
-- ============================================================


-- ============================================================
-- NIVEL 1 — BÁSICO: SELECT, WHERE, ORDER BY
-- ============================================================

-- EJ-01: Listar todos los departamentos ordenados por nombre
SELECT * FROM departamentos ORDER BY nombre;

-- EJ-02: Municipios de Santander ordenados por población descendente
SELECT nombre, poblacion, altitud_msnm
FROM municipios
WHERE id_departamento = 1
ORDER BY poblacion DESC;

-- EJ-03: Solo las capitales de todo el país
SELECT nombre, poblacion
FROM municipios
WHERE es_capital = 1
ORDER BY poblacion DESC;

-- EJ-04: Municipios con más de 500.000 habitantes
SELECT nombre, poblacion
FROM municipios
WHERE poblacion > 500000
ORDER BY poblacion DESC;

-- EJ-05: Municipios cuyo nombre empieza con 'B'
SELECT nombre, poblacion FROM municipios
WHERE nombre LIKE 'B%';


-- ============================================================
-- NIVEL 2 — MEDIO: JOIN, GROUP BY, HAVING
-- ============================================================

-- EJ-06: Municipio con su departamento y región (INNER JOIN)
SELECT
    m.nombre        AS municipio,
    d.nombre        AS departamento,
    d.region,
    m.poblacion,
    m.es_capital
FROM municipios m
INNER JOIN departamentos d ON m.id_departamento = d.id_departamento
ORDER BY d.nombre, m.poblacion DESC;

-- EJ-07: Cuántos municipios tiene cada departamento (GROUP BY)
SELECT
    d.nombre               AS departamento,
    COUNT(m.id_municipio)  AS total_municipios,
    SUM(m.poblacion)       AS poblacion_total
FROM departamentos d
LEFT JOIN municipios m ON d.id_departamento = m.id_departamento
GROUP BY d.id_departamento, d.nombre
ORDER BY total_municipios DESC;

-- EJ-08: Departamentos con más de 4 municipios registrados (HAVING)
SELECT
    d.nombre              AS departamento,
    COUNT(m.id_municipio) AS total_municipios
FROM departamentos d
INNER JOIN municipios m ON d.id_departamento = m.id_departamento
GROUP BY d.id_departamento, d.nombre
HAVING total_municipios > 4
ORDER BY total_municipios DESC;

-- EJ-09: Población promedio, máxima y mínima por departamento
SELECT
    d.nombre             AS departamento,
    ROUND(AVG(m.poblacion), 0) AS promedio,
    MAX(m.poblacion)           AS maximo,
    MIN(m.poblacion)           AS minimo
FROM departamentos d
INNER JOIN municipios m ON d.id_departamento = m.id_departamento
GROUP BY d.id_departamento, d.nombre
ORDER BY promedio DESC;

-- EJ-10: Usuarios con su municipio y departamento (JOIN triple)
SELECT
    u.nombre      AS usuario,
    u.email,
    m.nombre      AS municipio,
    d.nombre      AS departamento
FROM usuarios u
INNER JOIN municipios m    ON u.id_municipio    = m.id_municipio
INNER JOIN departamentos d ON m.id_departamento = d.id_departamento
WHERE u.activo = 1
ORDER BY d.nombre, m.nombre;

-- EJ-11: Usuarios SIN municipio asignado (LEFT JOIN + NULL)
SELECT u.nombre, u.email, u.fecha_registro
FROM usuarios u
LEFT JOIN municipios m ON u.id_municipio = m.id_municipio
WHERE m.id_municipio IS NULL;


-- ============================================================
-- NIVEL 3 — AVANZADO: SUBCONSULTAS, FUNCIONES, CASOS
-- ============================================================

-- EJ-12: Municipio más poblado de cada departamento (subconsulta)
SELECT
    d.nombre  AS departamento,
    m.nombre  AS municipio_mas_poblado,
    m.poblacion
FROM municipios m
INNER JOIN departamentos d ON m.id_departamento = d.id_departamento
WHERE m.poblacion = (
    SELECT MAX(m2.poblacion)
    FROM municipios m2
    WHERE m2.id_departamento = m.id_departamento
)
ORDER BY m.poblacion DESC;

-- EJ-13: Municipios con población mayor al promedio nacional
SELECT
    m.nombre      AS municipio,
    d.nombre      AS departamento,
    m.poblacion,
    ROUND((SELECT AVG(poblacion) FROM municipios), 0) AS promedio_nacional
FROM municipios m
INNER JOIN departamentos d ON m.id_departamento = d.id_departamento
WHERE m.poblacion > (SELECT AVG(poblacion) FROM municipios)
ORDER BY m.poblacion DESC;

-- EJ-14: Ranking de municipios por departamento con ROW_NUMBER
SELECT
    d.nombre  AS departamento,
    m.nombre  AS municipio,
    m.poblacion,
    ROW_NUMBER() OVER (
        PARTITION BY m.id_departamento
        ORDER BY m.poblacion DESC
    ) AS ranking_en_departamento
FROM municipios m
INNER JOIN departamentos d ON m.id_departamento = d.id_departamento;

-- EJ-15: CASE — Clasificar municipios por tamaño
SELECT
    m.nombre,
    m.poblacion,
    CASE
        WHEN m.poblacion >= 1000000 THEN 'Metrópoli'
        WHEN m.poblacion >= 500000  THEN 'Ciudad grande'
        WHEN m.poblacion >= 100000  THEN 'Ciudad mediana'
        WHEN m.poblacion >= 50000   THEN 'Ciudad pequeña'
        ELSE 'Municipio'
    END AS clasificacion
FROM municipios m
ORDER BY m.poblacion DESC;

-- EJ-16: Porcentaje de población de cada municipio respecto a su departamento
SELECT
    d.nombre  AS departamento,
    m.nombre  AS municipio,
    m.poblacion,
    ROUND(
        m.poblacion * 100.0 /
        SUM(m.poblacion) OVER (PARTITION BY m.id_departamento),
    1) AS porcentaje_depto
FROM municipios m
INNER JOIN departamentos d ON m.id_departamento = d.id_departamento
ORDER BY d.nombre, m.poblacion DESC;

-- EJ-17: Departamentos SIN usuarios registrados
SELECT d.nombre AS departamento
FROM departamentos d
WHERE d.id_departamento NOT IN (
    SELECT DISTINCT m.id_departamento
    FROM municipios m
    INNER JOIN usuarios u ON u.id_municipio = m.id_municipio
    WHERE u.id_municipio IS NOT NULL
);

-- EJ-18: Contar usuarios activos e inactivos por departamento
SELECT
    d.nombre                                    AS departamento,
    COUNT(CASE WHEN u.activo = 1 THEN 1 END)   AS usuarios_activos,
    COUNT(CASE WHEN u.activo = 0 THEN 1 END)   AS usuarios_inactivos,
    COUNT(u.id_usuario)                         AS total_usuarios
FROM departamentos d
LEFT JOIN municipios m ON d.id_departamento = m.id_departamento
LEFT JOIN usuarios u   ON m.id_municipio    = u.id_municipio
GROUP BY d.id_departamento, d.nombre
HAVING total_usuarios > 0
ORDER BY total_usuarios DESC;


-- ============================================================
-- NIVEL 4 — DDL: ALTER, INDEX, VISTAS
-- ============================================================

-- Agregar columna
ALTER TABLE municipios ADD COLUMN codigo_postal CHAR(6) AFTER nombre;

-- Crear índice para búsquedas rápidas por nombre
CREATE INDEX idx_municipio_nombre ON municipios(nombre);

-- Vista útil: municipios con toda su info
CREATE OR REPLACE VIEW v_municipios_completo AS
SELECT
    m.id_municipio,
    m.nombre        AS municipio,
    m.poblacion,
    m.altitud_msnm,
    m.es_capital,
    d.nombre        AS departamento,
    d.region,
    d.codigo_dane
FROM municipios m
INNER JOIN departamentos d ON m.id_departamento = d.id_departamento;

-- Consultar la vista
SELECT * FROM v_municipios_completo WHERE region = 'Andina' ORDER BY poblacion DESC;


-- ============================================================
-- CONSULTAS EXTRA — PARA IMPRESIONAR EN LA PRUEBA
-- ============================================================

-- Top 5 municipios más altos del país
SELECT nombre, altitud_msnm, poblacion
FROM municipios
ORDER BY altitud_msnm DESC
LIMIT 5;

-- Regiones y su población total acumulada
SELECT
    d.region,
    COUNT(DISTINCT d.id_departamento) AS num_departamentos,
    COUNT(m.id_municipio)             AS num_municipios,
    SUM(m.poblacion)                  AS poblacion_total
FROM departamentos d
LEFT JOIN municipios m ON d.id_departamento = m.id_departamento
GROUP BY d.region
ORDER BY poblacion_total DESC;

-- Municipios del área metropolitana de Bucaramanga
SELECT nombre, poblacion, altitud_msnm
FROM municipios
WHERE id_departamento = 1
  AND nombre IN ('Bucaramanga', 'Floridablanca', 'Girón', 'Piedecuesta')
ORDER BY poblacion DESC;
