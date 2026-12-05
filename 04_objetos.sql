/* Proyecto Final - Sistema de Gestion de Gimnasio
Archivo: 04_objetos.sql
Objetos: Una vista, un procedimiento con validacion y un trigger para varias filas */

USE GimnasioDB;
GO

/* 1. Vista, aqui se  Junta los datos de inscripcion, miembro y clase para no repetir tanto JOIN */
CREATE OR ALTER VIEW vw_consulta_inscripciones_clase
AS
SELECT
    I.ID_INSCRIPCION AS ID,
    M.Nombre + N' ' + M.Apellido AS Miembro,
    C.Nombre AS Clase,
    C.Disciplina,
    I.Fecha_Inicio AS Inicio,
    I.Fecha_Vencimiento AS Vencimiento,
    I.Monto_Pagado AS Pagado
FROM Inscripcion AS I
INNER JOIN Miembro AS M ON I.ID_MIEMBRO = M.ID_MIEMBRO
INNER JOIN Clase AS C ON I.ID_CLASE = C.ID_CLASE;
GO

/* Probamos la vista filtrando por una clase */
SELECT * FROM vw_consulta_inscripciones_clase
WHERE Clase = N'Spinning';
GO


/* 2. El procedure Busca inscripciones por nombre de clase */
CREATE OR ALTER PROCEDURE sp_consulta_inscripciones_clase
    @CLASE NVARCHAR(60)
AS
BEGIN
    /* Si escriben un texto vacio o muy corto, frenamos aqui mismo con un error */
    IF @CLASE IS NULL OR LEN(@CLASE) <= 2
        THROW 50001, 'Clase debe tener un valor valido', 1;

    /* Si pasa la validacion, buscamos en la vista lo que coincida con lo escrito */
    SELECT * FROM vw_consulta_inscripciones_clase
    WHERE Clase LIKE N'%' + @CLASE + N'%';
END;
GO

/* Probamos el procedimiento buscando cualquier clase que tenga "SPIN" */
EXEC sp_consulta_inscripciones_clase N'SPIN';
GO


/* 3. El trigger: Revisa que nadie pague menos de lo que cuesta la clase */
CREATE OR ALTER TRIGGER trg_validar_pago_inscripcion
ON Inscripcion
AFTER INSERT
AS
BEGIN
    /* Revisa todas las filas nuevas de golpe (inserted) comparando contra la tarifa de Clase.
       Si aunque sea una sola fila pago menos de la cuenta, cancela toda la insercion */
    IF EXISTS (
        SELECT 1
        FROM inserted AS I
        INNER JOIN Clase AS C ON I.ID_CLASE = C.ID_CLASE
        WHERE I.Monto_Pagado < C.Tarifa_Actual
    )
 BEGIN
        ROLLBACK TRANSACTION;
        THROW 50002, 'Error: Una o mas inscripciones tienen un pago menor a la tarifa de la clase', 1;
    END
END
GO



/* PRUEBAS  */

/* 1. Prueba del Procedimiento: Texto muy corto 2 letras o menos ahi  Debe lanzar error 50001
EXEC sp_consulta_inscripciones_clase N'SP';
*/

/* 2. Prueba del Trigger Multi-fila:
   Intentamos meter 2 inscripciones juntas en Spinning (que cuesta 1500.00):
   - La primera paga bien 1500.00
   - La segunda paga de menos 500.00
   Como una falla, el trigger cancela AMBAS y lanza el error 50002

INSERT INTO Inscripcion (ID_MIEMBRO, ID_CLASE, Fecha_Inicio, Fecha_Vencimiento, Monto_Pagado) VALUES
(1, 1, '2026-12-01', '2027-01-01', 1500.00),
(2, 1, '2026-12-01', '2027-01-01', 500.00);
*/