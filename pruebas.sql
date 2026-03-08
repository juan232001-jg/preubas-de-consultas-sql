-- ============================================================
-- BASE DE DATOS DE COLOMBIA
-- PRÁCTICA SQL PARA DESARROLLADOR JUNIOR
-- Este archivo crea una base de datos con departamentos,
-- municipios y usuarios para practicar consultas SQL.
-- ============================================================


-- ------------------------------------------------------------
-- ELIMINAR LA BASE DE DATOS SI YA EXISTE
-- Esto evita errores si ya habías creado la base antes
-- ------------------------------------------------------------
DROP DATABASE IF EXISTS colombia_db;


-- ------------------------------------------------------------
-- CREAR BASE DE DATOS
-- utf8mb4 permite guardar caracteres especiales y emojis
-- ------------------------------------------------------------
CREATE DATABASE colombia_db
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;


-- ------------------------------------------------------------
-- INDICAR QUE VAMOS A TRABAJAR SOBRE ESTA BASE DE DATOS
-- ------------------------------------------------------------
USE colombia_db;



-- ============================================================
-- CREACIÓN DE TABLAS
-- ============================================================



-- ------------------------------------------------------------
-- TABLA: departamentos
-- Guarda información básica de los departamentos de Colombia
-- ------------------------------------------------------------
CREATE TABLE departamentos (

    -- Identificador único del departamento
    id_departamento INT AUTO_INCREMENT PRIMARY KEY,

    -- Nombre del departamento
    nombre VARCHAR(100) NOT NULL,

    -- Código oficial del DANE (ej: 68 Santander)
    codigo_dane CHAR(2) UNIQUE NOT NULL,

    -- Región del país donde se encuentra
    region ENUM(
        'Andina',
        'Caribe',
        'Pacífico',
        'Orinoquía',
        'Amazónica'
    ) NOT NULL,

    -- Área en kilómetros cuadrados
    area_km2 DECIMAL(10,2),

    -- Fecha de creación del departamento
    fecha_creacion DATE
);



-- ------------------------------------------------------------
-- TABLA: municipios
-- Contiene los municipios de cada departamento
-- ------------------------------------------------------------
CREATE TABLE municipios (

    -- Identificador único del municipio
    id_municipio INT AUTO_INCREMENT PRIMARY KEY,

    -- Nombre del municipio
    nombre VARCHAR(100) NOT NULL,

    -- ID del departamento al que pertenece
    id_departamento INT NOT NULL,

    -- Cantidad de habitantes
    poblacion INT DEFAULT 0,

    -- Indica si el municipio es capital del departamento
    -- 1 = Sí
    -- 0 = No
    es_capital TINYINT(1) DEFAULT 0,

    -- Altitud sobre el nivel del mar
    altitud_msnm INT,

    -- Código telefónico del área
    telefono_area CHAR(3),

    -- Relación con la tabla departamentos
    -- Garantiza que el municipio pertenezca a un departamento válido
    FOREIGN KEY (id_departamento)
        REFERENCES departamentos(id_departamento)
);



-- ------------------------------------------------------------
-- TABLA: usuarios
-- Simula personas registradas en el sistema
-- ------------------------------------------------------------
CREATE TABLE usuarios (

    -- ID único del usuario
    id_usuario INT AUTO_INCREMENT PRIMARY KEY,

    -- Nombre del usuario
    nombre VARCHAR(100) NOT NULL,

    -- Correo electrónico único
    email VARCHAR(150) UNIQUE NOT NULL,

    -- Municipio donde vive el usuario
    id_municipio INT,

    -- Estado del usuario
    -- 1 = activo
    -- 0 = inactivo
    activo TINYINT(1) DEFAULT 1,

    -- Fecha de registro del usuario
    fecha_registro DATE,

    -- Relación con la tabla municipios
    FOREIGN KEY (id_municipio)
        REFERENCES municipios(id_municipio)
);



