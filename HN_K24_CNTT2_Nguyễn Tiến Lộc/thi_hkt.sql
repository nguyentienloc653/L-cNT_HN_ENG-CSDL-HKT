create database session9_hkt;
use session9_hkt;

create table patient (
patient_id varchar(5) not null unique,
patient_full_name varchar(100) not null,
patient_dob date ,
patient_gender varchar(10) not null,
patient_phone varchar(15) unique
);

create table doctor (
doctor_id varchar(5) not null unique,
doctor_full_name varchar(100) not null,
doctor_specialty varchar(100) not null,
doctor_phone varchar(15) not null unique
);

create table department(
department_id varchar(5) not null unique,
department_name varchar(100)  not null unique,
department_location varchar(100) not null
);

create table appointment (
appointment_id int primary key auto_increment,
patient_id varchar(5) ,
doctor_id varchar(5),
department_id varchar(5),
appointment_date date,
appointment_satus varchar(20) not null,

foreign key (patient_id) references patient (patient_id),
foreign key (doctor_id) references doctor (doctor_id),
foreign key (department_id) references department (department_id)
);

insert into patient (patient_id, patient_full_name, patient_dob, patient_gender, patient_phone) values
('P001', 'Nguyễn Văn An', '1995-03-15', 'Nam', '0912345678'),
('P002', 'Trần Thị Bích', '1998-07-22' ,'Nữ', '0923456789'),
('P003', 'Lê Hoàng Minh', '1987-11-05' ,'Nam', '0934567890'),
('P004', 'Phạm Thu Hà', '2000-01-18' ,'Nữ', '0945678901'),
('P005', 'Võ Quốc Huy', '1992-09-30' ,'Nam', '0956789012');

insert into doctor (doctor_id, doctor_full_name, doctor_specialty, doctor_phone) values 
('D001', 'BS.Nguyễn Thanh Tùng', 'Nội Khoa', '0901112222'),
('D002', 'BS.Trần Minh Đức', 'Ngoại Khoa', '0902223333'),
('D003', 'BS.Lê Thị Lan', 'Nhi Khoa', '0903334444'),
('D004', 'BS.Phạm Quốc Bảo', 'Tim Mạch', '0904445555'),
('D005', 'BS.Võ Hoàng Yến', 'Da liễu', '0905556666');

insert into department (department_id, department_name, department_location) values 
('DP01', 'Khoa Nội', 'Tầng 1'),
('DP02', 'khoa Ngoại','Tầng 2'),
('DP03', 'Khoa Nhi', 'Tầng 3'),
('DP04', 'khoa Tim mạch', 'Tầng 4'),
('DP05', 'Khoa Da liễu', 'Tầng 5' );

insert into appointment (patient_id, doctor_id, department_id, appointment_date, appointment_satus) values 
('P001', 'D001', 'DP01', '2025-10-01', 'Completed'),
('P002', 'D003', 'DP03', '2025-10-02', 'Completed'),
('P003', 'D004', 'DP04', '2025-10-03', 'Pending'),
('P004', 'D002', 'DP02', '2025-10-04', 'Cancelled'),
('P005', 'D005', 'DP05', '2025-10-05', 'Completed');

select * from patient;
select * from department;
select * from doctor;
select * from appointment;

--  Cập nhật thông tin bệnh nhân. Hãy viết câu lệnh cập nhật số điện thoại của khách hàng có patient_id = 'P003' thành "096536868"
update patient
set patient_phone = '096536868'
where patient_id = 'P003';

--  Do khách hàng đã thay đổi giờ hẹn, nên lịch hẹn có appointment_id = 3 bị huỷ, Hãy viết câu lệnh cập nhật appointment_status thành "Cancelled".
update appointment
set appointment_satus = 'Cancelled'
where appointment_id = 3;

-- Xóa dữ liệu có điều kiện. Viết câu lệnh xóa tất cả các bản ghi trong bảng Appointment có appointment_status là "Cancelled" và appointment_date trước ngày “2025-10-04”.
delete from appointment
where appointment_satus = 'Cancelled' and  appointment_date > '2025-10-04';

--  Liệt kê danh sách lịch hẹn: appointment_id, appointment_date, appointment_status có trạng thái là 'Completed' và ngày hẹn sau ngày “2025-10-01”.

select appointment_id, appointment_date, appointment_satus from appointment
where appointment_satus = 'Completed' and appointment_date > '2025-10-01';

--  Lấy thông tin patient_full_name, patient_phone, patient_gender, của những bệnh nhân có số điện thoại bắt đầu bằng “09”.
select patient_full_name, patient_gender, patient_phone from patient
where patient_phone  like '09%';


--  Hiển thị danh sách tất cả các lịch hẹn gồm: appointment_id, patient_id, appointment_date. Kết quả sắp xếp theo (appointment_date) giảm dần.
select appointment_id, patient_id, appointment_date from appointment
order by appointment_date desc;

-- Lấy 3 bản ghi đầu tiên trong bảng Appointment có appointment_status là 'Completed'.
select * from appointment 
where appointment_satus = 'Completed'
order by appointment_id 
limit 3;

--   Hiển thị thông tin gồm mã bệnh nhân (patient_id) và họ tên bệnh nhân (patient_full_name) từ bảng Patient, bỏ qua 2 bản ghi đầu tiên và lấy 3 bản ghi tiếp theo (sử dụng LIMIT và OFFSET)
select patient_id, patient_full_name from patient
limit 3 offset 2;

-- Hiển thị danh sách lịch hẹn gồm: appointment_id, patient_full_name (từ bảng Patient), doctor_id và appointment_date. Chỉ lấy những lịch hẹn có appointment_status = 'Completed'
select 
appointment_id,
patient_full_name,
doctor_id, 
appointment_date
from appointment a 
join patient p on a.patient_id = p.patient_id
where appointment_satus = 'Completed';

-- Liệt kê tất cả các bác sĩ trong hệ thống gồm: doctor_id, doctor_full_name và appointment_id tương ứng (nếu có). Kết quả phải bao gồm cả những bác sĩ chưa từng có lịch hẹn.

select 
d.doctor_id,
d.doctor_full_name,
a.appointment_id
from doctor d 
left join appointment a on d.doctor_id = a.doctor_id
order by doctor_id, appointment_id;

--  Lấy thông tin các lịch hẹn gồm: (appointment_id, appointment_date, doctor_id) có appointment_date muộn hơn ngày hẹn trung bình của tất cả các lịch hẹn trong bảng Appointment.

select * from appointment
where appointment_date > (select avg(appointment_date) from appointment);


