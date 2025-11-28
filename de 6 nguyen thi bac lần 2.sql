create database CarRentalDB;
use CarRentalDB;
create table Customers(
customer_id INT primary key auto_increment,
customer_name VARCHAR(100) not null,
email VARCHAR(100) unique,
phone VARCHAR(15),
address VARCHAR(255)
);

create table Cars(
car_id int primary key auto_increment,
model varchar(100),
brand varchar(50),
daily_rate decimal (10,2),
car_status varchar (20)
);

create table Rentals(
rental_id INT primary key auto_increment primary key,
customer_id INT, 
car_id int,
foreign key(customer_id) references Customers(customer_id),
foreign key( car_id) references Cars(car_id),
rental_date DATE,
return_date DATE
);

insert into Customers(customer_name,email,phone,address)
values ('Nguyen Van An', 'an.nguyen@email.com', '0901111111', 'Ha Noi'),
('Tran Thi Binh', 'binh.tran@email.com', '0902222222', 'TP HCM'),
('Le Van Cuong', 'cuong.le@email.com', '0903333333', 'Da Nang'),
('Pham Thi Dung', 'dung.pham@email.com', '0904444444', 'Ha Noi'),
('Hoang Van Em', 'em.hoang@email.com', '0905555555', 'Can Tho'),
('Do Thi Hoa', 'hoa.do@email.com', '0906666666', 'Hai Phong'),
('Vu Van Giang', 'giang.vu@email.com', '0907777777', 'Quang Ninh'),
('Bui Thi Hang', 'hang.bui@email.com', '0908888888', 'Ha Noi'),
('Ngo Van Hung', 'hung.ngo@email.com', '0909999999', 'Nghe An'),
('Trinh Thi Khoi', 'khoi.trinh@email.com', '0910000000', 'TP HCM');

insert into Cars ( model,brand,daily_rate,car_status)
values ('Toyota Vios', 'Toyota', 800000, 'Rented'),
('Honda City', 'Honda', 850000, 'Rented'),
('Mazda 3', 'Mazda', 900000, 'Rented'),
('Hyundai Accent', 'Hyundai', 750000, 'Rented'),
('Kia Cerato', 'Kia', 800000, 'Rented'),
('VinFast Lux A', 'VinFast', 1200000, 'Rented'),
('Toyota Camry', 'Toyota', 1500000, 'Rented'),
('Mercedes C300', 'Mercedes', 2500000, 'Rented'),
('Ford Ranger', 'Ford', 1000000, 'Rented'),
('Kia Morning', 'Kia', 500000, 'Maintenance');

insert into Rentals (customer_id,car_id,rental_date,return_date)
values (1, 1, '2024-01-10', '2024-01-12'),
(2, 2, '2024-01-11', '2024-01-13'),
(3, 3, '2024-01-12', '2024-01-15'),
(4, 4, '2024-01-13', '2024-01-16'),
(5, 5, '2024-01-14', '2024-01-18'),
(6, 6, '2024-01-15', '2024-01-20'),
(7, 7, '2024-01-16', '2024-01-22'),
(8, 8, '2024-01-17', '2024-01-25'),
(9, 9, '2024-01-18', '2024-01-28'),
(10, 10, '2023-12-01', '2023-12-05');

SET SQL_SAFE_UPDATES = 0;

-- PHẦN 2: THAO TÁC DỮ LIỆU (DML) 
 -- Cập nhật dữ liệu (10 điểm)

-- 1) Cập nhật giá thuê theo ngày (daily_rate) của xe "Toyota Camry" thành 1600000

update Cars
set daily_rate = 1600000.00
where model = 'Toyota Camry' and brand = 'Toyota';

-- 2) Cập nhật ngày trả xe (return_date) của hợp đồng có rental_id = 1 thành '2024-01-15'

update Rentals
set return_date = '2024-01-15'
where rental_id = 1;

-- 1) Xóa các hợp đồng thuê trong bảng Rentals có rental_date trước '2024-01-01'

delete from Rentals
where rental_date < '2024-01-01';

-- 2) Xóa xe có model là "Kia Morning" khỏi bảng Cars

delete from  Cars
where model = 'Kia Morning';

-- PHẦN 3: TRUY VẤN DỮ LIỆU

-- Lấy ra danh sách các xe thuộc hãng (brand) là "Toyota".

select * 
from Cars
where brand = 'Toyota';

-- Lấy ra danh sách các khách hàng có địa chỉ (address) chứa chữ "Noi".

select *
 from Customers
where address LIKE '%Noi' ;

-- Lấy ra danh sách các xe có giá thuê (daily_rate) lớn hơn 1,000,000.

select *
 from Cars
where daily_rate > 1000000.00;

-- Lấy ra danh sách các xe sắp xếp theo giá thuê giảm dần.

select * 
from Cars
order by daily_rate desc;

-- Lấy ra 5 hợp đồng thuê xe mới nhất (theo rental_date)

select *
 from Rentals
order by rental_date desc
limit 5;

-- Lấy ra danh sách gồm: Tên khách hàng (customer_name), Tên mẫu xe (model), Giá thuê (daily_rate) và Ngày bắt đầu thuê (rental_date).

select c.customer_name, ca.model, ca.daily_rate, r.rental_date
from Rentals r
join Customers c on r.customer_id = c.customer_id
join Cars ca on r.car_id = ca.car_id
order by r.rental_date;

-- Lấy ra tên mẫu xe và hãng xe mà khách hàng "Nguyen Van An" đã thuê.

select ca.model, ca.brand
from Rentals r
join Customers c on r.customer_id = c.customer_id
join Cars ca on r.car_id = ca.car_id
where c.customer_name = 'Nguyen Van An';

-- Hiển thị tên khách hàng và tên xe của những hợp đồng có ngày trả xe sau ngày '2024-01-20'.

select c.customer_name, ca.model, r.return_date
from Rentals r
join Customers c on r.customer_id = c.customer_id
join Cars ca on r.car_id = ca.car_id
where r.return_date > '2024-01-20';

-- Hiển thị danh sách các xe thuộc hãng "Kia" và tên khách hàng đang thuê chúng
-- Lấy các hợp đồng hiện có trong Rentals liên quan tới hãng Kia

select ca.car_id, ca.model, ca.brand, c.customer_name, r.rental_date, r.return_date
from Cars ca
join Rentals r on ca.car_id = r.car_id
join Customers c on r.customer_id = c.customer_id
where ca.brand = 'Kia';


-- Câu 7: Truy vấn gom nhóm (15 điểm)
-- Thống kê số lượng xe của mỗi hãng (brand).

select brand,
 COUNT(*) as so_luong_xe
from Cars
group by brand
order by so_luong_xe desc;

-- Tính giá thuê trung bình (daily_rate) của tất cả các xe trong hệ thống.

select avg (daily_rate) as avg_daily_rate
from Cars;

-- Tìm những hãng xe (brand) có từ 2 xe trở lên trong danh sách.

select brand, COUNT(*) AS so_luong
from Cars
group by brand
having COUNT(*) >= 2;


-- Câu 8: Truy vấn lồng (10 điểm)
-- Tìm thông tin xe (model, daily_rate) có giá thuê cao nhất.

select model, daily_rate
from Cars
where daily_rate = (SELECT MAX(daily_rate)
 FROM Cars);





  
  
  
  
  
  
  
  

