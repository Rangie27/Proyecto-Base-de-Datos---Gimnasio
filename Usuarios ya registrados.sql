
TRUNCATE 
  asistencia, inscripcion, pago, clase, miembro, sala, instructor
RESTART IDENTITY CASCADE;

-- 2. INSERTAR DATOS "PADRE" (Nivel 0 - Sin dependencias)

-- Insertar Salas
INSERT INTO sala (nombre, capacidad) VALUES
('Sala A - Yoga/Zumba', 25),
('Sala B - CrossFit', 20),
('Área de Musculación', 50);

-- Insertar Instructores
INSERT INTO instructor (nombre, especialidad, telefono, email) VALUES
('Ana Torres', 'Yoga', '+525511223344', 'ana.torres@gym.com'),
('Carlos Ruiz', 'Musculación', '+525522334455', 'carlos.ruiz@gym.com'),
('Brenda Mendoza', 'CrossFit', '+525533445566', 'brenda.mendoza@gym.com'),
('David Luna', 'Zumba', '+525544556677', 'david.luna@gym.com');

-- Insertar Miembros
INSERT INTO miembro (nombre, apellido_paterno, apellido_materno, telefono, correo, tipo_membresia, activo) VALUES
('Laura', 'Gómez', 'Pérez', '+525512345678', 'laura.gomez@mail.com', 'PERMANENTE', TRUE),
('Miguel', 'Hernández', 'Soto', '+525587654321', 'miguel.hernandez@mail.com', 'TEMPORAL', TRUE),
('Sofía', 'Martínez', NULL, '+525598765432', 'sofia.martinez@mail.com', 'PERMANENTE', TRUE),
('Pedro', 'García', 'López', '+525545678901', 'pedro.garcia@mail.com', 'PERMANENTE', FALSE),
('Elena', 'Díaz', 'Ramos', '+525578901234', 'elena.diaz@mail.com', 'TEMPORAL', TRUE);

-- 3. INSERTAR DATOS "HIJOS" (Nivel 1 - Dependen de Nivel 0)

-- Insertar Clases (usa los IDs de Sala e Instructor creados arriba)
-- (Sala 1='Yoga', 2='CrossFit', 3='Musculación')
-- (Instructor 1='Ana', 2='Carlos', 3='Brenda', 4='David')
INSERT INTO clase (nombre, horario, cupo_max, sala_id, instructor_id) VALUES
('Yoga Matutino', 'L-M-V 07:00-08:00', 25, 1, 1), -- Ana en Sala Yoga
('CrossFit Nocturno', 'L-M-V 20:00-21:00', 20, 2, 3), -- Brenda en Sala CrossFit
('Zumba Tarde', 'Mar-Jue 18:00-19:00', 25, 1, 4), -- David en Sala Yoga
('Musculación Asistida', 'L-V 17:00-19:00', 50, 3, 2); -- Carlos en Musculación

-- Insertar Pagos (usa los IDs de Miembro creados arriba)
-- (Miembro 1='Laura', 2='Miguel', 3='Sofía', 4='Pedro', 5='Elena')
INSERT INTO pago (miembro_id, monto, metodo_pago) VALUES
(1, 500.00, 'Tarjeta Crédito'), -- Laura
(2, 350.00, 'Efectivo'), -- Miguel
(3, 500.00, 'Tarjeta Débito'), -- Sofía
(4, 500.00, 'Efectivo'), -- Pedro (aunque esté inactivo, pagó)
(5, 350.00, 'Transferencia'); -- Elena

-- 4. INSERTAR DATOS "NIETOS" (Nivel 2 - Dependen de Nivel 1)

-- Insertar Inscripciones (conecta Miembros con Clases)
-- (Clase 1='Yoga', 2='CrossFit', 3='Zumba', 4='Musculación')
INSERT INTO inscripcion (miembro_id, clase_id, estado) VALUES
(1, 1, 'ACTIVO'), -- Laura en Yoga (ID Inscripción = 1)
(2, 2, 'ACTIVO'), -- Miguel en CrossFit (ID Inscripción = 2)
(3, 1, 'ACTIVO'), -- Sofía en Yoga (ID Inscripción = 3)
(4, 4, 'INACTIVO'), -- Pedro en Musculación (ID Inscripción = 4)
(5, 3, 'ACTIVO'); -- Elena en Zumba (ID Inscripción = 5)

-- 5. INSERTAR DATOS "BISNIETOS" (Nivel 3 - Dependen de Nivel 2)

-- Insertar Asistencias (usa los IDs de Inscripción creados arriba)
INSERT INTO asistencia (inscripcion_id, fecha, presente) VALUES
(1, '2025-11-03 07:05:00-06', TRUE), -- Laura asistió a Yoga
(2, '2025-11-03 20:00:00-06', TRUE), -- Miguel asistió a CrossFit
(3, '2025-11-03 07:02:00-06', TRUE), -- Sofía asistió a Yoga
(1, '2025-11-05 07:01:00-06', TRUE), -- Laura asistió a Yoga de nuevo
(2, '2025-11-05 20:00:00-06', FALSE), -- Miguel faltó a CrossFit
(5, '2025-11-04 18:03:00-06', TRUE); -- Elena asistió a Zumba

-- --- FIN DEL SCRIPT ---