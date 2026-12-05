/* Proyecto Final - Sistema de Gestion de Gimnasio
   Archivo: 02_datos.sql
   Insercion de 10 filas por tabla (padres primero) */

USE GimnasioDB;
GO

/* 1. Tabla Miembro (10 filas) */
INSERT INTO Miembro (Nombre, Apellido, Email) VALUES
(N'Ana', N'Gomez', N'ana.gomez@email.com'),
(N'Carlos', N'Perez', N'carlos.perez@email.com'),
(N'Laura', N'Martinez', N'laura.martinez@email.com'),
(N'Pedro', N'Sanchez', N'pedro.sanchez@email.com'),
(N'Sofia', N'Ramirez', N'sofia.ramirez@email.com'),
(N'Luis', N'Torres', N'luis.torres@email.com'),
(N'Elena', N'Diaz', N'elena.diaz@email.com'),
(N'Jorge', N'Castro', N'jorge.castro@email.com'),
(N'Valeria', N'Ortiz', N'valeria.ortiz@email.com'),
(N'Diego', N'Mendoza', N'diego.mendoza@email.com');

SELECT * FROM Miembro;
GO

/* 2. Tabla Entrenador (10 filas) */
INSERT INTO Entrenador (Nombre, Apellido) VALUES
(N'Kelvin', N'Alcantara'),
(N'Yudelka', N'Mejia'),
(N'Brayan', N'Rosario'),
(N'Anyelina', N'Peralta'),
(N'Junior', N'De la Cruz'),
(N'Massiel', N'Polanco'),
(N'Starling', N'Santana'),
(N'Yesenia', N'Peguero'),
(N'Jhoan', N'Bautista'),
(N'Claribel', N'Tavarez');

SELECT * FROM Entrenador;
GO

/* 3. Tabla Clase (10 filas) */
INSERT INTO Clase (Nombre, Disciplina, Tarifa_Actual) VALUES
(N'Spinning', N'Bicicleta', 1500.00),
(N'Yoga', N'Relajacion', 1200.00),
(N'CrossFit', N'Funcional', 2000.00),
(N'Zumba', N'Baile', 1100.00),
(N'Pilates', N'Tonificacion', 1800.00),
(N'Boxeo', N'Defensa Personal', 1700.00),
(N'Reggaeton', N'Bailes Movidos', 1400.00),
(N'Circuito de Gluteos', N'Piernas y Gluteos', 1300.00),
(N'Pesas', N'Fuerza', 1600.00),
(N'Estiramiento', N'Flexibilidad', 1000.00);

SELECT * FROM Clase;
GO

/* 4. Tabla Horario (10 filas) */
INSERT INTO Horario (ID_CLASE, Dia_Semana, Hora_Inicio, Hora_Fin) VALUES
(1, N'Lunes', '07:00', '08:00'),
(1, N'Miercoles', '07:00', '08:00'),
(2, N'Martes', '09:00', '10:00'),
(3, N'Lunes', '18:00', '19:30'),
(4, N'Jueves', '17:00', '18:00'),
(5, N'Viernes', '10:00', '11:00'),
(6, N'Martes', '19:00', '20:00'),
(7, N'Miercoles', '12:00', '12:45'),
(8, N'Jueves', '08:00', '09:00'),
(9, N'Sabado', '10:00', '11:00');

SELECT * FROM Horario;
GO

/* 5. Tabla Clase_Entrenador (10 filas) */
INSERT INTO Clase_Entrenador (ID_CLASE, ID_ENTRENADOR) VALUES
(1, 1),
(2, 2),
(3, 3),
(3, 6),
(4, 4),
(5, 5),
(6, 7),
(7, 8),
(8, 9),
(9, 10);

SELECT * FROM Clase_Entrenador;
GO

/* 6. Tabla Inscripcion (10 filas) */
INSERT INTO Inscripcion (ID_MIEMBRO, ID_CLASE, Fecha_Inicio, Fecha_Vencimiento, Monto_Pagado) VALUES
(1, 1, '2026-11-01', '2026-12-01', 1500.00),
(2, 3, '2026-11-02', '2026-12-02', 2000.00),
(3, 2, '2026-11-05', '2026-12-05', 1200.00),
(4, 4, '2026-11-10', '2026-12-10', 1100.00),
(5, 5, '2026-11-12', '2026-12-12', 1800.00),
(6, 1, '2026-11-15', '2026-12-15', 1500.00),
(7, 6, '2026-11-18', '2026-12-18', 1700.00),
(8, 3, '2026-11-20', '2026-12-20', 2000.00),
(9, 7, '2026-11-22', '2026-12-22', 1400.00),
(10, 9, '2026-11-25', '2026-12-25', 1600.00);

SELECT * FROM Inscripcion;
GO



/* PRUEBAS DE RESTRICCIONES (Seleccionar cada INSERT y ejecutar para ver el error)
  

/* 1. Prueba de llave foranea (FK_Horario_Clase) - No existe ID_CLASE = 11 */

INSERT INTO Horario (ID_CLASE, Dia_Semana, Hora_Inicio, Hora_Fin) VALUES
(11, N'Lunes', '08:00', '09:00');

/* 2. Prueba de tarifa negativa o en cero (CK_Clase_Tarifa_Actual) */
INSERT INTO Clase (Nombre, Disciplina, Tarifa_Actual) VALUES
(N'Clase Gratis', N'Prueba', -500.00);

/* 3. Prueba de dia de la semana invalido (CK_Horario_Dia_Semana) */
INSERT INTO Horario (ID_CLASE, Dia_Semana, Hora_Inicio, Hora_Fin) VALUES
(1, N'Feriado', '08:00', '09:00');

/* 4. Prueba de hora de fin menor a hora de inicio (CK_Horario_Horas) */
INSERT INTO Horario (ID_CLASE, Dia_Semana, Hora_Inicio, Hora_Fin) VALUES
(1, N'Lunes', '10:00', '09:00');

/* 5. Prueba de correo duplicado (UQ_Miembro_Email) */
INSERT INTO Miembro (Nombre, Apellido, Email) VALUES
(N'Ana', N'Copia', N'ana.gomez@email.com');

/* 6. Prueba de llave foranea en Inscripcion (FK_Inscripcion_Miembro) - No existe ID_MIEMBRO = 99 */
INSERT INTO Inscripcion (ID_MIEMBRO, ID_CLASE, Fecha_Inicio, Fecha_Vencimiento, Monto_Pagado) VALUES
(99, 1, '2026-11-01', '2026-12-01', 1500.00);

*/