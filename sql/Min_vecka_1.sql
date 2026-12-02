USE DataAcademy_Vecka1;
SELECT DB_NAME() AS AktuellDatabas;

CREATE TABLE dbo.Teachers (
    TeacherId INT IDENTITY(1,1) PRIMARY KEY,
    TeacherName NVARCHAR(100) NOT NULL
);

INSERT INTO dbo.Teachers (TeacherName)
VALUES
    (N'Nora'),
    (N'Samir');

SELECT TeacherId, TeacherName
FROM dbo.Teachers
ORDER BY TeacherId;