-- ============================================================
-- INSERCIÓN DE DATOS
-- Aquí agregamos información para poder hacer consultas
-- ============================================================



-- ------------------------------------------------------------
-- INSERTAR DEPARTAMENTOS
-- Cada fila representa un departamento colombiano
-- ------------------------------------------------------------
INSERT INTO departamentos
(nombre, codigo_dane, region, area_km2, fecha_creacion)
VALUES

('Santander',       '68', 'Andina',   30537.00, '1857-05-13'),
('Antioquia',       '05', 'Andina',   63612.00, '1886-08-05'),
('Cundinamarca',    '25', 'Andina',   24210.00, '1886-08-05'),
('Atlántico',       '08', 'Caribe',    3388.00, '1905-04-11'),
('Valle del Cauca', '76', 'Pacífico', 22140.00, '1910-04-16');



-- ------------------------------------------------------------
-- INSERTAR MUNICIPIOS
-- Cada municipio está asociado a un departamento
-- mediante id_departamento
-- ------------------------------------------------------------
INSERT INTO municipios
(nombre, id_departamento, poblacion, es_capital, altitud_msnm, telefono_area)
VALUES

-- Municipios de Santander
('Bucaramanga',  1, 605000, 1,  959, '7'),
('Floridablanca',1, 280000, 0,  925, '7'),
('Girón',        1, 185000, 0,  775, '7'),
('Piedecuesta',  1, 165000, 0, 1020, '7'),
('San Gil',      1,  46000, 0, 1114, '7'),

-- Municipios de Antioquia
('Medellín', 2, 2500000, 1, 1495, '4'),
('Bello',    2,  480000, 0, 1480, '4'),
('Envigado', 2,  220000, 0, 1580, '4'),

-- Municipios de Cundinamarca
('Bogotá', 3, 8000000, 1, 2600, '1'),
('Soacha', 3,  700000, 0, 2565, '1');



-- ------------------------------------------------------------
-- INSERTAR USUARIOS
-- Cada usuario puede estar asociado a un municipio
-- ------------------------------------------------------------
INSERT INTO usuarios
(nombre, email, id_municipio, activo, fecha_registro)
VALUES

('Carlos Gómez',  'cgomez@email.com',    1, 1, '2023-01-15'),
('Ana Martínez',  'amartinez@email.com', 2, 1, '2023-02-20'),
('Pedro Rojas',   'projas@email.com',    1, 0, '2022-11-10'),
('Laura Sánchez', 'lsanchez@email.com',  6, 1, '2023-03-05'),
('Mateo Torres',  'mtorres@email.com',   9, 1, '2023-04-18');



-- ============================================================
-- EJEMPLOS DE CONSULTAS SQL
-- Estas consultas sirven para practicar SELECT
-- ============================================================



-- ------------------------------------------------------------
-- Mostrar todos los departamentos ordenados por nombre
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Una fila por cada departamento registrado, ordenados
--   de la A a la Z. Verás todas las columnas: id, nombre,
--   codigo_dane, region, area_km2 y fecha_creacion.
--
--   Ejemplo de resultado:
--   | id | nombre          | codigo_dane | region   | ...
--   |----|-----------------|-------------|----------|----
--   |  2 | Antioquia       | 05          | Andina   | ...
--   |  3 | Cundinamarca    | 25          | Andina   | ...
--   |  1 | Santander       | 68          | Andina   | ...
--   ...
-- ------------------------------------------------------------
SELECT *
FROM departamentos
ORDER BY nombre;



-- ------------------------------------------------------------
-- Mostrar municipios con más de 500000 habitantes
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Solo los municipios grandes. Con los datos actuales
--   aparecerán: Bogotá, Medellín, Bucaramanga y Soacha.
--   Dos columnas: nombre y poblacion, ordenados del más
--   poblado al menos poblado.
--
--   Ejemplo de resultado:
--   | nombre       | poblacion |
--   |--------------|-----------|
--   | Bogotá       | 8000000   |
--   | Medellín     | 2500000   |
--   | Soacha       |  700000   |
--   | Bucaramanga  |  605000   |
-- ------------------------------------------------------------
SELECT nombre, poblacion
FROM municipios
WHERE poblacion > 500000
ORDER BY poblacion DESC;



