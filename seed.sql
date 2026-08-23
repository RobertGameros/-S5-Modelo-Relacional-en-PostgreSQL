INSERT INTO PRESTATARIO (nombre, correo) VALUES
('Ana', 'ana@email.com'),
('Carlos', 'carlos@email.com');

INSERT INTO EQUIPO (codigo_equipo, categoria) VALUES
('CAM1', 'Cámara'),
('CAM2', 'Cámara'),
('MIC1', 'Audio'),
('TRI1', 'Soporte');

INSERT INTO PRESTAMO (id_prestatario, fecha_devolucion_prevista, fecha_devolucion_real, estado) VALUES
(1, '2026-08-25', NULL, 'ACTIVO'),
(2, '2026-08-20', '2026-08-20', 'DEVUELTO'),
(1, '2026-08-15', NULL, 'EN_MORA');

INSERT INTO DETALLE_PRESTAMO (id_prestamo, id_equipo, cantidad) VALUES
(1, 1, 1),
(1, 4, 2),
(2, 2, 1),
(2, 3, 2),
(3, 1, 1);