# 🏋️‍♂️ Sistema de Gestión de Gimnasio (`GimnasioDB`)

## 👋 Sobre mí

Hola, soy **Luisa María Then Polanco**, estudiante de Desarrollo de Software en **Talendig** (8.ª cohorte). Este repositorio contiene mi proyecto final de Bases de Datos Relacionales desarrollado en **SQL Server** y **Visual Studio Code**.

---

## 📋 Descripción del Proyecto

**GimnasioDB** es una base de datos relacional normalizada diseñada para administrar las operaciones principales de un gimnasio: registro de miembros, catálogo de clases y disciplinas, programación de horarios semanales, asignación de entrenadores y control de inscripciones con validación automática de pagos.

---

## 🗂️ Estructura y Relaciones de la Base de Datos

El modelo consta de **6 tablas normalizadas** conectadas mediante llaves primarias (`PK`) y llaves foráneas (`FK`):

1. **`Miembro`**: Almacena los datos de los clientes del gimnasio (`ID_MIEMBRO` PK, `Nombre`, `Apellido`, `Email` UNIQUE).
2. **`Entrenador`**: Registra a los instructores disponibles (`ID_ENTRENADOR` PK, `Nombre`, `Apellido`).
3. **`Clase`**: Catálogo de clases ofrecidas y su tarifa vigente (`ID_CLASE` PK, `Nombre`, `Disciplina`, `Tarifa_Actual` > 0).
4. **`Horario`**: Define los días y franjas horarias en que se imparte cada clase (`ID_HORARIO` PK, `ID_CLASE` FK, `Dia_Semana`, `Hora_Inicio`, `Hora_Fin`).
5. **`Clase_Entrenador`**: Tabla intermedia con llave primaria compuesta (`ID_CLASE`, `ID_ENTRENADOR`) que resuelve la relación muchos-a-muchos (N:M) entre clases y entrenadores sin permitir asignaciones duplicadas.
6. **`Inscripcion`**: Registra la matrícula de cada miembro en una clase, su vigencia y el monto abonado (`ID_INSCRIPCION` PK, `ID_MIEMBRO` FK, `ID_CLASE` FK, `Fecha_Inicio`, `Fecha_Vencimiento`, `Monto_Pagado`).

### Cardinalidades principales:

- **Clase (`1`) → Horario (`N`)**: Una clase puede impartirse en varios días y horarios.
- **Clase (`1`) ↔ Entrenador (`N`)**: Resuelta mediante `Clase_Entrenador` (`1:N` desde ambos extremos).
- **Miembro (`1`) → Inscripcion (`N`)**: Un miembro puede inscribirse en múltiples clases.
- **Clase (`1`) → Inscripcion (`N`)**: Una clase puede tener múltiples miembros inscritos.

---

## 📁 Archivos del Repositorio

| Archivo            | Descripción                                                                                                                                                                                                             |
| :----------------- | :---------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| `der.drawio.png`   | Diagrama Entidad-Relación (DER) con entidades, atributos, llaves y cardinalidades.                                                                                                                                      |
| `01_ddl.sql`       | Creación de la base de datos `GimnasioDB`, tablas y restricciones (`PK`, `FK`, `UNIQUE`, `CHECK`, `NOT NULL`).                                                                                                          |
| `02_datos.sql`     | Inserción de 10 registros iniciales por tabla (respetando orden de dependencias) y pruebas unitarias de restricciones.                                                                                                  |
| `03_consultas.sql` | 6 consultas SQL: 3 con `INNER JOIN`, 2 de agregación (`SUM`, `COUNT` + `GROUP BY`) y 1 subconsulta con `AVG`.                                                                                                           |
| `04_objetos.sql`   | Objetos de programabilidad (`CREATE OR ALTER`): vista `vw_consulta_inscripciones_clase`, procedimiento almacenado con validación `sp_consulta_inscripciones_clase` y trigger multi-fila `trg_validar_pago_inscripcion`. |

---

## 🚀 Cómo ejecutar el proyecto

1. Abrir los scripts en **Visual Studio Code** (con extensión MSSQL) o **SQL Server Management Studio (SSMS)**.
2. Ejecutar los archivos en orden secuencial:
   - `01_ddl.sql` → `02_datos.sql` → `03_consultas.sql` → `04_objetos.sql`
3. _(Opcional)_ Seleccionar individualmente las sentencias comentadas al final de `02_datos.sql` y `04_objetos.sql` para comprobar el disparo de las restricciones (`CHECK`, `FK`, `UNIQUE`), el procedimiento almacenado (`THROW 50001`) y el trigger multi-fila (`THROW 50002`).
