/*
======================================================================================================================
REPORTS

Purpose:
This file generates structured outputs intended for management reporting. The queries combine multiple tables and
summarise key operational information such as maintenance backlog, provider activity and building maintenance status.

These reports represent the final presentation layer of the system where analysed data is transformed into
actionable information.
======================================================================================================================
*/



-- All buildings
SELECT * FROM Buildings;

-- All officials
SELECT * FROM Officials;

-- All active maintenance requests
SELECT * FROM vw_ActiveRequests;


-- High priority problems
SELECT * 
FROM MaintenanceRequests
WHERE Priority = 'High';

-- Requests reported this month
SELECT *
FROM MaintenanceRequests
WHERE MONTH(DateReported) = MONTH(GETDATE())
AND YEAR(DateReported) = YEAR(GETDATE());

-- Who reported what and where
SELECT
   o.FirstName,
    o.LastName,
    b.BuildingName,
    mr.Description,
    mr.Status
FROM MaintenanceRequests mr
JOIN Officials o ON mr.OfficialID = o.OfficialID
JOIN Buildings b ON MR.BuildingID = b.BuildingID;

-- Buildings with most issues
SELECT TOP 5
    b.BuildingName,
    COUNT(mr.RequestID) AS TotalIssues
FROM Buildings b
JOIN MaintenanceRequests mr ON b.BuildingID = mr.BuildingID
GROUP BY b.BuildingName
ORDER BY TotalIssues DESC;

-- Contractor workload
SELECT
    sp.CompanyName,
    COUNT(wo.WorkOrderID) AS JobsHandled
FROM ServiceProviders sp
LEFT JOIN WorkOrders wo ON sp.ProviderID = wo.ProviderID
GROUP BY sp.CompanyName
ORDER BY JobsHandled DESC;

-- Total maintenance cost per building
SELECT
    b.BuildingName,
    SUM(wo.Cost) AS TotalMaintenanceCost
FROM Buildings b
JOIN MaintenanceRequests mr ON B.BuildingID = MR.BuildingID
JOIN WorkOrders wo ON MR.RequestID = wo.RequestID
GROUP BY b.BuildingName
ORDER BY TotalMaintenanceCost DESC;

-- Average repair time
SELECT
    AVG(DATEDIFF(DAY, AssignedDate, CompletionDate)) AS AvgRepairDays
FROM WorkOrders
WHERE CompletionDate IS NOT NULL;

-- Overdue repairs (more than 7 days)
SELECT
    WO.WorkOrderID,
    B.BuildingName,
    WO.AssignedDate
FROM WorkOrders WO
JOIN MaintenanceRequests MR ON WO.RequestID = MR.RequestID
JOIN Buildings b ON MR.BuildingID = b.BuildingID
WHERE wo.CompletionDate IS NULL
AND DATEDIFF(DAY, wo.AssignedDate, GETDATE()) > 7;
