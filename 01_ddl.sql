/* Proyecto Final - Sistema de Gestion de Gimnasio
   Archivo: 01_ddl.sql
   Creacion de la base de datos, tablas y restricciones */

CREATE DATABASE GimnasioDB;
GO

USE GimnasioDB;
GO

/* 1. Tabla Miembro */

CREATE TABLE Miembro (
    ID_MIEMBRO INT IDENTITY(1,1) CONSTRAINT PK_Miembro PRIMARY KEY,
    Nombre NVARCHAR(50) NOT NULL,
    Apellido NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL CONSTRAINT UQ_Miembro_Email UNIQUE
);
GO

/* 2. Tabla Entrenador */

CREATE TABLE Entrenador (
    ID_ENTRENADOR INT IDENTITY(1,1) CONSTRAINT PK_Entrenador PRIMARY KEY,
    Nombre NVARCHAR(50) NOT NULL,
    Apellido NVARCHAR(50) NOT NULL
);
GO

/* 3. Tabla Clase */

CREATE TABLE Clase (
    ID_CLASE INT IDENTITY(1,1) CONSTRAINT PK_Clase PRIMARY KEY,
    Nombre NVARCHAR(100) NOT NULL,
    Disciplina NVARCHAR(80) NOT NULL,
    Tarifa_Actual DECIMAL(10,2) NOT NULL,
    CONSTRAINT CK_Clase_Tarifa_Actual CHECK (Tarifa_Actual > 0)
);
GO

/* 4. Tabla Horario */

CREATE TABLE Horario (
    ID_HORARIO INT IDENTITY(1,1) CONSTRAINT PK_Horario PRIMARY KEY,
    ID_CLASE INT NOT NULL,
    Dia_Semana NVARCHAR(15) NOT NULL,
    Hora_Inicio TIME NOT NULL,
    Hora_Fin TIME NOT NULL,
    CONSTRAINT CK_Horario_Dia_Semana CHECK (Dia_Semana IN (N'Lunes', N'Martes', N'Miércoles', N'Miercoles', N'Jueves', N'Viernes', N'Sábado', N'Sabado', N'Domingo')),
    CONSTRAINT CK_Horario_Horas CHECK (Hora_Fin > Hora_Inicio),
    CONSTRAINT FK_Horario_Clase FOREIGN KEY (ID_CLASE) REFERENCES Clase (ID_CLASE)
);
GO

/* 5. Tabla Clase_Entrenador */

CREATE TABLE Clase_Entrenador (
    ID_CLASE INT NOT NULL,
    ID_ENTRENADOR INT NOT NULL,
    CONSTRAINT PK_Clase_Entrenador PRIMARY KEY (ID_CLASE, ID_ENTRENADOR),
    CONSTRAINT FK_Clase_Entrenador_Clase FOREIGN KEY (ID_CLASE) REFERENCES Clase (ID_CLASE),
    CONSTRAINT FK_Clase_Entrenador_Entrenador FOREIGN KEY (ID_ENTRENADOR) REFERENCES Entrenador (ID_ENTRENADOR)
);
GO

/* 6. Tabla Inscripcion */

CREATE TABLE Inscripcion (
    ID_INSCRIPCION INT IDENTITY(1,1) CONSTRAINT PK_Inscripcion PRIMARY KEY,
    ID_MIEMBRO INT NOT NULL,
    ID_CLASE INT NOT NULL,
    Fecha_Inicio DATE NOT NULL,
    Fecha_Vencimiento DATE NOT NULL,
    Monto_Pagado DECIMAL(10,2) NOT NULL,
    CONSTRAINT CK_Inscripcion_Monto_Pagado CHECK (Monto_Pagado > 0),
    CONSTRAINT CK_Inscripcion_Fechas CHECK (Fecha_Vencimiento >= Fecha_Inicio),
    CONSTRAINT FK_Inscripcion_Miembro FOREIGN KEY (ID_MIEMBRO) REFERENCES Miembro (ID_MIEMBRO),
    CONSTRAINT FK_Inscripcion_Clase FOREIGN KEY (ID_CLASE) REFERENCES Clase (ID_CLASE)
);
GO