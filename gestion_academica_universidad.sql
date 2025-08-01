/* PASO 1. Crear la base de datos */
CREATE DATABASE gestion_academica_universidad;

/* PASO 2. Crear las tablas */
/* la base de datos  creada */
USE gestion_academica_universidad;

/* Tabla: estudiantes */
CREATE TABLE estudiantes (
    id_estudiante INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    correo_electronico VARCHAR(100) NOT NULL,
    genero ENUM('Masculino', 'Femenino', 'Otro') NOT NULL,
    identificacion VARCHAR(20) UNIQUE NOT NULL,
    carrera VARCHAR(100) NOT NULL,
    fecha_nacimiento DATE NOT NULL,
    fecha_ingreso DATE NOT NULL
);

/* Tabla: docentes */
CREATE TABLE docentes (
    id_docente INT AUTO_INCREMENT PRIMARY KEY,
    nombre_completo VARCHAR(100) NOT NULL,
    correo_institucional VARCHAR(100) NOT NULL,
    departamento_academico VARCHAR(100) NOT NULL,
    anios_experiencia INT NOT NULL CHECK (anios_experiencia >= 0)
);

/* Tabla: cursos */
CREATE TABLE cursos (
    id_curso INT AUTO_INCREMENT PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    codigo VARCHAR(20) UNIQUE NOT NULL,
    creditos INT NOT NULL CHECK (creditos > 0),
    semestre INT NOT NULL CHECK (semestre BETWEEN 1 AND 12),
    id_docente INT NOT NULL,
    FOREIGN KEY (id_docente) REFERENCES docentes(id_docente)
);

/* Tabla: inscripciones */
CREATE TABLE inscripciones (
    id_inscripcion INT AUTO_INCREMENT PRIMARY KEY,
    id_estudiante INT NOT NULL,
    id_curso INT NOT NULL,
    fecha_inscripcion DATE NOT NULL,
    calificacion_final DECIMAL(4,2) CHECK (calificacion_final BETWEEN 0 AND 5),
    FOREIGN KEY (id_estudiante) REFERENCES estudiantes(id_estudiante),
    FOREIGN KEY (id_curso) REFERENCES cursos(id_curso)
);

/* PASO 3. Insertar 5 estudiantes, 3 docentes, 4 cursos y 8 inscripciones */
/* Insertar 5 estudiantes */
INSERT INTO estudiantes (nombre_completo, correo_electronico, genero, identificacion, carrera, fecha_nacimiento, fecha_ingreso)
VALUES 
('Laura Gómez', 'laura.gomez@email.com', 'Femenino', '123456789', 'Ingeniería de Sistemas', '2000-05-12', '2022-01-15'),
('Carlos Pérez', 'carlos.perez@email.com', 'Masculino', '987654321', 'Administración', '1999-09-22', '2021-07-20'),
('Mariana Ruiz', 'mariana.ruiz@email.com', 'Femenino', '111222333', 'Psicología', '2001-03-30', '2023-01-10'),
('Andrés Martínez', 'andres.martinez@email.com', 'Masculino', '444555666', 'Ingeniería Industrial', '1998-11-18', '2020-08-01'),
('Sofía Torres', 'sofia.torres@email.com', 'Femenino', '777888999', 'Diseño Gráfico', '2002-07-25', '2023-07-05');

/* Insertar 3 docentes */
INSERT INTO docentes (nombre_completo, correo_institucional, departamento_academico, anios_experiencia)
VALUES 
('Dra. Ana Torres', 'ana.torres@universidad.edu.co', 'Ingeniería', 5),
('Dr. Luis Ramírez', 'luis.ramirez@universidad.edu.co', 'Ciencias Económicas', 8),
('MSc. Paula Díaz', 'paula.diaz@universidad.edu.co', 'Psicología', 3);

