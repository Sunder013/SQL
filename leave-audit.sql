USE employee_leave_management;

#32-- Stored Procedure — Total Approved Leave Days
DELIMITER //

CREATE PROCEDURE Get_Approved_Leave_Days(IN p_employee_id INT)
BEGIN
    SELECT
        e.employee_name,
        COALESCE(SUM(lr.total_days), 0) AS total_approved_leave_days
    FROM Employees e
    LEFT JOIN Leave_Requests lr
        ON e.employee_id = lr.employee_id
        AND lr.status = 'Approved'
    WHERE e.employee_id = p_employee_id
    GROUP BY e.employee_id, e.employee_name;
END //

DELIMITER ;


CALL Get_Approved_Leave_Days(101);

#33 - Trigger — Log New Leave Requests
CREATE TABLE Leave_Request_Log (
    log_id INT AUTO_INCREMENT PRIMARY KEY,
    leave_id INT,
    employee_id INT,
    leave_type_id INT,
    status VARCHAR(20),
    created_date DATE
);


DELIMITER //

CREATE TRIGGER trg_leave_request_log
AFTER INSERT ON Leave_Requests
FOR EACH ROW
BEGIN
    INSERT INTO Leave_Request_Log
    (
        leave_id,
        employee_id,
        leave_type_id,
        status,
        created_date
    )
    VALUES
    (
        NEW.leave_id,
        NEW.employee_id,
        NEW.leave_type_id,
        NEW.status,
        CURRENT_DATE()
    );
END //

DELIMITER ;






#Q34. Trigger — Leave Status History
CREATE TABLE Leave_Status_History (
    history_id INT AUTO_INCREMENT PRIMARY KEY,
    leave_id INT,
    employee_id INT,
    old_status VARCHAR(20),
    new_status VARCHAR(20),
    change_date DATE
);

DELIMITER //

CREATE TRIGGER trg_leave_status_history
AFTER UPDATE ON Leave_Requests
FOR EACH ROW
BEGIN
    IF NOT (OLD.status <=> NEW.status) THEN

        INSERT INTO Leave_Status_History
        (
            leave_id,
            employee_id,
            old_status,
            new_status,
            change_date
        )
        VALUES
        (
            NEW.leave_id,
            NEW.employee_id,
            OLD.status,
            NEW.status,
            CURRENT_DATE()
        );

    END IF;
END //

DELIMITER ;


