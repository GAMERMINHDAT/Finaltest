CREATE DATABASE Onetest;

CREATE SCHEMA Hotel;

set search_path to Hotel;

CREATE TABLE Customer(
    customer_id VARCHAR(5) PRIMARY KEY,
    customer_full_name VARCHAR(100) ,
    customer_email VARCHAR(100) UNIQUE,
    customer_phone VARCHAR(15),
    customer_address VARCHAR(255)
);

CREATE TABLE Room(
    room_id VARCHAR(5) PRIMARY KEY ,
    room_type VARCHAR(50),
    room_price DECIMAL(10,2),
    room_status VARCHAR(20),
    room_area INT
);

CREATE TABLE Booking(
    booking_id SERIAL PRIMARY KEY,
    customer_id VARCHAR(5) REFERENCES Customer(customer_id),
    room_id VARCHAR(5) REFERENCES Room(room_id),
    check_in_date DATE,
    check_out_date DATE,
    total_amount DECIMAL(10,2)
);

CREATE TABLE Payment(
    payment_id SERIAL PRIMARY KEY,
    booking_id INT REFERENCES Booking(booking_id),
    payment_method VARCHAR(50),
    payment_date DATE,
    payment_amount DECIMAL(10,2)
);
--Chèn dữ liệu
INSERT INTO Customer(customer_id, customer_full_name, customer_email, customer_phone, customer_address)
VALUES
('C001','Nguyen Anh Tu','tu.nguyen@example.com','0912345678','Hanoi, Vietnam'),
('C002','Tran Thi Mai','mai.tran@example.com','0923456789','Ho Chi Minh, Vietnam'),
('C003','Le Minh Hoang','hoang.le@example.com','0934567890','Danang, Vietnam'),
('C004','Pham Hoang Nam','nam.pham@example.com','0945678901','Hue, Vietnam'),
('C005','Vu Minh Thu','thu.vu@example.com','0956789012','Hai Phong, Vietnam');

INSERT INTO Room(room_id, room_type, room_price, room_status, room_area)
VALUES
    ('R001','Single','100.0','Available','25'),
    ('R002','Double','150.0','Booked','40'),
    ('R003','Suite','250.0','Available','60'),
    ('R004','Single','120.0','Booked','30'),
    ('R005','Double','160.0','Available','35');


INSERT INTO Booking(booking_id, customer_id, room_id, check_in_date, check_out_date,total_amount)
VALUES
    ('1','C001','R001','2025-03-01','2025-03-05',400.0),
    ('2','C002','R002','2025-03-02','2025-03-06',600.0),
    ('3','C003','R003','2025-03-03','2025-03-07',1000.0),
    ('4','C004','R004','2025-03-04','2025-03-08',480.0),
    ('5','C005','R005','2025-03-05','2025-03-09',800.0);

INSERT INTO Payment(payment_id,booking_id, payment_method, payment_date, payment_amount)
VALUES
    ('1','1','Cash','2025-03-05','400.0'),
    ('2','2','Credit Card','2025-03-06','600.0'),
    ('3','3','Bank Transfer','2025-03-07','1000.0'),
    ('4','4','Cash','2025-03-08','480.0'),
    ('5','5','Credit Card','2025-03-09','800.0');


