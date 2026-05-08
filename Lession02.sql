DELIMITER / /
CREATE TRIGGER PreventStatusRevert 
BEFORE UPDATE ON Appointments 
FOR EACH ROW 
BEGIN
-- Lỗi logic: Dùng NEW thay vì OLD khiến toàn bộ hệ thông bị "tê liệt" 
IF NEW. status = 'Completed' THEN 
SIGNAL SQLSTATE '45000' 
SET MESSAGE_TEXT = 'Lôi: Không được phép thao tác trên lịch khám này!' ;
END IF; 
END / /
DELIMITER ;

UPDATE Appointments 
SET status='Completed'
WHERE appointment_id = 104;

/*
	Để kiểm tra xem một lịch khám trong quá khứ đã hoàn thành hay chưa, bạn phải dùng đối tượng OLD
Vì OLD đại diện cho dữ liệu hiện đang tồn tại trong cơ sở dữ liệu trước khi thay đổi diễn ra. Trạng 
thái "đã hoàn thành hay chưa" của một lịch khám trong quá khứ là thông tin thực tế đã được lưu từ 
trước, trong khi NEW chỉ chứa dữ liệu mới mà người dùng đang cố gắng cập nhật vào.
*/
DROP TRIGGER PreventStatusRevert ;

DELIMITER //
CREATE TRIGGER PreventStatusRevert 
BEFORE UPDATE ON Appointments 
FOR EACH ROW
BEGIN 
IF OLD.STATUS ='COMPLETED' THEN 
SIGNAL SQLSTATE '45000' 
SET message_text='Lôi: Không được phép thao tác trên lịch khám này!';
END IF;
END //
DELIMITER ;

