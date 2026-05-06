create database cau3;
use cau3;

create table Patients (
    patient_id int primary key auto_increment,
    patient_name varchar(100) not null,
    patient_type enum('BHYT', 'VIP', 'THUONG') not null, -- BHYT, VIP, THUONG
    total_cost decimal(18, 3) not null
);

INSERT INTO Patients (patient_name, patient_type, total_cost) 
VALUES
	('Dansuraito', 'BHYT', 1000),
	('Thoái Văn', 'VIP', 3060),
	('Suy Cong', 'THUONG', 6300),
	('Dick Grayson', 'VIP', -6900);
    
-- dữ liệu đầu vào: p_patient_type → Diện bệnh nhân, p_total_cost → Tổng chi phí
-- dữ liệu đầu ra: số tiển phải thu → p_total_amount thông báo → p_message

-- Các bước
-- Nếu p_total_cost < 0 thì set p_total_amount = 0 và set p_message = 'Lỗi: Chi phí không hợp lệ'
-- Ngược lại:
-- Nếu BHYT set p_total_amount = p_total_cost * 0.2
-- Nếu VIP set set p_total_amount = p_total_cost * 0.9
-- Nếu THUONG giữ nguyên
-- Lấy ra ngoài:
-- p_total_amount
-- message "Đã tính toán xong"

-- code
delimiter //
create procedure CalculateAmount (
	in p_patient_type varchar(10),
	in p_total_cost decimal(18, 3),
    out p_total_amount decimal(18, 3),
    out p_message varchar(100)
)
begin
	if p_total_cost < 0 then
		set p_total_amount = 0;
        set p_message = 'Lỗi: Chi phí không hợp lệ';
	else 
		if p_patient_type = 'BHYT' then
			set p_total_amount = p_total_cost * 0.2;
		elseif p_patient_type = 'VIP' then
			set p_total_amount = p_total_cost * 0.9;
		else
			set p_total_amount = p_total_cost;
		end if;
		set p_message = 'Đã tính toán xong';
	end if;
end //
delimiter ;	

-- test
call CalculateAmount ('BHYT', 1000, @total_amount, @message);
select @total_amount, @message;

call CalculateAmount ('VIP', 3060, @total_amount, @message);
select @total_amount, @message;

call CalculateAmount ('THUONG', 6300 ,@total_amount, @message);
select @total_amount, @message;

call CalculateAmount ('VIP', -6900 ,@total_amount, @message);
select @total_amount, @message;