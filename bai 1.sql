CREATE DATABASE RikkeiClinicDB_database;
USE RikkeiClinicDB_database;

CREATE TABLE Appointments (
	appointment_id  INT PRIMARY KEY,
    patient_name VARCHAR(100),
    appointment_date DATETIME
);

INSERT INTO Appointments (appointment_id, patient_name, appointment_date)
VALUES
(101, 'Nguyen Van A', '2026-07-10 08:00:00'),
(102, 'Tran Thi B', '2026-07-11 09:30:00'),
(103, 'Le Van C', '2026-07-12 10:00:00'),
(104, 'Pham Thi D', '2026-07-15 14:00:00');

DELIMITER //
CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN 
	IF OLD.appointment_date < NOW() THEN 
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi: không thể đặt lịch vào thời điểm trong quá khứ!';
	END IF;
END //
DELIMITER ;

-- PHẦN A
UPDATE Appointments
SET appointment_date = '2025-01-10 09:00:00'
WHERE appointment_id = 104;
-- OLD.appointment_date là giá trị lịch khám cũ trước khi cập nhật.
-- NEW.appointment_date là giá trị lịch khám mới sau khi người dùng sửa.
-- Lỗi xảy ra vì trigger đem OLD.appointment_date đi so sánh với NOW() nên thay vì kiểm tra NEW.appointment_date.
-- Vì thế nên lịch cũ ban đầu hợp lệ nên đc cập nhật.

-- Phần B 
DROP TRIGGER IF EXISTS PreventPastAppointments;

DELIMITER //
CREATE TRIGGER PreventPastAppointments
BEFORE UPDATE ON Appointments
FOR EACH ROW
BEGIN
	IF NEW.appointment_date < NOW() THEN
		SIGNAL SQLSTATE '45000' SET MESSAGE_TEXT = 'Lỗi! Không thể đặt lịch vào thời điểm trong quá khứ! ';
	END IF;
END //
DELIMITER ;

UPDATE Appointments
SET appointment_date = '2025-01-10 09:00:00'
WHERE appointment_id = 104;
-- Ko update đc nữa
