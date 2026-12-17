-- Schema for Blood Bank India (BBI2)
-- Run against a local SQL Server / LocalDB database named "Database"
-- (or the database attached from App_Data/Database.mdf).

IF OBJECT_ID(N'dbo.register', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.register
    (
        fname  VARCHAR(40)   NOT NULL,
        pass   VARCHAR(30)   NOT NULL,
        email  VARCHAR(40)   NOT NULL,
        dob    DATE          NOT NULL,
        bgroup VARCHAR(10)   NOT NULL,
        how    VARCHAR(50)   NOT NULL,
        m_num  VARCHAR(20)   NOT NULL,
        adress VARCHAR(5000) NOT NULL,
        city   VARCHAR(200)  NOT NULL
    );
END;
GO

IF OBJECT_ID(N'dbo.request', N'U') IS NULL
BEGIN
    CREATE TABLE dbo.request
    (
        pname    VARCHAR(100) NOT NULL,
        bgroup   VARCHAR(10)  NOT NULL,
        city     VARCHAR(200) NOT NULL,
        dname    VARCHAR(100) NOT NULL,
        haddress VARCHAR(500) NOT NULL,
        cname    VARCHAR(100) NOT NULL,
        c_id     VARCHAR(100) NOT NULL,
        c_no     VARCHAR(20)  NOT NULL,
        req      VARCHAR(50)  NOT NULL
    );
END;
GO
