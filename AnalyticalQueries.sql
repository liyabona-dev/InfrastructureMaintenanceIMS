/*
ANALYTICAL QUERIES

Purpose:
This file contains decision-support queries used to analyse operational data within the Infrastructure Maintenance
Information System. The queries evaluate workload distribution, service provider performance, maintenance delays
and infrastructure health.

The results generated here simulate reports that management would use for planning, monitoring performance,
and improving service delivery.
*/

--=========================================================================================================================
-- Building with the highest number of maintenance requests.
-- Concepts used: SELECT TOP 1, COUNT, INNER JOIN, GROUP BY, ORDER BY
-- Insight: Helps management identify which building has the most operational issues and may require budget attention.
--=========================================================================================================================
SELECT TOP 1
    b.BuildingName,
    COUNT(mr.RequestID) AS TotalRequests
FROM Buildings b
JOIN MaintenanceRequests mr
    ON b.BuildingID = mr.BuildingID
GROUP BY b.BuildingName
ORDER BY TotalRequests DESC;

--=========================================================================================================================
-- Buildings with currently unresolved maintenance issues.
-- Concepts used: SUBQUERY, NOT IN
-- Insight: Shows buildings that still have active problems.
--=========================================================================================================================
SELECT DISTINCT
    b.BuildingName
FROM Buildings b
JOIN MaintenanceRequests mr
    ON b.BuildingID = mr.BuildingID
WHERE mr.Status NOT IN ('Completed','Cancelled');

--=========================================================================================================================
-- Total number of pending maintenence request in the system.
-- Concepts used: COUNT 
-- Insight: Measures current backlog.
--=========================================================================================================================
SELECT 
    COUNT(*) AS TotalPendingRequests
FROM MaintenanceRequests
WHERE Status = 'Pending';

--=========================================================================================================================
-- Official who who reports the most issues frequently.
-- Concepts used: SELECT TOP 1, COUNT,  INNER JOIN, GROUP BY, ORDER BY
-- Insight: Identifies high-reporting officials — may indicate building problems or proactive reporting.
--=========================================================================================================================
SELECT TOP 1
    o.FirstName,
    o.LastName,
    COUNT(mr.RequestID) AS TotalReports
FROM Officials o
JOIN MaintenanceRequests mr
    ON o.OfficialID = mr.OfficialID
GROUP BY o.FirstName, o.LastName
ORDER BY TotalReports DESC;

--========================================================================================================================
-- Service Provider who has completed msot work orders.
-- Concepts used: SELECT TOP 1, INNER JOIN, GROUP BY, WHERE, ORDER BY
-- Insight: Measures contractor performance and productivity.
--========================================================================================================================
SELECT TOP 1
    sp.CompanyName,
    COUNT(w.WorkOrderID) AS CompletedJobs
FROM ServiceProviders sp
JOIN WorkOrders w
    ON sp.ProviderID = w.ProviderID
WHERE w.WorkStatus = 'Completed'
GROUP BY sp.CompanyName
ORDER BY CompletedJobs DESC;

--==========================================================================================================================
-- Average time taken to complete the most work orders.
-- Concepts used: AVG, DATEDIFF, DAY, WHERE
-- Insight: Shows efficiency of maintenance process.
--==========================================================================================================================
SELECT 
    AVG(DATEDIFF(DAY, AssignedDate, CompletionDate)) AS AvgCompletionDays
FROM WorkOrders
WHERE CompletionDate IS NOT NULL;

--=========================================================================================================================
-- The oldest unresolved maintenance request.
-- Concepts used: SELECT TOP 1, WHERE,ORDER BY
-- Insight: Highlights overdue issues that need urgent attention.
--========================================================================================================================
SELECT TOP 1
    RequestID,
    Description,
    DateReported
FROM MaintenanceRequests
WHERE Status NOT IN ('Completed','Cancelled')
ORDER BY DateReported ASC;

--========================================================================================================================
-- The percentage of completed vs pending maintenance requests.
-- Concepts used: SUM, COUNT, OVER
-- Insight: Provides performance distribution across request statuses.
--=========================================================================================================================
SELECT
    Status,
    COUNT(*) * 100.0 / SUM(COUNT(*)) OVER() AS Percentage
FROM MaintenanceRequests
GROUP BY Status;

--==========================================================================================================================
-- Service providers with active unfinished work orders.
-- Concepts used: DISTINCT, INNER JOIN, WHERE
-- Insight: Shows which contractors are currently busy.
--==========================================================================================================================
SELECT DISTINCT
    sp.CompanyName
FROM ServiceProviders sp
JOIN WorkOrders w
    ON sp.ProviderID = w.ProviderID
WHERE w.WorkStatus IN ('Assigned','In Progress');

--==========================================================================================================================
-- Monthly trend of maintenance requests.
-- Concepts used: COUNT, GROUP BY, ORDER BY
-- Insight: Helps identify seasonal spikes or operational trends.
--==========================================================================================================================
SELECT 
    FORMAT(DateReported, 'yyyy-MM') AS Month,
    COUNT(*) AS TotalRequests
FROM MaintenanceRequests
GROUP BY FORMAT(DateReported, 'yyyy-MM')
ORDER BY Month;

