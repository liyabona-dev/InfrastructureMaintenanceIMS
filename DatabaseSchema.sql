/* ==========================================================
   Infrastructure Maintenance Information Management System
   Production Schema
   ========================================================== */

-- =========================
-- 1. Buildings
-- =========================
CREATE TABLE Buildings (
    BuildingID INT IDENTITY(1,1) PRIMARY KEY,
    BuildingName VARCHAR(120) NOT NULL,
    Location VARCHAR(150) NOT NULL,
    BuildingType VARCHAR(50) NOT NULL,

    CONSTRAINT UQ_Building UNIQUE (BuildingName, Location)
);


-- =========================
-- 2. Officials
-- =========================
CREATE TABLE Officials (
    OfficialID INT IDENTITY(1,1) PRIMARY KEY,
    FirstName VARCHAR(60) NOT NULL,
    LastName VARCHAR(60) NOT NULL,
    Email VARCHAR(120) NOT NULL UNIQUE,
    Phone VARCHAR(20) UNIQUE,
    BuildingID INT NOT NULL,

    CONSTRAINT FK_Official_Building
        FOREIGN KEY (BuildingID)
        REFERENCES Buildings(BuildingID)
        ON UPDATE CASCADE
        ON DELETE NO ACTION
);


-- =========================
-- 3. Service Providers
-- =========================
CREATE TABLE ServiceProviders (
    ProviderID INT IDENTITY(1,1) PRIMARY KEY,
    CompanyName VARCHAR(120) NOT NULL UNIQUE,
    ServiceType VARCHAR(80) NOT NULL,
    Phone VARCHAR(20) UNIQUE,
    Email VARCHAR(120) UNIQUE,
    Status VARCHAR(20) NOT NULL DEFAULT 'Active',

    CONSTRAINT CHK_Provider_Status
        CHECK (Status IN ('Active','Inactive','Suspended'))
);


-- =========================
-- 4. Maintenance Requests
-- =========================
CREATE TABLE MaintenanceRequests (
    RequestID INT IDENTITY(1,1) PRIMARY KEY,
    Description VARCHAR(255) NOT NULL,
    Priority VARCHAR(20) NOT NULL,
    Status VARCHAR(25) NOT NULL DEFAULT 'Pending',
    DateReported DATE NOT NULL DEFAULT GETDATE(),

    OfficialID INT NOT NULL,
    BuildingID INT NOT NULL,

    CONSTRAINT FK_Request_Official
        FOREIGN KEY (OfficialID)
        REFERENCES Officials(OfficialID),

    CONSTRAINT FK_Request_Building
        FOREIGN KEY (BuildingID)
        REFERENCES Buildings(BuildingID),

    CONSTRAINT CHK_Request_Priority
        CHECK (Priority IN ('Low','Medium','High','Critical')),

    CONSTRAINT CHK_Request_Status
        CHECK (Status IN ('Pending','Approved','Assigned','In Progress','Completed','Cancelled')),

    CONSTRAINT CHK_Request_Date
        CHECK (DateReported <= GETDATE())
);


-- =========================
-- 5. Work Orders
-- =========================
CREATE TABLE WorkOrders (
    WorkOrderID INT IDENTITY(1,1) PRIMARY KEY,
    RequestID INT NOT NULL UNIQUE,
    ProviderID INT NOT NULL,
    AssignedDate DATE NOT NULL DEFAULT GETDATE(),
    CompletionDate DATE NULL,
    Cost DECIMAL(10,2) DEFAULT 0,
    WorkStatus VARCHAR(25) NOT NULL DEFAULT 'Assigned',

    CONSTRAINT FK_WorkOrder_Request
        FOREIGN KEY (RequestID)
        REFERENCES MaintenanceRequests(RequestID)
        ON DELETE CASCADE,

    CONSTRAINT FK_WorkOrder_Provider
        FOREIGN KEY (ProviderID)
        REFERENCES ServiceProviders(ProviderID),

    CONSTRAINT CHK_WorkOrder_Dates
        CHECK (CompletionDate IS NULL OR CompletionDate >= AssignedDate),

    CONSTRAINT CHK_WorkOrder_Cost
        CHECK (Cost >= 0),

    CONSTRAINT CHK_Work_Status
        CHECK (WorkStatus IN ('Assigned','In Progress','Completed','Cancelled'))
);