--3. Cập nhật dữ liệu (6 điểm) Viết câu lệnh UPDATE để cập nhật lại total_amount trong bảng Booking theo công
-- thức: total_amount = total_amount * 0.9 cho những bản ghi có ngày check_in trước ngày 3/3/2025.
UPDATE Booking set total_amount = total_amount * 0.9 WHERE check_in_date < '3/3/2025';
--4. Xóa dữ liệu (6 điểm) Viết câu lệnh DELETE để xóa các thanh toán trong bảng Payment nếu:
--Phương thức thanh toán (payment_method) là "Cash".
--Và tổng tiền thanh toán (payment_amount) nhỏ hơn 500.
DELETE FROM Payment
WHERE payment_method ='Cash' AND SUM(payment_amount) < 500;
--PHẦN 2: Truy vấn dữ liệu
--5. (3 điểm) Lấy thông tin khách hàng gồm: mã khách hàng, họ tên, email, số điện thoại được sắp xếp theo họ tên khách hàng giảm dần.
SELECT customer_id,customer_full_name, customer_email, customer_phone
FROM  Customer
ORDER BY customer_full_name DESC;
--6. (3 điểm) Lấy thông tin các phòng khách sạn gồm: mã phòng, loại phòng, giá phòng và diện tích phòng, sắp xếp theo diện tích phòng tăng dần.
SELECT room_id, room_type, room_price,room_area
FROM  Room
ORDER BY room_area ASC ;
--7. (3 điểm) Lấy thông tin khách hàng và phòng khách sạn đã đặt gồm: họ tên khách hàng, mã phòng, ngày nhận phòng và ngày trả phòng.
SELECT customer_full_name,room_id,check_in_date, check_out_date
FROM  Customer c JOIN Booking B on  c.customer_id = B.customer_id
GROUP BY customer_full_name, room_id, check_in_date, check_out_date
;
--8. (3 điểm) Lấy danh sách khách hàng và tổng tiền đã thanh toán khi đặt phòng, gồm mã khách hàng, họ tên khách hàng, phương thức
-- thanh toán và số tiền thanh toán, sắp xếp theo số tiền thanh toán tăng dần.
SELECT c.customer_id,c.customer_full_name,p.payment_method,p.payment_amount
FROM Customer c JOIN Booking B on c.customer_id = B.customer_id
JOIN Payment P on B.booking_id = P.booking_id
GROUP BY c.customer_id, c.customer_full_name, p.payment_method, payment_amount
ORDER BY payment_amount ASC;
--9. (3 điểm) Lấy tất cả thông tin khách hàng từ vị trí thứ 2 đến thứ 4 trong bảng Customer được sắp xếp theo tên khách hàng (Z-A).
SELECT*FROM Customer
ORDER BY customer_full_name DESC
LIMIT 3
OFFSET 1;
--10. (5 điểm) Lấy danh sách khách hàng đã đặt ít nhất 2 phòng gồm : mã khách hàng, họ tên khách hàng và số lượng phòng đã đặt.
SELECT c.customer_id,c.customer_full_name,count(room_id)
FROM Customer c JOIN Booking B on c.customer_id = B.customer_id
GROUP BY c.customer_id, c.customer_full_name
HAVING count(room_id)>=2;
--11. (5 điểm) Lấy danh sách các phòng từng có ít nhất 3 khách hàng đặt, gồm mã phòng, loại phòng, giá phòng và số lần đã đặt.
select r.room_id,r.room_type,r.room_price,count(distinct booking_id)
from Room r join Booking B on r.room_id = B.room_id
group by r.room_id,r.room_type,r.room_price
having count(distinct booking_id) >=3;
--12. (5 điểm) Lấy danh sách các khách hàng có tổng số tiền đã thanh toán lớn hơn 1000, gồm mã khách hàng, họ tên khách
-- hàng, mã phòng, tổng số tiền đã thanh toán.
select c.customer_id,c.customer_full_name,B.room_id,sum(P.payment_amount)
from Customer c join Booking B on c.customer_id = B.customer_id
                join Payment P on B.booking_id = P.booking_id
group by c.customer_id,c.customer_full_name,B.room_id
having sum(P.payment_amount) > 1000;
--13. (6 điểm) Lấy danh sách các khách hàng gồm : mã KH, Họ tên, email, sđt có họ tên chứa chữ "Minh" hoặc địa chỉ ở "Hanoi".
-- Sắp xếp kết quả theo họ tên tăng dần.
SELECT customer_id,customer_full_name,customer_email,customer_phone,customer_address
FROM  Customer
WHERE customer_full_name ='Minh' OR customer_address = 'Hanoi'
;
--14. (4 điểm) Lấy danh sách thông tin các phòng gồm : mã phòng, loại phòng, giá , sắp xếp theo giá phòng giảm dần.Chỉ lấy 5 phòng
-- và bỏ qua 5 phòng đầu tiên (tức là lấy kết quả của trang thứ 2, biết mỗi trang có 5 phòng).
SELECT room_id, room_type, room_price
FROM  Room
ORDER BY room_price DESC
LIMIT 5
OFFSET 5;

