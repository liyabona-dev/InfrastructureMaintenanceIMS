
-- ==========================================================
-- View 1: Active Maintenance Requests 
-- Purpose : Shows all open problems in buildings
-- ===========================================================
CREATE VIEW vw_ActiveRequests AS
 SELECT 
 mr.RequestID,
 o.FirstName + ' ' + o.LastName AS ReportedBy,
 b.BuildingName,
 mr.Description,
 mr.Priority,
 mr.DateReported,
 mr.Status

FROM MaintenanceRequests mr
JOIN Officials o ON mr.OfficialID = o.OfficialID
JOIN Buildings b ON mr.BuildingID = b.BuildingID
WHERE mr.Status NOT IN ('Completed','Cancelled');

-- ==========================================================
-- View 2: Work Order Details
-- Purpose : Shows contractor assignments
-- ===========================================================
CREATE VIEW vw_WorkOrderDetails AS
SELECT    
    wo.WorkOrderID,
    b.BuildingName,
    sp.CompanyName AS ServiceProvider,
    mr.Description,
    wo.AssignedDate,
    wo.CompletionDate,
    wo.WorkStatus,
    wo.Cost
FROM WorkOrders wo
JOIN MaintenanceRequests mr ON wo.RequestID = mr.RequestID
JOIN Buildings b ON mr.BuildingID = b.BuildingID
JOIN ServiceProviders sp ON wo.ProviderID = sp.ProviderID;
    
-- ==========================================================
-- View 3: Building Maintenance History
-- Purpose : Shows past repairs per building
-- ===========================================================
CREATE VIEW vw_BuildingHistory AS
SELECT 
    b.BuildingName,
    mr.Description,
    wo.WorkStatus,
    wo.Cost,
    wo.CompletionDate
FROM Buildings b
LEFT JOIN MaintenanceRequests mr ON b.BuildingID = mr.BuildingID
LEFT JOIN WorkOrders wo on mr.RequestID = wo.RequestID;

-- ==========================================================
-- View 4: Contractor Performance
-- Purpose : Shows the performance of a contractor
-- ===========================================================
CREATE VIEW vw_ContractorPerformance AS
SELECT
    sp.CompanyName,
    COUNT(wo.WorkOrderID) AS TotalJobs,
    SUM(wo.Cost) AS TotalCost
FROM ServiceProviders sp
LEFT JOIN WorkOrders wo ON sp.ProviderID = wo.ProviderID
GROUP BY sp.CompanyName;

-- ==========================================================
-- View 5: Requests per Building
-- Purpose : Identifies hotspot buildings
-- ===========================================================
CREATE VIEW vw_BuildingRequestSummary AS
SELECT
    b.BuildingName,
    COUNT(mr.RequestID) AS TotalRequests
FROM Buildings b
LEFT JOIN MaintenanceRequests mr ON B.BuildingID = mr.BuildingID
GROUP BY b.BuildingName;






