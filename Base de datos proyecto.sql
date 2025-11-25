DROP TABLE IF EXISTS asistencia CASCADE;
DROP TABLE IF EXISTS inscripcion CASCADE;
DROP TABLE IF EXISTS clase CASCADE;
DROP TABLE IF EXISTS instructor CASCADE;
DROP TABLE IF EXISTS sala CASCADE;
DROP TABLE IF EXISTS doc_miembro_atributos CASCADE;
DROP TABLE IF EXISTS miembro CASCADE;

CREATE TABLE miembro (
  id_miembro SERIAL PRIMARY KEY,
  nombre VARCHAR(60) NOT NULL CHECK (char_length(nombre) > 1),
  apellido_paterno VARCHAR(60) NOT NULL CHECK (char_length(apellido_paterno) > 1),
  apellido_materno VARCHAR(60),
  telefono VARCHAR(25),
  correo VARCHAR(255) NOT NULL UNIQUE,
  
  tipo_membresia VARCHAR(20) NOT NULL DEFAULT 'TEMPORAL' CHECK (tipo_membresia IN ('TEMPORAL','PERMANENTE')),
  fecha_registro TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  activo BOOLEAN NOT NULL DEFAULT TRUE,
  full_name TEXT GENERATED ALWAYS AS (
    nombre || ' ' || apellido_paterno || COALESCE(' ' || apellido_materno, '')
  ) STORED
);


ALTER TABLE miembro --Sirve para modificar la estructura de una tabla ya hecha. 
  ADD CONSTRAINT chk_miembro_correo_format CHECK (
    correo ~* '^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$'
  ),
  ADD CONSTRAINT chk_miembro_telefono_format CHECK (
    telefono IS NULL OR telefono ~ '^\+?[0-9]{7,15}$'
  ),
  ADD CONSTRAINT chk_miembro_fecha_registro CHECK (fecha_registro <= now());


--iNDICES 
CREATE INDEX IF NOT EXISTS idx_miembro_correo ON miembro (correo);
CREATE INDEX IF NOT EXISTS idx_miembro_activo ON miembro (activo);


--Tablas siguientes 
CREATE TABLE sala (
  id_sala SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL UNIQUE,
  capacidad INTEGER NOT NULL CHECK (capacidad > 0)
);


CREATE TABLE instructor (
  id_instructor SERIAL PRIMARY KEY,
  nombre VARCHAR(100) NOT NULL,
  especialidad VARCHAR(100),
  telefono VARCHAR(25),
  email VARCHAR(255)
);


CREATE TABLE clase (
  id_clase SERIAL PRIMARY KEY,
  nombre VARCHAR(150) NOT NULL,
  horario VARCHAR(100) NOT NULL,
  cupo_max INTEGER NOT NULL CHECK (cupo_max > 0),
  sala_id INTEGER NOT NULL,
  instructor_id INTEGER NOT NULL,
  CONSTRAINT fk_clase_sala FOREIGN KEY (sala_id) REFERENCES sala(id_sala) ON UPDATE CASCADE ON DELETE RESTRICT, --ON UPDATE CASCADE se refiere a que si se actualiza un miembro de la tabla padre entonces se actualizará automaticamente el valor correspondiente 
  CONSTRAINT fk_clase_instructor FOREIGN KEY (instructor_id) REFERENCES instructor(id_instructor) ON UPDATE CASCADE ON DELETE RESTRICT
);


CREATE TABLE IF NOT EXISTS pago (
  id_pago SERIAL PRIMARY KEY,
  miembro_id INTEGER NOT NULL,
  inscripcion_id INTEGER, -- opcional: relaciona el pago con una inscripción concreta
  fecha_pago TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  monto NUMERIC(10,2) NOT NULL CHECK (monto >= 0),
  metodo_pago VARCHAR(50),
  referencia VARCHAR(100),
  notas TEXT
);

CREATE TABLE inscripcion (
  id_inscripcion SERIAL PRIMARY KEY,
  miembro_id INTEGER NOT NULL,
  clase_id INTEGER NOT NULL,
  fecha_inscripcion TIMESTAMP WITH TIME ZONE NOT NULL DEFAULT now(),
  estado VARCHAR(20) NOT NULL DEFAULT 'ACTIVO',
  CONSTRAINT fk_inscripcion_miembro FOREIGN KEY (miembro_id) REFERENCES miembro(id_miembro) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT fk_inscripcion_clase FOREIGN KEY (clase_id) REFERENCES clase(id_clase) ON DELETE CASCADE ON UPDATE CASCADE,
  CONSTRAINT uq_inscripcion UNIQUE (miembro_id, clase_id)
);

CREATE TABLE asistencia (
  id_asistencia SERIAL PRIMARY KEY,
  inscripcion_id INTEGER NOT NULL,
  fecha TIMESTAMP WITH TIME ZONE NOT NULL,
  presente BOOLEAN NOT NULL DEFAULT TRUE,
  observaciones TEXT,
  CONSTRAINT fk_asistencia_inscripcion FOREIGN KEY (inscripcion_id) REFERENCES inscripcion(id_inscripcion) ON DELETE CASCADE ON UPDATE CASCADE
);