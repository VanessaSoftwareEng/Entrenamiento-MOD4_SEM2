# 📚 Sistema de Gestión Académica Universitaria - Módulo 4 Semana 2

## 🎯 Objetivo
Diseñar y ejecutar una base de datos para gestionar:
- Estudiantes
- Docentes
- Cursos
- Inscripciones
- Calificaciones

Y realizar consultas complejas para análisis académico.

---

## 🛠️ Contenido del archivo `entrega_gestion_academica.sql`

### 🔹 Paso 1: Creación de la base de datos
- `CREATE DATABASE gestion_academica_universidad;`

### 🔹 Paso 2: Creación de tablas
- `estudiantes`
- `docentes`
- `cursos`
- `inscripciones`

### 🔹 Paso 3: Inserción de datos de prueba
- 5 estudiantes
- 3 docentes
- 4 cursos
- 8 inscripciones

### 🔹 Paso 4: Consultas básicas y manipulaciones
- JOIN entre estudiantes, inscripciones y cursos
- Cursos dictados por docentes con más de 5 años de experiencia
- Promedio de calificaciones por curso
- Estudiantes inscritos en más de un curso
- Agregado de columna `estado_academico`
- Uso de `ON DELETE SET NULL` / `CASCADE`
- Cursos con más de 2 estudiantes inscritos

### 🔹 Paso 5: Subconsultas y funciones
- Estudiantes con promedio superior al general
- Carreras con estudiantes en cursos de semestre ≥ 2
- Uso de funciones: `ROUND`, `SUM`, `MAX`, `MIN`, `COUNT`

### 🔹 Paso 6: Vistas
- `vista_historial_academico`: nombre del estudiante, curso, docente, semestre, calificación

### 🔹 Paso 7: Roles, permisos y transacciones
- Rol `revisor_academico` con permisos `SELECT` sobre la vista
- Revocación de permisos de modificación sobre `inscripciones`
- Simulación de transacción con `SAVEPOINT`, `ROLLBACK`, `COMMIT`

## 👩‍💻 Autor
**Vanessa Gomez Lopez**