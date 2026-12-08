# Proyecto Base de Datos Retail (`retail_project`)

Script SQL desarrollado en **PostgreSQL** que implementa la estructura relacional, carga inicial transaccional y operaciones de manipulación de datos para un sistema de ventas retail.

## Estructura del Script (`retail_project.sql`)

1. **DDL (Definición de Datos):** Creación de las tablas `clientes`, `productos` y `ventas` con claves primarias (`SERIAL`), claves foráneas (`FOREIGN KEY`) y restricciones de integridad (`CHECK`, `UNIQUE`, `NOT NULL`).
2. **DML Transaccional:** Inserción de 5 registros iniciales por tabla dentro de una transacción explícita (`BEGIN ... COMMIT`).
3. **Manipulación de Datos:** Actualización masiva de precios filtrada por categoría (`UPDATE ... WHERE`) y eliminación controlada de un registro de prueba por ID (`DELETE ... WHERE`).

## Cómo ejecutar el script

1. Abrir **pgAdmin 4** (o `psql`).
2. Crear la base de datos ejecutando:
   ```sql
   CREATE DATABASE retail_project;
   ```
3. Conectarse a la base de datos **`retail_project`** y abrir el **Query Tool**.
4. Abrir el archivo `retail_project.sql` y ejecutar todo el script de principio a fin (**F5** / botón **Play**).
