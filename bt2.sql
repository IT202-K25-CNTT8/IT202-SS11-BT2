/* =========================================================
   [BÀI TẬP] LỖ HỔNG NHẬP KHO VẬT TƯ
   ========================================================= */

/* =========================
   PHẦN A: PHÂN TÍCH
   ========================= */

-- 1. Tái hiện lỗi (nhập nhầm số âm)
CALL AddInventory(10, -500);

-- 2. Giải thích:
-- Procedure không kiểm tra dữ liệu đầu vào
-- nên p_quantity âm làm stock_quantity bị trừ đi


/* =========================
   PHẦN B: SỬA CHỮA
   ========================= */

-- 1. Xóa thủ tục cũ
DROP PROCEDURE IF EXISTS AddInventory;

-- 2. Tạo lại thủ tục đã fix
DELIMITER //

CREATE PROCEDURE AddInventory(IN p_item_id INT, IN p_quantity INT)
BEGIN
    -- Chỉ cho phép nhập kho khi số lượng > 0
    IF p_quantity > 0 THEN
        UPDATE Inventory
        SET stock_quantity = stock_quantity + p_quantity
        WHERE item_id = p_item_id;
    END IF;
END //

DELIMITER ;