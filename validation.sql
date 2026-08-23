-- 1. Falla por restricción UNIQUE (correo duplicado)
INSERT INTO PRESTATARIO (nombre, correo) VALUES ('Luis', 'ana@email.com');

-- 2. Falla por restricción CHECK (cantidad no puede ser 0)
INSERT INTO DETALLE_PRESTAMO (id_prestamo, id_equipo, cantidad) VALUES (1, 3, 0);

-- 3. Falla por restricción FOREIGN KEY (id de prestatario no existe)
INSERT INTO PRESTAMO (id_prestatario, fecha_devolucion_prevista, estado) VALUES (99, '2026-09-01', 'ACTIVO');