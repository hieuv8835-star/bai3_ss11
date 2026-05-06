DELIMITER //

CREATE PROCEDURE CalculateFinalBill(
    IN p_total_cost DECIMAL(12,2),
    IN p_patient_type VARCHAR(20),
    OUT p_final_amount DECIMAL(12,2),
    OUT p_message VARCHAR(255)
)
BEGIN

    -- Kiểm tra chi phí hợp lệ
    IF p_total_cost < 0 THEN
        SET p_final_amount = 0;
        SET p_message = 'Lỗi: Chi phí không hợp lệ';

    ELSE
        -- Tính toán theo diện bệnh nhân
        CASE p_patient_type
            WHEN 'BHYT' THEN
                SET p_final_amount = p_total_cost * 0.2;

            WHEN 'VIP' THEN
                SET p_final_amount = p_total_cost * 0.9;

            WHEN 'THUONG' THEN
                SET p_final_amount = p_total_cost;

            ELSE
                SET p_final_amount = p_total_cost;
        END CASE;

        SET p_message = 'Đã tính toán xong';
    END IF;

END //

DELIMITER ;
-- BHYT (chỉ trả 20%)
CALL CalculateFinalBill(1000000, 'BHYT', @amount, @msg);
SELECT @amount, @msg;

-- VIP (giảm 10%)
CALL CalculateFinalBill(1000000, 'VIP', @amount, @msg);
SELECT @amount, @msg;

-- THUONG (trả đủ)
CALL CalculateFinalBill(1000000, 'THUONG', @amount, @msg);
SELECT @amount, @msg;

-- Lỗi: chi phí âm
CALL CalculateFinalBill(-500000, 'VIP', @amount, @msg);
SELECT @amount, @msg;