-- ------------------------------------------------------------
-- Mostrar las capitales de los departamentos
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Solo los municipios donde es_capital = 1.
--   Con los datos actuales devuelve 3 filas:
--   Bucaramanga, Medellín y Bogotá.
--   Dos columnas: nombre y poblacion.
--
--   Ejemplo de resultado:
--   | nombre      | poblacion |
--   |-------------|-----------|
--   | Bucaramanga |  605000   |
--   | Medellín    | 2500000   |
--   | Bogotá      | 8000000   |
-- ------------------------------------------------------------
SELECT nombre, poblacion
FROM municipios
WHERE es_capital = 1;



-- ------------------------------------------------------------
-- Mostrar usuarios activos
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Los usuarios donde activo = 1.
--   Pedro Rojas NO aparece porque su activo = 0.
--   Dos columnas: nombre y email.
--
--   Ejemplo de resultado:
--   | nombre         | email                  |
--   |----------------|------------------------|
--   | Carlos Gómez   | cgomez@email.com       |
--   | Ana Martínez   | amartinez@email.com    |
--   | Laura Sánchez  | lsanchez@email.com     |
--   | Mateo Torres   | mtorres@email.com      |
-- ------------------------------------------------------------
SELECT nombre, email
FROM usuarios
WHERE activo = 1;



-- ------------------------------------------------------------
-- Mostrar usuarios con su municipio
-- JOIN permite combinar información de varias tablas
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Combina las tablas usuarios y municipios usando el
--   id_municipio como puente. Devuelve el nombre del usuario
--   junto al nombre de su municipio. Solo aparecen usuarios
--   que tienen un municipio asignado (INNER JOIN).
--
--   Ejemplo de resultado:
--   | usuario        | municipio     |
--   |----------------|---------------|
--   | Carlos Gómez   | Bucaramanga   |
--   | Pedro Rojas    | Bucaramanga   |
--   | Ana Martínez   | Floridablanca |
--   | Laura Sánchez  | Medellín      |
--   | Mateo Torres   | Bogotá        |
-- ------------------------------------------------------------
SELECT
    u.nombre AS usuario,
    m.nombre AS municipio
FROM usuarios u
INNER JOIN municipios m
ON u.id_municipio = m.id_municipio;



-- ============================================================
-- CONSULTAS AVANZADAS PARA ENTREVISTA
-- ============================================================


-- ------------------------------------------------------------
-- EJ-19
-- Top 3 municipios más poblados de cada departamento
-- Demuestra uso de WINDOW FUNCTIONS
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Una tabla con hasta 3 municipios por departamento,
--   ordenados por población dentro de cada uno.
--   La columna "ranking" muestra la posición (1, 2 o 3).
--   Si un departamento tiene menos de 3 municipios,
--   devuelve los que tenga.
--
--   Ejemplo de resultado:
--   | departamento | municipio     | poblacion | ranking |
--   |--------------|---------------|-----------|---------|
--   | Antioquia    | Medellín      | 2500000   |    1    |
--   | Antioquia    | Bello         |  480000   |    2    |
--   | Antioquia    | Envigado      |  220000   |    3    |
--   | Cundinamarca | Bogotá        | 8000000   |    1    |
--   | Cundinamarca | Soacha        |  700000   |    2    |
--   | Santander    | Bucaramanga   |  605000   |    1    |
--   | Santander    | Floridablanca |  280000   |    2    |
--   | Santander    | Girón         |  185000   |    3    |
-- ------------------------------------------------------------
SELECT *
FROM (
    SELECT
        d.nombre AS departamento,
        m.nombre AS municipio,
        m.poblacion,
        ROW_NUMBER() OVER (
            PARTITION BY m.id_departamento
            ORDER BY m.poblacion DESC
        ) AS ranking
    FROM municipios m
    JOIN departamentos d
    ON m.id_departamento = d.id_departamento
) t
WHERE ranking <= 3
ORDER BY departamento, ranking;



