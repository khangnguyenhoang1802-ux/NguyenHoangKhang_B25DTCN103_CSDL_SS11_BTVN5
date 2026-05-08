DELIMITER //

CREATE PROCEDURE GetPatientDebt(
    IN p_PatientID INT,
    IN p_Phone VARCHAR(15),
    OUT p_TotalDebt DECIMAL(15,2),
    OUT p_StatusMessage VARCHAR(255)
)
BEGIN
    IF p_PatientID IS NULL AND (p_Phone IS NULL OR p_Phone = '') THEN
        SET p_TotalDebt = 0;
        SET p_StatusMessage = 'LỖI: Vui lòng nhập ID hoặc Số điện thoại để tra cứu!';
    
    ELSE
        SET p_TotalDebt = NULL;

        IF p_PatientID IS NOT NULL THEN
            SELECT TotalDebt INTO p_TotalDebt 
            FROM Patients 
            WHERE PatientID = p_PatientID;
        END IF;

        IF p_TotalDebt IS NULL AND p_Phone IS NOT NULL THEN
            SELECT TotalDebt INTO p_TotalDebt 
            FROM Patients 
            WHERE Phone = p_Phone;
        END IF;

        IF p_TotalDebt IS NULL THEN
            SET p_TotalDebt = 0;
            SET p_StatusMessage = 'THÔNG BÁO: Không tìm thấy thông tin bệnh nhân này.';
        ELSE
            SET p_StatusMessage = 'THÀNH CÔNG: Đã tìm thấy thông tin công nợ.';
        END IF;
        
    END IF;
END //

DELIMITER ;

CALL GetPatientDebt(1, NULL, @debt, @msg);
SELECT @debt AS TotalDebt, @msg AS Status;

CALL GetPatientDebt(NULL, '0901234567', @debt, @msg);
SELECT @debt AS TotalDebt, @msg AS Status;

CALL GetPatientDebt(NULL, NULL, @debt, @msg);
SELECT @debt AS TotalDebt, @msg AS Status;

CALL GetPatientDebt(9999, '0000000000', @debt, @msg);
SELECT @debt AS TotalDebt, @msg AS Status;