/* Insertar 4 cursos */
INSERT INTO cursos (nombre, codigo, creditos, semestre, id_docente)
VALUES 
('Programación I', 'SIS101', 3, 1, 1),
('Contabilidad Básica', 'ADM201', 2, 2, 2),
('Psicología del Desarrollo', 'PSI105', 3, 1, 3),
('Diseño Digital', 'DIS301', 4, 3, 1);  

/* Insertar 8 inscrpciones distribuidad entre estudiantes y cursos */
INSERT INTO inscripciones (id_estudiante, id_curso, fecha_inscripcion, calificacion_final)
VALUES 
(1, 1, '2023-02-10', 4.5),
(2, 2, '2023-02-12', 3.8),
(3, 3, '2023-02-15', 4.2),
(4, 1, '2023-02-18', 2.9),
(5, 4, '2023-02-20', 3.5),
(1, 2, '2023-03-01', 4.1),
(2, 3, '2023-03-03', 3.7),
(3, 4, '2023-03-05', 4.9);

/* PASO 4. Consultas basicas y manipulacion */
/* 1. Obtener el listado de todos los estudiantes junto con sus inscripciones y cursos (JOIN) */
SELECT 
    e.nombre_completo AS estudiante,
    c.nombre AS curso,
    i.fecha_inscripcion,
    i.calificacion_final
FROM inscripciones i
JOIN estudiantes e ON i.id_estudiante = e.id_estudiante
JOIN cursos c ON i.id_curso = c.id_curso;

/* 2. Listar los cursos dictados por docentes con más de 5 años de experiencia */
SELECT 
    c.nombre AS curso,
    d.nombre_completo AS docente,
    d.anios_experiencia
FROM cursos c
JOIN docentes d ON c.id_docente = d.id_docente
WHERE d.anios_experiencia > 5;

/* 3. Obtener el promedio de calificaciones por curso (GROUP BY + AVG) */
SELECT 
    c.nombre AS curso,
    AVG(i.calificacion_final) AS promedio
FROM inscripciones i
JOIN cursos c ON i.id_curso = c.id_curso
GROUP BY c.nombre;

/* 4. Mostrar los estudiantes que están inscritos en más de un curso (HAVING COUNT(*) > 1) */
SELECT 
    e.nombre_completo,
    COUNT(i.id_inscripcion) AS total_inscripciones
FROM inscripciones i
JOIN estudiantes e ON i.id_estudiante = e.id_estudiante
GROUP BY e.id_estudiante
HAVING COUNT(i.id_inscripcion) > 1;

/* 5. Agregar una nueva columna estado_academico a la tabla estudiantes (ALTER TABLE) */
ALTER TABLE estudiantes
ADD estado_academico VARCHAR(50) DEFAULT 'Activo';

/* 6. Eliminar un docente y observar el efecto en la tabla cursos (uso de ON DELETE en FK) */
/* Eliminar FK actual (si es necesario) */
ALTER TABLE cursos DROP FOREIGN KEY cursos_ibfk_1;

/* Modificar columna para aceptar NULL */
ALTER TABLE cursos MODIFY id_docente INT;

/* Crear nuevamente la FK con ON DELETE SET NULL */
ALTER TABLE cursos
ADD CONSTRAINT fk_docente
FOREIGN KEY (id_docente) REFERENCES docentes(id_docente)
ON DELETE SET NULL;

/* 7. Consultar los cursos en los que se han inscrito más de 2 estudiantes (GROUP BY + COUNT + HAVING) */
SELECT 
    c.nombre AS curso,
    COUNT(i.id_estudiante) AS total_estudiantes
FROM inscripciones i
JOIN cursos c ON i.id_curso = c.id_curso
GROUP BY c.nombre
HAVING COUNT(i.id_estudiante) > 2;

/* PASO 5.	Subconsultas y funciones */
/* Obtener los estudiantes cuya calificación promedio es superior al promedio general (AVG() + subconsulta) */
SELECT 
    e.nombre_completo,
    AVG(i.calificacion_final) AS promedio_estudiante