-- ------------------------------------------------------------
-- EJ-20
-- Porcentaje de población que representa cada municipio
-- dentro del país
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Tres columnas: nombre del municipio, su población,
--   y qué porcentaje representa del total nacional.
--   La suma de todos los porcentajes debe dar 100%.
--   Bogotá tendrá el porcentaje más alto (~56%).
--
--   Ejemplo de resultado:
--   | nombre       | poblacion | porcentaje_nacional |
--   |--------------|-----------|---------------------|
--   | Bogotá       | 8000000   |        56.34        |
--   | Medellín     | 2500000   |        17.61        |
--   | Soacha       |  700000   |         4.93        |
--   | Bucaramanga  |  605000   |         4.26        |
--   | Bello        |  480000   |         3.38        |
--   ...
-- ------------------------------------------------------------
SELECT
    nombre,
    poblacion,
    ROUND(
        poblacion * 100.0 /
        (SELECT SUM(poblacion) FROM municipios),
        2
    ) AS porcentaje_nacional
FROM municipios
ORDER BY porcentaje_nacional DESC;



-- ------------------------------------------------------------
-- EJ-21
-- Departamento con mayor población total
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   UNA SOLA FILA: el departamento cuya suma de población
--   de todos sus municipios sea la mayor.
--   Con los datos actuales devuelve Cundinamarca,
--   porque Bogotá (8M) + Soacha (700K) = 8.7M.
--
--   Ejemplo de resultado:
--   | nombre       | poblacion_total |
--   |--------------|-----------------|
--   | Cundinamarca |     8700000     |
-- ------------------------------------------------------------
SELECT
    d.nombre,
    SUM(m.poblacion) AS poblacion_total
FROM departamentos d
JOIN municipios m
ON d.id_departamento = m.id_departamento
GROUP BY d.id_departamento
ORDER BY poblacion_total DESC
LIMIT 1;



-- ------------------------------------------------------------
-- EJ-22
-- Municipios que tienen más usuarios registrados
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Lista de municipios con al menos un usuario,
--   ordenados de mayor a menor cantidad de usuarios.
--   Bucaramanga aparecerá primero (tiene 2: Carlos y Pedro).
--   Solo aparecen municipios que SÍ tienen usuarios.
--
--   Ejemplo de resultado:
--   | municipio     | total_usuarios |
--   |---------------|----------------|
--   | Bucaramanga   |       2        |
--   | Bogotá        |       1        |
--   | Floridablanca |       1        |
--   | Medellín      |       1        |
-- ------------------------------------------------------------
SELECT
    m.nombre AS municipio,
    COUNT(u.id_usuario) AS total_usuarios
FROM municipios m
JOIN usuarios u
ON m.id_municipio = u.id_municipio
GROUP BY m.id_municipio
ORDER BY total_usuarios DESC;



-- ------------------------------------------------------------
-- EJ-23
-- Municipios que no tienen usuarios registrados
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Los municipios que NO tienen ningún usuario vinculado.
--   Usa LEFT JOIN + WHERE IS NULL para detectar los
--   municipios "huérfanos" de usuarios.
--   Con los datos actuales: Girón, Piedecuesta, San Gil,
--   Bello, Envigado y Soacha.
--
--   Ejemplo de resultado:
--   | nombre      |
--   |-------------|
--   | Girón       |
--   | Piedecuesta |
--   | San Gil     |
--   | Bello       |
--   | Envigado    |
--   | Soacha      |
-- ------------------------------------------------------------
SELECT
    m.nombre
