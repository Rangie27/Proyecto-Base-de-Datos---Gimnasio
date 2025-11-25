CREATE ROLE jefe NOINHERIT; 
CREATE ROLE recepcionista NOINHERIT; 
CREATE ROLE instructor NOINHERIT; 
CREATE ROLE publico NOINHERIT; 

-- Vamos a indicar que usuarios se van a poder logear 
CREATE USER admin_gym WITH PASSWORD 'CambioJefe32';
CREATE USER recepcion_mañana WITH PASSWORD 'RecepMañ21';
CREATE USER maestro_instructor WITH PASSWORD 'Instruct72';
CREATE USER general_publico WITH PASSWORD 'publico11';

-- Vamos asignar roles a los usuarios.
GRANT jefe TO admin_gym; 
GRANT recepcionista TO recepcion_mañana;
GRANT instructor TO  maestro_instructor; 
GRANT   publico TO general_publico;

-- Vamos a especificar que permisos tendra cada usuario

GRANT SELECT ON ALL TABLES IN SCHEMA public TO jefe;
GRANT ALL PRIVILEGES ON TABLE instructor TO jefe;
GRANT ALL PRIVILEGES ON TABLE clase TO jefe;
GRANT ALL PRIVILEGES ON TABLE sala TO jefe;
GRANT DELETE ON TABLE miembro TO jefe;

GRANT SELECT, INSERT, UPDATE ON TABLE miembro TO recepcionista;
GRANT SELECT, INSERT ON TABLE pago TO recepcionista;
GRANT SELECT, INSERT, DELETE ON TABLE inscripcion TO recepcionista;
GRANT SELECT, UPDATE ON TABLE asistencia TO recepcionista;

GRANT SELECT ON TABLE clase TO instructor ;
GRANT SELECT ON TABLE inscripcion TO instructor ;
GRANT INSERT, SELECT ON TABLE asistencia TO instructor ;

GRANT SELECT ON TABLE clase TO publico;
GRANT SELECT ON TABLE instructor TO publico;
GRANT SELECT ON TABLE sala TO publico;