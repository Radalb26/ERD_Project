-- Sample inserts
INSERT INTO dbo.Department (DNUM, DName) VALUES (10, 'Research'), (20, 'HR');

INSERT INTO dbo.Department_Location (DNUM, Location) VALUES (10, 'Muscat Office'), (10, 'Seeb Branch');

INSERT INTO dbo.Employee (SSN, Fname, Lname, BirthDate, Gender, DepartmentID, SupervisorSSN)
VALUES ('123-45-6789', 'Ali', 'Khan', '1985-04-20', 'M', 10, NULL),
       ('987-65-4321', 'Sara', 'Omar', '1990-09-12', 'F', 10, '123-45-6789');

INSERT INTO dbo.Project (PNumber, PName, Location, City, DepartmentID)
VALUES (1001, 'Intranet Redesign', 'Floor 2', 'Muscat', 10);

INSERT INTO dbo.Works_On (SSN, PNumber, WorkingHours)
VALUES ('123-45-6789', 1001, 25.5),
       ('987-65-4321', 1001, 15.0);

INSERT INTO dbo.Dependent (SSN, DependentName, Gender, BirthDate)
VALUES ('123-45-6789', 'Noor Khan', 'F', '2015-06-01');

INSERT INTO dbo.Manages (DNUM, SSN, HireDate)
VALUES (10, '123-45-6789', '2019-01-15');