FROM municipios m
LEFT JOIN usuarios u
ON m.id_municipio = u.id_municipio
WHERE u.id_usuario IS NULL;



-- ------------------------------------------------------------
-- EJ-24
-- Usuarios más antiguos registrados en el sistema
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Los 5 usuarios con fecha_registro más antigua,
--   del más viejo al más reciente.
--   Con los datos actuales devuelve los 5 usuarios
--   porque solo hay 5 en total. El más antiguo es Pedro
--   Rojas (2022-11-10).
--
--   Ejemplo de resultado:
--   | nombre         | email                | fecha_registro |
--   |----------------|----------------------|----------------|
--   | Pedro Rojas    | projas@email.com     |   2022-11-10   |
--   | Carlos Gómez   | cgomez@email.com     |   2023-01-15   |
--   | Ana Martínez   | amartinez@email.com  |   2023-02-20   |
--   | Laura Sánchez  | lsanchez@email.com   |   2023-03-05   |
--   | Mateo Torres   | mtorres@email.com    |   2023-04-18   |
-- ------------------------------------------------------------
SELECT
    nombre,
    email,
    fecha_registro
FROM usuarios
ORDER BY fecha_registro
LIMIT 5;



-- ------------------------------------------------------------
-- EJ-25
-- Promedio de población de municipios por región
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Una fila por región con el promedio de población
--   de sus municipios. Útil para comparar regiones.
--   Con los datos actuales solo aparece la región Andina
--   porque todos los departamentos insertados son Andinos.
--
--   Ejemplo de resultado:
--   | region | promedio_poblacion |
--   |--------|--------------------|
--   | Andina |       1418100      |
--
--   (Si agregas más departamentos de otras regiones,
--    aparecerán más filas)
-- ------------------------------------------------------------
SELECT
    d.region,
    ROUND(AVG(m.poblacion), 0) AS promedio_poblacion
FROM municipios m
JOIN departamentos d
ON m.id_departamento = d.id_departamento
GROUP BY d.region
ORDER BY promedio_poblacion DESC;



-- ------------------------------------------------------------
-- EJ-26
-- Municipios con población mayor que el promedio
-- de su propio departamento
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Los municipios que "destacan" dentro de su propio
--   departamento. La subconsulta calcula el promedio
--   SOLO de los municipios del mismo departamento,
--   no el promedio nacional. Cada departamento tiene
--   su propio umbral de comparación.
--
--   Ejemplo de resultado:
--   | nombre      | poblacion | departamento |
--   |-------------|-----------|--------------|
--   | Bucaramanga |  605000   | Santander    |  ← promedio Santander ~256000
--   | Medellín    | 2500000   | Antioquia    |  ← promedio Antioquia ~1066666
--   | Bogotá      | 8000000   | Cundinamarca |  ← promedio Cundinamarca ~4350000
-- ------------------------------------------------------------
SELECT
    m.nombre,
    m.poblacion,
    d.nombre AS departamento
FROM municipios m
JOIN departamentos d
ON m.id_departamento = d.id_departamento
WHERE m.poblacion >
(
    SELECT AVG(m2.poblacion)
    FROM municipios m2
    WHERE m2.id_departamento = m.id_departamento
);



-- ------------------------------------------------------------
-- EJ-27
-- Cantidad de usuarios por región
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Cuántos usuarios hay en cada región del país.
--   Requiere cruzar 3 tablas: usuarios → municipios
--   → departamentos → agrupar por región.
--   Con los datos actuales todos los usuarios están
--   en la región Andina.
--
--   Ejemplo de resultado:
--   | region | total_usuarios |
--   |--------|----------------|
--   | Andina |       5        |
-- ------------------------------------------------------------
SELECT
    d.region,
    COUNT(u.id_usuario) AS total_usuarios
FROM usuarios u
JOIN municipios m
ON u.id_municipio = m.id_municipio
JOIN departamentos d
ON m.id_departamento = d.id_departamento
GROUP BY d.region
ORDER BY total_usuarios DESC;