FROM inscripciones i
JOIN estudiantes e ON i.id_estudiante = e.id_estudiante
GROUP BY e.id_estudiante
HAVING AVG(i.calificacion_final) > (
    SELECT AVG(calificacion_final) FROM inscripciones
);

/* Mostrar los nombres de las carreras con estudiantes inscritos en cursos del semestre 2 o posterior (IN o EXISTS) */
/* IN */
SELECT DISTINCT e.carrera
FROM estudiantes e
WHERE e.id_estudiante IN (
    SELECT i.id_estudiante
    FROM inscripciones i
    JOIN cursos c ON i.id_curso = c.id_curso
    WHERE c.semestre >= 2
);

/* EXISTS */
SELECT DISTINCT e.carrera
FROM estudiantes e
WHERE EXISTS (
    SELECT 1
    FROM inscripciones i
    JOIN cursos c ON i.id_curso = c.id_curso
    WHERE i.id_estudiante = e.id_estudiante AND c.semestre >= 2
);

/* Utiliza funciones como ROUND, SUM, MAX, MIN y COUNT para explorar distintos indicadores del sistema */
/* Promedio general redondeado a 2 decimales */
SELECT ROUND(AVG(calificacion_final), 2) AS promedio_general FROM inscripciones;

/* Total de inscripciones */
SELECT COUNT(*) AS total_inscripciones FROM inscripciones;

/* Calificación máxima y mínima */
SELECT 
    MAX(calificacion_final) AS calificacion_maxima,
    MIN(calificacion_final) AS calificacion_minima
FROM inscripciones;

/* Suma de créditos por estudiante (si quieres saber cuántos ha inscrito cada uno) */
SELECT 
    e.nombre_completo,
    SUM(c.creditos) AS total_creditos
FROM inscripciones i
JOIN estudiantes e ON i.id_estudiante = e.id_estudiante
JOIN cursos c ON i.id_curso = c.id_curso
GROUP BY e.id_estudiante;

/* PASO  6. Crear una vista */
CREATE VIEW vista_historial_academico AS
SELECT 
    e.nombre_completo AS nombre_estudiante,
    c.nombre AS nombre_curso,
    d.nombre_completo AS nombre_docente,
    c.semestre,
    i.calificacion_final
FROM inscripciones i
JOIN estudiantes e ON i.id_estudiante = e.id_estudiante
JOIN cursos c ON i.id_curso = c.id_curso
JOIN docentes d ON c.id_docente = d.id_docente;

/* PASO 7. Control de acceso y transacciones */
/* 1. Asigna permisos de solo lectura a un rol llamado revisor_academico sobre la vista vista_historial_academico (GRANT SELECT)./li> */
/* Crear el rol (si tu sistema lo soporta) */
CREATE ROLE revisor_academico;

/* Conceder permisos de solo lectura sobre la vista */
GRANT SELECT ON vista_historial_academico TO revisor_academico;

/* 2. Revoca los permisos de modificación de datos sobre la tabla inscripciones a este rol (REVOKE) */
/*CREATE ROLE IF NOT EXISTS revisor_academico; */
GRANT INSERT, UPDATE, DELETE ON inscripciones TO revisor_academico;
REVOKE INSERT, UPDATE, DELETE ON inscripciones FROM revisor_academico;

/* 3. Simula una operación de actualización de calificaciones usando BEGIN, SAVEPOINT, ROLLBACK y COMMIT */
/* Iniciar la transacción */
START TRANSACTION;

/* Actualizar calificación de un estudiante (1) */
UPDATE inscripciones
SET calificacion_final = 4.9
WHERE id_inscripcion = 1;

/* Crear un punto de guardado */
SAVEPOINT antes_de_segundo_cambio;

/* Actualizar otra calificación (2) */
UPDATE inscripciones
SET calificacion_final = 2.5
WHERE id_inscripcion = 2;

/* Algo sale mal... revertimos el segundo cambio */
ROLLBACK TO antes_de_segundo_cambio;

/* Confirmamos la transacción (solo se guarda el primer cambio) */
COMMIT;
