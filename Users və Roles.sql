CREATE TABLE Roles
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Name NVARCHAR(50) NOT NULL
);



CREATE TABLE Users
(
    Id INT IDENTITY(1,1) PRIMARY KEY,
    Username NVARCHAR(50) NOT NULL,
    Password NVARCHAR(100) NOT NULL,
    RoleId INT,

    CONSTRAINT FK_Users_Roles
        FOREIGN KEY (RoleId)
        REFERENCES Roles(Id)
);


INSERT INTO Roles (Name)
VALUES
('Admin'),
('Moderator'),
('User');



INSERT INTO Users (Username, Password, RoleId)
VALUES
('kamil', '12345', 1),
('ali', '12345', 1),
('leyla', '12345', 2),
('murad', '12345', 3),
('aysel', '12345', 3);



SELECT
    Users.Username,
    Roles.Name AS [Role Name]
FROM Users
JOIN Roles
    ON Users.RoleId = Roles.Id;
