
-- LAB11 - Ma hoa doi xung co dien
-- Sinh vien: Dao Quoc Trung
-- MSSV: 1150080121

USE master;
GO

IF DB_ID(N'LAB1_MaHoaCoDien') IS NULL
BEGIN
    CREATE DATABASE LAB1_MaHoaCoDien;
END;
GO

USE LAB1_MaHoaCoDien;
GO

-- Tao bang lich su ma hoa va giai ma
IF OBJECT_ID(N'dbo.history', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.history (
        id BIGINT IDENTITY(1,1) PRIMARY KEY,
        created_at DATETIME2 NOT NULL DEFAULT SYSDATETIME(),
        algorithm NVARCHAR(50) NOT NULL,
        operation NVARCHAR(10) NOT NULL,
        input_text NVARCHAR(MAX) NOT NULL,
        result_text NVARCHAR(MAX) NOT NULL,

        CONSTRAINT CK_history_operation
        CHECK (operation IN ('ENCRYPT', 'DECRYPT'))
    );
END;
GO

-- Truy van toan bo lich su
SELECT * FROM dbo.history;
GO

-- Truy van lich su moi nhat
SELECT * FROM dbo.history
ORDER BY id DESC;
GO