-- ------------------------------------------------------------
-- EJ-28
-- Ranking nacional de municipios por población
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Todos los municipios con su posición en el ranking
--   nacional según población. A diferencia de ROW_NUMBER,
--   RANK() asigna el mismo número si hay empate, y salta
--   el siguiente número (ej: 1, 2, 2, 4).
--   Bogotá siempre será ranking 1.
--
--   Ejemplo de resultado:
--   | nombre        | poblacion | ranking_nacional |
--   |---------------|-----------|-----------------|
--   | Bogotá        | 8000000   |        1        |
--   | Medellín      | 2500000   |        2        |
--   | Soacha        |  700000   |        3        |
--   | Bucaramanga   |  605000   |        4        |
--   | Bello         |  480000   |        5        |
--   ...
-- ------------------------------------------------------------
SELECT
    nombre,
    poblacion,
    RANK() OVER (ORDER BY poblacion DESC) AS ranking_nacional
FROM municipios;



-- ------------------------------------------------------------
-- EJ-29
-- Diferencia de población entre municipios
-- dentro del mismo departamento
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   Para cada municipio muestra cuántos habitantes más
--   tiene respecto al siguiente más pequeño del mismo
--   departamento. LAG() trae el valor de la fila anterior.
--   El municipio más poblado de cada depto tendrá NULL
--   en "poblacion_anterior" porque no hay nadie antes.
--
--   Ejemplo de resultado (Santander):
--   | nombre        | departamento | poblacion | poblacion_anterior | diferencia |
--   |---------------|--------------|-----------|--------------------|------------|
--   | Bucaramanga   | Santander    |  605000   |       NULL         |    NULL    |
--   | Floridablanca | Santander    |  280000   |      605000        |  -325000   |
--   | Girón         | Santander    |  185000   |      280000        |   -95000   |
--   | Piedecuesta   | Santander    |  165000   |      185000        |   -20000   |
--   | San Gil       | Santander    |   46000   |      165000        |  -119000   |
-- ------------------------------------------------------------
SELECT
    m.nombre,
    d.nombre AS departamento,
    m.poblacion,
    LAG(m.poblacion) OVER (
        PARTITION BY m.id_departamento
        ORDER BY m.poblacion DESC
    ) AS poblacion_anterior,
    m.poblacion -
    LAG(m.poblacion) OVER (
        PARTITION BY m.id_departamento
        ORDER BY m.poblacion DESC
    ) AS diferencia
FROM municipios m
JOIN departamentos d
ON m.id_departamento = d.id_departamento;



-- ------------------------------------------------------------
-- EJ-30
-- Municipios con mayor altitud por departamento
-- ------------------------------------------------------------
-- QUÉ DEVUELVE:
--   El municipio MÁS ALTO (mayor altitud_msnm) de cada
--   departamento. Usa una subconsulta correlacionada que
--   busca el MAX de altitud dentro del mismo departamento.
--   Devuelve UNA fila por departamento, salvo empate.
--
--   Ejemplo de resultado:
--   | departamento | municipio   | altitud_msnm |
--   |--------------|-------------|--------------|
--   | Santander    | San Gil     |     1114     |
--   | Antioquia    | Envigado    |     1580     |
--   | Cundinamarca | Bogotá      |     2600     |
--
--   NOTA: Cundinamarca gana el ranking nacional
--   de altitud con Bogotá a 2600 msnm.
-- ------------------------------------------------------------
SELECT
    d.nombre AS departamento,
    m.nombre AS municipio,
    m.altitud_msnm
FROM municipios m
JOIN departamentos d
ON m.id_departamento = d.id_departamento
WHERE m.altitud_msnm =
(
    SELECT MAX(m2.altitud_msnm)
    FROM municipios m2
    WHERE m2.id_departamento = m.id_departamento
);
