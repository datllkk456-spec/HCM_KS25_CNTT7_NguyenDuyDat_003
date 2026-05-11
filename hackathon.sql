-- Tạo Database 
create database Company;
use Company;

-- 1. Tạo bảng  
create table Department(
	department_id varchar(10) primary key,
    department_name varchar(100) not null unique,
    location varchar(255) not null
);

create table Employee(
	employee_id varchar(10) primary key,
    full_name varchar(100) not null,
    email varchar(100) not null unique,
    phone_number varchar(15) not null unique,
    hire_date date not null,
    department_id varchar(10)not null,
    foreign key (department_id) references Department(department_id)
);

create table Project(
	project_id int primary key auto_increment,
    project_name varchar(150) not null,
    budget decimal(15,2) not null,
    status varchar(50) 
);

create table Assignment(
	assignment_id int primary key auto_increment,
    employee_id varchar(10) not null,
    project_id int not null,
    role varchar(50),
    bonus_amount decimal(10,2) not null,
    foreign key (employee_id) references Employee(employee_id),
    foreign key (project_id) references Project(project_id)
);

-- 2. Thêm dữ liệu 5 bản ghi cho mỗi bảng 
insert into Department (department_id, department_name, location)
values 
('D001', 'Information Technology', 'Floor 4, Building A'),
('D002', 'Human Resources', 'Floor 2, Building B'),
('D003', 'Finance & Accounting', 'Floor 3, Builing A'),
('D004', 'Marketing & Sales', 'Floor 5, Building C'),
('D005', 'Research & Development', 'Floor 6, Building D');

insert into Employee (employee_id, full_name, email, phone_number, hire_date, department_id)
values
('E001', 'Nguyen Minh Anh', 'anh.nm@company.com', '0912345678', '2022-01-15', 'D001'),
('E002', 'Tran Thi Thanh', 'thanh.tt@company.com', '0923456789', '2021-05-20', 'D002'),
('E003', 'Pham Hoang Nam', 'nam.ph@company.com', '0934567890', '2023-03-10', 'D001'),
('E004', 'Le Thu Thao', 'thao.lt@company.com', '0945678901', '2020-11-25', 'D003'),
('E005', 'Vu Duc Cuong', 'cuong.vd@company.com', '0956789012', '2024-02-01', 'D005');

insert into Project(project_name, budget, status)
values 
('ERP System Upgrade', 500000, 'Active'),
('Mobile App Launch', 250000, 'Pending'),
('Annual Financial Audit', 100000, 'Completed'),
('Market Expansion Asia', 800000, 'Active'),
('AI Research Pilot', 150000, 'Pending');

insert into Assignment(employee_id, project_id, role, bonus_amount)
values 
('E001', 1, 'Manager', 2000),
('E003', 1, 'Developer', 1700),
('E002', 4, 'Developer', 1500),
('E004', 3, 'Tester', 1300),
('E001', 5, 'Tester', 1000);

-- 3. Cập nhật địa chỉ ở vị trí D003 thành Landmark Tower, HCM City
Update Department
set location = 'Landmark Tower, HCM City'
where department_id = 'D003';

-- 4. Cập nhật budget tăng thêm 20% và chuyển status thành Active ở vị trí project_id = 1 
Update Project
set budget = budget * 0.2 and status = 'Active'
where project_id = 1;

-- 5. Xóa tất cả bản ghi trong bảng assignment có điều kiện bonus_amount < 1200 và có trạng thái Completed 
Delete from Assignment 
where bonus_amount < 1200 and status = 'Completed';

-- 6. Liệt kê project_id và project_name có budget > 300,000 và status đang ở Active 
select project_id, project_name
from Project
where budget > 300000 and status = 'Active';

-- 7. Lấy thông tin ... , mà họ tên có từ khóa 'Anh' 
select full_name, email, phone_number
from Employee
where full_name like '%Anh%';

-- 8. hiển thị thông tin có hire_date giảm dần 
select employee_id, full_name, hire_date 
from Employee
order by hire_date desc;

-- 9. Lấy thông tin 3 nhân viên tiên có ngày vào làm sớm nhất 
select * from Employee 
order by hire_date asc
limit 3;

-- 10. hiển thị thông tin..., bỏ qua 2 bản ghi đầu và lấy 2 bản ghi tiếp theo 
select employee_id, full_name
from Employee
limit 2 offset 2;

-- 11. Hiển thị danh sách ... tên phòng ban phải tương ứng đúng với nhân viên 
select Employee.employee_id , Employee.full_name, Department.department_name 
from Department
join employee
on Department.Department_id = Employee.department_id;

-- 12. Tính tổng ngân sách của các dự án theo từng trạng thái  
select status, sum(budget)
from Project
group by status;






 
















