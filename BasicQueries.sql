/*
BASIC QUERIES

Purpose:
This file demonstrates fundamental SQL competencies using the Infrastructure Maintenance Information System database.
The queries focus on retrieving, filtering, joining, sorting and grouping data across related tables.

These queries validate the correctness of table relationships and confirm that the database structure supports
normal operational data access required by system users and administrators.
*/
--==============================================================================================================

-- Retrieve all officials
SELECT * 
FROM Officials;
-- Concept Used: SELECT

-- Display All Buildings and Their Locations
SELECT BuildingName, Location
FROM Buildings;
-- Concept Used: SELECT


-- List Service Providers and Services Offered
SELECT CompanyName, ServiceType
FROM ServiceProviders;
-- Concept Used: SELECT

-- Show All Maintenance Requests
SELECT *
FROM MaintenanceRequests;
-- Concept Used: SELECT

-- Retrieve Maintenance Requests with Officials reported
SELECT 
    mr.RequestID,
    mr.Description,
    o.FirstName,
    o.LastName
FROM MaintenanceRequests mr
JOIN Officials o 
    ON mr.OfficialID = o.OfficialID;
-- Concept Used: INNER JOIN

--  Display Maintenance Requests and Buildings
SELECT 
    mr.RequestID,
    mr.Description,
    b.BuildingName
FROM MaintenanceRequests mr
JOIN Buildings b 
    ON mr.BuildingID = b.BuildingID;
-- Concept Used: INNER JOIN

--Show Work Orders and Assigned Service Providers
SELECT 
    wo.WorkOrderID,
    sp.CompanyName,
    wo.WorkStatus
FROM WorkOrders wo
JOIN ServiceProviders sp
    ON wo.ProviderID = sp.ProviderID;
-- Concept Used: JOIN

-- Filter Maintenance Requests by Status
SELECT *
FROM MaintenanceRequests
WHERE Status = 'Pending';
-- Concepts Used: WHERE

-- Count the number of maintenance requests recorded per building
SELECT 
    b.BuildingName,
    COUNT(mr.RequestID) AS TotalRequests
FROM Buildings b
JOIN MaintenanceRequests mr
    ON b.BuildingID = mr.BuildingID
GROUP BY b.BuildingName;
-- Concepts Used: GROUP BY, COUNT

-- Maintenance requests ordered from newest to oldest (Newest to Oldest)
SELECT *
FROM MaintenanceRequests
ORDER BY DateReported DESC;
-- Concept Used: ORDER BY