--15. (5 điểm) Hãy tạo một view để lấy thông tin các phòng và khách hàng đã đặt, với điều kiện ngày nhận phòng nhỏ hơn ngày 2025-03-04. Cần hiển thị các thông tin
-- sau: Mã phòng, Loại phòng, Mã khách hàng, họ tên khách hàng
CREATE VIEW v_room_customer_booking as
select r.room_id,r.room_type,C.customer_id,C.customer_full_name
from Room r join Booking B on r.room_id = B.room_id
            join Customer C on C.customer_id = B.customer_id
where B.check_in_date < '2025-03-04';

--16. (5 điểm) Hãy tạo một view để lấy thông tin khách hàng và phòng đã đặt, với điều kiện diện tích phòng lớn hơn 30 m². Cần hiển thị các thông tin sau: Mã khách
-- hàng, Họ tên khách hàng, Mã phòng, Diện tích phòng, Ngày nhận
CREATE VIEW v_customer_room as
select c.customer_id,c.customer_full_name,R.room_id,R.room_area,B.check_in_date
from Customer c join Booking B on c.customer_id = B.customer_id
                join Room R on R.room_id = B.room_id
where R.room_area > 30;
--17. (5 điểm) Hãy tạo một trigger check_insert_booking để kiểm tra dữ liệu mối khi chèn vào bảng Booking. Kiểm tra nếu ngày đặt
-- phòng mà sau ngày trả phòng thì thông báo lỗi với nội dung “Ngày đặt phòng không thể sau ngày trả phòng được !” và hủy thao tác chèn dữ liệu vào bảng.
CREATE FUNCTION CHECK_INSERT_BOOKING()
    returns trigger as $$
begin
    if new.check_in_date > new.check_out_date then
        raise exception 'Ngày đặt phòng không thể sau ngày trả phòng được';
    end if;
    return new;
end;
$$ language plpgsql;
--18. (5 điểm) Hãy tạo một trigger có tên là update_room_status_on_booking để tự động cập nhật trạng thái phòng thành
-- "Booked" khi một phòng được đặt (khi có bản ghi được INSERT vào bảng Booking).
CREATE FUNCTION update_room_status_on_booking()
    returns trigger as $$
begin
    update Room set room_status = 'Booked'
    where room_id=new.room_id;
    return new;
end;
$$ language plpgsql;


CREATE TRIGGER update_room_status_on_booking
    after insert on Booking
    for each row
execute function update_room_status_on_booking();
--19. (5 điểm) Viết store procedure có tên add_customer để thêm mới một khách hàng với đầy đủ các thông tin cần thiết.
CREATE OR REPLACE PROCEDURE add_customer(
    p_customer_id varchar,
    p_customer_full_name varchar,
    p_customer_email varchar,
    p_customer_phone varchar,
    p_customer_address varchar
)
    language plpgsql
as $$
begin
    insert into Customer(customer_id, customer_full_name, customer_email, customer_phone, customer_address)
    VALUES(p_customer_id,p_customer_full_name,p_customer_email,p_customer_phone,p_customer_address);
end;
$$;
call add_customer(p_customer_id := 'C006',p_customer_full_name := 'Nguyen Khac Hai',p_customer_email := 'haikhac231224@gmail.com',p_customer_phone := '0333341234',p_customer_address := 'Hanoi, Vietnam');
--20. (5 điểm) Hãy tạo một Stored Procedure  có tên là add_payment để thực hiện việc thêm một thanh toán mới cho một lần đặt phòng.
--Procedure này nhận các tham số đầu vào:
-- p_booking_id: Mã đặt phòng (booking_id).
-- p_payment_method: Phương thức thanh toán (payment_method).
-- p_payment_amount: Số tiền thanh toán (payment_amount).
-- p_payment_date: Ngày thanh toán (payment_date).
CREATE OR REPLACE PROCEDURE add_payment(
    p_booking_id int,
    p_payment_method varchar,
    p_payment_amount decimal,
    p_payment_date date
)
    language plpgsql
as $$
begin
    insert into Payment(booking_id, payment_method, payment_date, payment_amount)
    VALUES(p_booking_id,p_payment_method,p_payment_date,p_payment_amount);
end;
$$;

call add_payment(p_booking_id := '5',p_payment_method := 'Cash',p_payment_date := '2025-03-23',p_payment_amount := '1000');