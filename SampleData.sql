-- Insert into Buildings Table
--==========================================================================================================
INSERT INTO Buildings (BuildingName, Location, BuildingType) VALUES
('Home Affairs Office', 'East London CBD', 'Government Office'),
('Labour Department', 'Quigney', 'Government Office'),
('Public Works Regional Office', 'Southernwood', 'Head Office'),
('Community Health Clinic', 'Mdantsane', 'Clinic'),
('Traffic Department', 'Beacon Bay', 'Municipal'),
('Magistrate Court', 'East London North', 'Judicial'),
('SAPS Station', 'Cambridge', 'Security'),
('Education District Office', 'Vincent', 'Government Office'),
('Social Development Office', 'Duncan Village', 'Government Office'),
('Municipal Library', 'Gonubie', 'Public Facility');

-- Insert into Officials Table
--===========================================================================================================
INSERT INTO Officials (FirstName, LastName, Email, Phone, BuildingID) VALUES
('Sipho','Ndlovu','sipho.ndlovu@gov.za','0712345678',1),
('Ayanda','Mkhize','ayanda.mkhize@gov.za','0723456789',2),
('Thabo','Dlamini','thabo.dlamini@gov.za','0734567890',3),
('Lerato','Molefe','lerato.molefe@gov.za','0745678901',4),
('Zanele','Nkosi','zanele.nkosi@gov.za','0756789012',5),
('Bongani','Khumalo','bongani.khumalo@gov.za','0761111111',6),
('Nomsa','Cele','nomsa.cele@gov.za','0762222222',7),
('Peter','Jacobs','peter.jacobs@gov.za','0763333333',8),
('Amanda','Peters','amanda.peters@gov.za','0764444444',9),
('Sibusiso','Zulu','sibusiso.zulu@gov.za','0765555555',10);

-- Insert into ServiceProviders Table
--==========================================================================================================
INSERT INTO ServiceProviders (CompanyName, ServiceType, Phone, Email, Status) VALUES
('ABC Plumbing','Plumbing','0611111111','abc@plumbing.co.za','Active'),
('Bright Electrical','Electrical','0622222222','bright@electrical.co.za','Active'),
('CoolAir Systems','HVAC','0633333333','coolair@hvac.co.za','Active'),
('FixIt All','General Maintenance','0644444444','fixit@maint.co.za','Active'),
('SecureTech','Security Systems','0655555555','secure@tech.co.za','Active'),
('Rapid Plumbing','Plumbing','0661111111','rapid@plumb.co.za','Active'),
('PowerPro Electrical','Electrical','0662222222','powerpro@elec.co.za','Active'),
('ChillTech Cooling','HVAC','0663333333','chill@cool.co.za','Active'),
('BuildRight Repairs','General Maintenance','0664444444','buildright@repair.co.za','Active'),
('SafeWatch Security','Security Systems','0665555555','safewatch@sec.co.za','Active');


-- Officials log maintenance issues
--==========================================================================================================
EXEC sp_LogMaintenanceRequest 1,1,'Water leaking in restroom','High';
EXEC sp_LogMaintenanceRequest 2,2,'Lights not working in hallway','Medium';
EXEC sp_LogMaintenanceRequest 3,3,'Air conditioner not cooling','High';
EXEC sp_LogMaintenanceRequest 4,4,'Broken door lock','Low';
EXEC sp_LogMaintenanceRequest 5,5,'CCTV camera offline','Critical';
EXEC sp_LogMaintenanceRequest 6,6,'Burst pipe outside building','High';
EXEC sp_LogMaintenanceRequest 7,7,'Faulty electrical sockets','Medium';
EXEC sp_LogMaintenanceRequest 8,8,'Aircon making loud noise','Low';
EXEC sp_LogMaintenanceRequest 3,3,'Generator not starting during power outage','High';
EXEC sp_LogMaintenanceRequest 8,8,'Lift stuck between floors with people in','Critical';
EXEC sp_LogMaintenanceRequest 3,3,'Water pipe burst','High';
EXEC sp_LogMaintenanceRequest 7,7,'Cell lock-up doors locked','Critical';
EXEC sp_LogMaintenanceRequest 4,4,'Broken water tank affecting drinking water supply','Critical';
EXEC sp_LogMaintenanceRequest 6,6,'Air con system not functioning','High';
EXEC sp_LogMaintenanceRequest 3,3,'Burntout lights','Medium';

-- Creating work orders, assigning contractors
--==========================================================================================================
EXEC sp_CreateWorkOrder 1,1;
EXEC sp_CreateWorkOrder 2,2;
EXEC sp_CreateWorkOrder 3,3;
EXEC sp_CreateWorkOrder 4,4;
EXEC sp_CreateWorkOrder 5,5;
EXEC sp_CreateWorkOrder 6,6;
EXEC sp_CreateWorkOrder 7,7;
EXEC sp_CreateWorkOrder 8,8;
EXEC sp_CreateWorkOrder 9,2;
EXEC sp_CreateWorkOrder 10,9;
EXEC sp_CreateWorkOrder 11,1;
EXEC sp_CreateWorkOrder 12,5;
EXEC sp_CreateWorkOrder 13,6;
EXEC sp_CreateWorkOrder 14,8;
EXEC sp_CreateWorkOrder 15,2;

-- Updating work status
--==========================================================================================================
EXEC sp_UpdateWorkStatus 17,'Completed';
EXEC sp_UpdateWorkStatus 18,'Completed';
EXEC sp_UpdateWorkStatus 19,'Completed';
EXEC sp_UpdateWorkStatus 20,'In Progress';
EXEC sp_UpdateWorkStatus 21,'Completed';
EXEC sp_UpdateWorkStatus 22,'In Progress';
EXEC sp_UpdateWorkStatus 23,'Assigned';
EXEC sp_UpdateWorkStatus 24,'Assigned';
EXEC sp_UpdateWorkStatus 25,'Completed';
EXEC sp_UpdateWorkStatus 26,'Completed';
EXEC sp_UpdateWorkStatus 27,'Completed';
EXEC sp_UpdateWorkStatus 28,'Completed';
EXEC sp_UpdateWorkStatus 29,'Completed';
EXEC sp_UpdateWorkStatus 30,'In Progress';
EXEC sp_UpdateWorkStatus 31,'Assigned';

-- Recording jobs completed
--==========================================================================================================
EXEC sp_CompleteWorkOrder 17,1500.00;
EXEC sp_CompleteWorkOrder 18,800.00;
EXEC sp_CompleteWorkOrder 19,3200.00;
EXEC sp_CompleteWorkOrder 21,2500.00;
EXEC sp_CompleteWorkOrder 25,9500.00;
EXEC sp_CompleteWorkOrder 26,1500.00;
EXEC sp_CompleteWorkOrder 27,11200.00;
EXEC sp_CompleteWorkOrder 28,1600.00;
EXEC sp_CompleteWorkOrder 29,6000.00;

