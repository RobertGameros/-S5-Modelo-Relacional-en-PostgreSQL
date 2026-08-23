# Sistema de Préstamos Audiovisuales - Modelo Relacional

Este repositorio transforma un conjunto de datos desordenado en un modelo relacional en tercera forma normal (3NF), implementado en PostgreSQL. El diseño resuelve anomalías de inserción, actualización y eliminación al separar las entidades principales y establecer una tabla de detalles para la relación de muchos a muchos.

## Requisitos
* Docker y Docker Compose
* Cliente SQL (Ej. DataGrip)

## Despliegue Local
1. Clona el repositorio y duplica el archivo `.env.example` renombrándolo a `.env`.
2. Ejecuta `docker compose up -d` para levantar el servidor PostgreSQL.
3. Conecta tu cliente SQL utilizando las credenciales del `.env` (Puerto 5432).
4. Ejecuta los scripts SQL en el siguiente orden:
   - `schema.sql` (Crea la estructura)
   - `seed.sql` (Inserta datos válidos)
   - `validation.sql` (Pruebas de restricciones lógicas)
