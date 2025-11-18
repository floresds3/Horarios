USE Horarios;

GO

CREATE TABLE Carrera (
ID_Carrera INT PRIMARY KEY,
Nombre NVARCHAR(100) NOT NULL
);

GO

CREATE TABLE Cuatrimestre (
ID_Cuatrimestre INT PRIMARY KEY,
Periodo NVARCHAR(100)
);

GO

CREATE TABLE Grupo (
ID_Grupo INT PRIMARY KEY,
Nombre NVARCHAR(100) NOT NULL,
ID_Carrera INT NOT NULL,
FOREIGN KEY (ID_Carrera) REFERENCES Carrera(ID_Carrera),
ID_Cuatrimestre INT NOT NULL,
FOREIGN KEY (ID_Cuatrimestre) REFERENCES Cuatrimestre(ID_Cuatrimestre)
);

GO

CREATE TABLE Alumno (
ID_Alumno INT PRIMARY KEY,
Apellido NVARCHAR(100) NOT NULL,
Nombre NVARCHAR(100) NOT NULL,
Contacto NVARCHAR(100) NOT NULL,
TipoInscripcion NVARCHAR(100) NOT NULL,
ID_Grupo INT NOT NULL,
FOREIGN KEY (ID_Grupo) REFERENCES Grupo(ID_Grupo)
);

GO

CREATE TABLE Maestro (
ID_Maestro INT PRIMARY KEY,
Apellido NVARCHAR(100) NOT NULL,
Nombre NVARCHAR(100) NOT NULL,
Contacto NVARCHAR(100) NOT NULL
);

GO

CREATE TABLE Materia (
ID_Materia INT PRIMARY KEY,
Nombre NVARCHAR(100)
);

GO

CREATE TABLE Curso (
ID_Curso INT PRIMARY KEY,
Nombre NVARCHAR(100) NOT NULL,
ID_Maestro INT NOT NULL,
FOREIGN KEY (ID_Maestro) REFERENCES Maestro(ID_Maestro),
ID_Materia INT NOT NULL,
FOREIGN KEY (ID_Materia) REFERENCES Materia(ID_Materia)
);

CREATE TABLE Alumno_Curso (
DiaSemana INT NOT NULL,
Modulo INT NOT NULL,
Aula NVARCHAR(100) NOT NULL,
ID_Alumno INT NOT NULL,
FOREIGN KEY (ID_Alumno) REFERENCES Alumno(ID_Alumno),
ID_Curso INT NOT NULL,
FOREIGN KEY (ID_Curso) REFERENCES Curso(ID_Curso),
PRIMARY KEY (ID_Alumno, ID_Curso, DiaSemana)
);

GO

CREATE TABLE Grupo_Curso (
DiaSemana INT NOT NULL,
Modulo INT NOT NULL,
Aula NVARCHAR(100) NOT NULL,
ID_Grupo INT NOT NULL,
FOREIGN KEY (ID_Grupo) REFERENCES Grupo(ID_Grupo),
ID_Curso INT NOT NULL,
FOREIGN KEY (ID_Curso) REFERENCES Curso(ID_Curso),
PRIMARY KEY (ID_Grupo, ID_Curso, DiaSemana)
);

GO

INSERT INTO Carrera (ID_Carrera, Nombre)
VALUES
(1, 'TSU en Desarrollo de Software Multiplataforma'),
(2, 'Ingeneria Mecatrónica');

GO

INSERT INTO Cuatrimestre (ID_Cuatrimestre, Periodo)
VALUES
(1, 'Sep-Dic 2025'),
(2, 'Ene-Abr 2026');

GO

INSERT INTO Maestro (ID_Maestro, Apellido, Nombre, Contacto)
VALUES
(10, 'López', 'Ana', 'alopez@uts.com'),
(11, 'Ruiz', 'Carlos', 'cruiz@uts.com');

GO

INSERT INTO Materia (ID_Materia, Nombre)
VALUES
(100, 'Programación Orientada a Objetos'),
(101, 'Bases de Datos');

GO

-- Creamos los Grupos (Cohortes)
-- Usamos Carrera 1 ('TSU Software') y Cuatri 1 ('Sep-Dic 2025')
INSERT INTO Grupo (ID_Grupo, Nombre, ID_Carrera, ID_Cuatrimestre)
VALUES
(50, 'DSM-4A', 1, 1),
(51, 'MEC-4A', 2, 1);

GO

-- Creamos los Cursos (Materia + Maestro)
INSERT INTO Curso (ID_Curso, Nombre, ID_Maestro, ID_Materia)
VALUES
(200, 'POO Matutino', 10, 100), -- (POO con Maestra Ana)
(201, 'BDD Vespertino', 11, 101); -- (BDD con Maestro Carlos)

GO

INSERT INTO Alumno (ID_Alumno, Apellido, Nombre, Contacto, TipoInscripcion, ID_Grupo)
VALUES
(1000, 'Pérez', 'Juan', 'jperez@uts.com', 'REGULAR', 50),
(1001, 'García', 'María', 'mgarcia@uts.com', 'INDIVIDUAL', 50);

GO

-- Horario para los Alumnos REGULARES (vía Grupo_Curso)
-- El Grupo 50 ('DSM-4A') toma 2 cursos
INSERT INTO Grupo_Curso (ID_Grupo, ID_Curso, DiaSemana, Modulo, Aula)
VALUES
(50, 200, 1, 1, 'Lab 1'), -- (Grupo 50, Curso POO, Lunes, Modulo 1, Lab 1)
(50, 200, 3, 1, 'Lab 1'), -- (Grupo 50, Curso POO, Miércoles, Modulo 1, Lab 1)
(50, 201, 2, 2, 'Lab 4'); -- (Grupo 50, Curso BDD, Martes, Modulo 2, Lab 4)

GO

-- Horario para los Alumnos INDIVIDUALES (vía Alumno_Curso)
-- María (1001) solo tomará BDD (Curso 201)
INSERT INTO Alumno_Curso (ID_Alumno, ID_Curso, DiaSemana, Modulo, Aula)
VALUES
(1001, 201, 2, 2, 'Lab 4'); -- (Alumna 1001, Curso BDD, Martes, Modulo 2, Lab 4)

GO

SELECT
G.ID_Grupo,
G.Nombre AS Grupo,
Car.ID_Carrera,
Car.Nombre AS Carrera,
Cua.ID_Cuatrimestre, 
Cua.Periodo AS Cuatrimestre,
GC.ID_Grupo,
GC.DiaSemana,
GC.Modulo,
GC.Aula,
Cur.ID_Curso,
Cur.Nombre AS Curso,
M.ID_Maestro,
M.Apellido + ' ' + M.Nombre AS Maestro
FROM Grupo AS G
JOIN Carrera AS Car ON G.ID_Carrera = Car.ID_Carrera
JOIN Cuatrimestre AS Cua ON G.ID_Cuatrimestre = Cua.ID_Cuatrimestre
JOIN Grupo_Curso AS GC ON G.ID_Grupo = GC.ID_Grupo
JOIN Curso AS Cur ON GC.ID_Curso = Cur.ID_Curso
JOIN Maestro AS M ON Cur.ID_Maestro = M.ID_Maestro

GO
