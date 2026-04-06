----------------------------------------------------------------------
-- DATABASE CREATION AND TABLE DEFINITIONS
----------------------------------------------------------------------

-- Create database (uncomment if needed)
-- CREATE DATABASE VeritabaniOlusturma;

USE CafeDB;

----------------------------------------------------------------------
-- Employee Types Table
----------------------------------------------------------------------
CREATE TABLE CalisanTipleri (
    Id INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    Tip_Adi NVARCHAR(50) NOT NULL
);

----------------------------------------------------------------------
-- Employees Table
----------------------------------------------------------------------
CREATE TABLE Calisanlar (
    Id INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    Calisan_Tipi_Id INT NOT NULL,
    Eklenme_Tarihi DATETIME2(7) NOT NULL,
    IseBaslamaTarihi DATETIME2(7) NOT NULL,
    Ad NVARCHAR(50) NOT NULL,
    Soyad NVARCHAR(50) NOT NULL,
    Dogum_Tarihi DATE NULL,
    Cep CHAR(10) NULL,
    AktifMi BIT NULL,
    CONSTRAINT FK_Calisanlar_Tipi FOREIGN KEY (Calisan_Tipi_Id)
        REFERENCES CalisanTipleri(Id)
);

----------------------------------------------------------------------
-- Cafe Floor Table
----------------------------------------------------------------------
CREATE TABLE Cafe_Kat (
    Id INT NOT NULL IDENTITY(1,1) PRIMARY KEY,
    CafeId INT NOT NULL,
    KatId INT NOT NULL,
    KatAcikMi BIT NOT NULL
);

----------------------------------------------------------------------
-- Notes / Improvements Made
----------------------------------------------------------------------
-- 1. Removed trailing commas that would cause syntax errors.  
-- 2. Added IDENTITY(1,1) for Cafe_Kat.Id to ensure unique primary key.  
-- 3. Corrected ALTER TABLE statements; unnecessary since columns are now NOT NULL at creation.  
-- 4. Added foreign key from Calisanlar.Calisan_Tipi_Id to CalisanTipleri.Id.  
-- 5. Ensured consistent data types and naming conventions.  
-- 6. Made optional fields (Dogum_Tarihi, Cep, AktifMi) explicitly nullable.  
