# 🎬 Sistema de Préstamos Audiovisuales - Modelo Relacional

## 🎯 Propósito de la Solución
Este proyecto transforma un conjunto de datos desordenado (hoja de cálculo plana) en un **modelo relacional robusto en Tercera Forma Normal (3NF)** implementado en PostgreSQL. El diseño resuelve las anomalías de inserción, actualización y eliminación al separar las entidades principales y establecer una estructura transaccional limpia.

## 🧠 Decisiones Importantes del Modelo
* **Tabla Pivote (Muchos a Muchos):** Se implementó la entidad `DETALLE_PRESTAMO` para resolver la relación N:M entre `PRESTAMO` y `EQUIPO`, garantizando la integridad referencial y evitando la redundancia de datos.
* **Restricciones de Unicidad (`UNIQUE`):** Se protegió el `correo` del prestatario y el `codigo_equipo` para evitar duplicidad lógica en los catálogos del sistema.
* **Reglas de Negocio a Nivel de Motor (`CHECK`):** Se incluyó la restricción `CHECK (cantidad > 0)` para evitar registros ilógicos o nulos, y una restricción de dominio para limitar los estados estrictamente a `ACTIVO`, `DEVUELTO` o `EN_MORA`.

## 🛠️ Requisitos para Ejecución
* **Docker** y **Docker Compose** instalados en el sistema.
* Un **Cliente SQL** (Ej. DataGrip, DBeaver o PgAdmin).

---

## 🚀 Guía de Despliegue Local

### 1. Crear el Archivo Local de Ambiente 🔐
Clona el repositorio y crea tu archivo de variables de entorno locales copiando el archivo de ejemplo:
```bash
cp .env.example .env
```
2. Iniciar PostgreSQL 🐳
Levanta el servidor de base de datos ejecutando el siguiente comando en la raíz del proyecto:


```Bash

docker compose up -d
```
3. Comprobar la Base de Datos y Usuario Activos 🔍
Una vez que conectes tu cliente SQL al puerto 5432 utilizando las credenciales de tu .env, puedes ejecutar la siguiente consulta para verificar que te encuentras en el entorno correcto:

SQL
SELECT current_database() AS base_activa, current_user AS usuario_activo;
4. Orden de Ejecución de Scripts 📜
Abre tu cliente SQL y ejecuta los archivos exactamente en el siguiente orden:

🏗️ schema.sql: Construye las tablas, establece las llaves foráneas y aplica las restricciones del negocio.

🌱 seed.sql: Inserta los datos válidos de prueba (prestatarios, equipos y préstamos).

🛡️ validation.sql: Ejecuta sentencias intencionalmente inválidas para demostrar que la base de datos rechaza datos incorrectos (violaciones a UNIQUE, CHECK y FOREIGN KEY).


### ¿Cómo actualizarlo en GitHub?
Una vez que pegues esto en tu archivo local, abre tu terminal y ejecuta estos comandos para subir la actualización:
```bash
git add README.md
git commit -m "Mejora visual y de contenido en el README"
git push origin main
```
