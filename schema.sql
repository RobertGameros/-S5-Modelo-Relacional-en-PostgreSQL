CREATE TABLE PRESTATARIO (
    id_prestatario SERIAL PRIMARY KEY,
    nombre VARCHAR(100) NOT NULL,
    correo VARCHAR(100) NOT NULL UNIQUE
);

CREATE TABLE EQUIPO (
    id_equipo SERIAL PRIMARY KEY,
    codigo_equipo VARCHAR(50) NOT NULL UNIQUE,
    categoria VARCHAR(50) NOT NULL
);

CREATE TABLE PRESTAMO (
    id_prestamo SERIAL PRIMARY KEY,
    id_prestatario INT NOT NULL,
    fecha_prestamo DATE NOT NULL DEFAULT CURRENT_DATE,
    fecha_devolucion_prevista DATE NOT NULL,
    fecha_devolucion_real DATE,
    estado VARCHAR(20) NOT NULL CHECK (estado IN ('ACTIVO', 'DEVUELTO', 'EN_MORA')),
    FOREIGN KEY (id_prestatario) REFERENCES PRESTATARIO(id_prestatario) ON DELETE RESTRICT
);

CREATE TABLE DETALLE_PRESTAMO (
    id_detalle SERIAL PRIMARY KEY,
    id_prestamo INT NOT NULL,
    id_equipo INT NOT NULL,
    cantidad INT NOT NULL CHECK (cantidad > 0),
    FOREIGN KEY (id_prestamo) REFERENCES PRESTAMO(id_prestamo) ON DELETE CASCADE,
    FOREIGN KEY (id_equipo) REFERENCES EQUIPO(id_equipo) ON DELETE RESTRICT
);