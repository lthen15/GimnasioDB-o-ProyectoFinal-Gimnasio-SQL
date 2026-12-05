/* Proyecto Final - Sistema de Gestion de Gimnasio Archivo: 03_consultas.sql
3 consultas con JOIN y 3 con agregacion o subconsulta */

USE GimnasioDB;
GO

/* 1.  Que miembros estan inscritos en cada clase y cuanto pagaron */
SELECT 
    M.Nombre,
    M.Apellido,
    C.Nombre AS Clase,
    I.Monto_Pagado
FROM Inscripcion AS I
INNER JOIN Miembro AS M ON I.ID_MIEMBRO = M.ID_MIEMBRO
INNER JOIN Clase AS C ON I.ID_CLASE = C.ID_CLASE;
GO

/* 2.  Que dias y horas se imparte cada clase */
SELECT 
    C.Nombre AS Clase,
    H.Dia_Semana,
    H.Hora_Inicio,
    H.Hora_Fin
FROM Horario AS H
INNER JOIN Clase AS C ON H.ID_CLASE = C.ID_CLASE;
GO

/* 3.  Que entrenador da cada clase */
SELECT 
    C.Nombre AS Clase,
    E.Nombre,
    E.Apellido
FROM Clase_Entrenador AS CE
INNER JOIN Clase AS C ON CE.ID_CLASE = C.ID_CLASE
INNER JOIN Entrenador AS E ON CE.ID_ENTRENADOR = E.ID_ENTRENADOR;
GO

/* 4.  Cuanto dinero ha recaudado cada clase */
SELECT 
    C.Nombre AS Clase,
    SUM(I.Monto_Pagado) AS Total_Recaudado
FROM Clase AS C
INNER JOIN Inscripcion AS I ON C.ID_CLASE = I.ID_CLASE
GROUP BY C.Nombre;
GO

/* 5.  Cuantos entrenadores tiene asignados cada clase */
SELECT 
    C.Nombre AS Clase,
    COUNT(CE.ID_ENTRENADOR) AS Total_Entrenadores
FROM Clase AS C
INNER JOIN Clase_Entrenador AS CE ON C.ID_CLASE = CE.ID_CLASE
GROUP BY C.Nombre;
GO

/* 6.  Que clases cuestan mas que el promedio del gimnasio */
SELECT 
    Nombre AS Clase,
    Tarifa_Actual
FROM Clase
WHERE Tarifa_Actual > (SELECT AVG(Tarifa_Actual) FROM Clase);
GO