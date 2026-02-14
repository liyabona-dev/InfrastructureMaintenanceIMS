
CREATE PROCEDURE sp_LogMaintenanceRequest
    @OfficialID INT,
    @BuildingID INT,
    @Description VARCHAR(255),
    @Priority VARCHAR(20)
AS
BEGIN
    SET NOCOUNT ON;

    INSERT INTO MaintenanceRequests
        (OfficialID, BuildingID, Description, Priority, Status, DateReported)
    VALUES
        (@OfficialID, @BuildingID, @Description, @Priority, 'Pending', GETDATE());
END;
GO

CREATE PROCEDURE sp_CreateWorkOrder
    @RequestID INT,
    @ProviderID INT
AS
BEGIN
    SET NOCOUNT ON;

    -- Only allow assignment if request exists and not already assigned
    IF EXISTS (
        SELECT 1 FROM WorkOrders WHERE RequestID = @RequestID
    )
    BEGIN
        PRINT 'Work order already exists for this request';
        RETURN;
    END

    INSERT INTO WorkOrders
        (RequestID, ProviderID, AssignedDate, WorkStatus)
    VALUES
        (@RequestID, @ProviderID, GETDATE(), 'Assigned');

    -- Update request status
    UPDATE MaintenanceRequests
    SET Status = 'Assigned'
    WHERE RequestID = @RequestID;
END;
GO


CREATE PROCEDURE sp_UpdateWorkStatus
    @WorkOrderID INT,
    @NewStatus VARCHAR(25)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE WorkOrders
    SET WorkStatus = @NewStatus
    WHERE WorkOrderID = @WorkOrderID;

    -- Sync request status
    IF @NewStatus = 'In Progress'
    BEGIN
        UPDATE MaintenanceRequests
        SET Status = 'In Progress'
        WHERE RequestID =
            (SELECT RequestID FROM WorkOrders WHERE WorkOrderID = @WorkOrderID);
    END
END;
GO

CREATE PROCEDURE sp_CompleteWorkOrder
    @WorkOrderID INT,
    @Cost DECIMAL(10,2)
AS
BEGIN
    SET NOCOUNT ON;

    UPDATE WorkOrders
    SET WorkStatus = 'Completed',
        CompletionDate = GETDATE(),
        Cost = @Cost
    WHERE WorkOrderID = @WorkOrderID;

    UPDATE MaintenanceRequests
    SET Status = 'Completed'
    WHERE RequestID =
        (SELECT RequestID FROM WorkOrders WHERE WorkOrderID = @WorkOrderID);
END;
GO
