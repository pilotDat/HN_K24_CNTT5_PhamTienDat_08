drop database if exists hackathon;
create database hackathon;
use hackathon;

create table department (
    department_id varchar(10) primary key,
    department_name varchar(100) unique,
    location varchar(255)
) engine=innodb;

create table employee (
    employee_id varchar(10) primary key,
    full_name varchar(100),
    email varchar(100) unique,
    phone_number varchar(15) unique,
    hire_date date,
    department_id varchar(10),
    foreign key (department_id)
        references department(department_id)
) engine=innodb;

create table project (
    project_id int auto_increment primary key,
    project_name varchar(150),
    budget decimal(15,2),
    status varchar(50)
        check (status in ('active', 'completed', 'pending'))
) engine=innodb;

create table assignment (
    assignment_id int auto_increment primary key,
    employee_id varchar(10),
    project_id int,
    role varchar(50),
    bonus_amount decimal(10,2),
    foreign key (employee_id)
        references employee(employee_id),
    foreign key (project_id)
        references project(project_id)
) engine=innodb;


insert into department (department_id, department_name, location) values
('d001', 'information technology', 'floor 4, building a'),
('d002', 'human resources', 'floor 2, building b'),
('d003', 'finance & accounting', 'floor 3, building a'),
('d004', 'marketing & sales', 'floor 5, building c'),
('d005', 'research & development', 'floor 6, building d');

insert into employee (employee_id, full_name, email, phone_number, hire_date, department_id) values
('e001', 'nguyen minh anh', 'anh.nm@company.com', '0912345678', '2022-01-15', 'd001'),
('e002', 'tran thi thanh', 'thanh.tt@company.com', '0923456789', '2021-05-20', 'd002'),
('e003', 'pham hoang nam', 'nam.ph@company.com', '0934567890', '2023-03-10', 'd001'),
('e004', 'le thu thao', 'thao.lt@company.com', '0945678901', '2020-11-25', 'd003'),
('e005', 'vu duc cuong', 'cuong.vd@company.com', '0956789012', '2024-02-01', 'd005');

insert into project (project_id, project_name, budget, status) values
(1, 'ERP System Upgrade', 500000.00, 'active'),
(2, 'Mobile App Launch', 250000.00, 'pending'),
(3, 'Annual Financial Audit', 100000.00, 'completed'),
(4, 'Market Expansion Asia', 800000.00, 'active'),
(5, 'AI Research Pilot', 150000.00, 'pending');


insert into assignment (assignment_id, employee_id, project_id, role, bonus_amount) values
(1, 'e001', 1, 'manager', 2000.00),
(2, 'e003', 1, 'developer', 1700.00),
(3, 'e002', 4, 'developer', 1500.00),
(4, 'e004', 3, 'tester', 1200.00),
(5, 'e005', 5, 'tester', 1000.00);
-- 3
update department
set location = 'landmark tower, hcm city'
where department_id = 'd003';
-- 4
update project
set budget = budget * 1.2,
    status = 'active'
where project_id = 1;
-- 5
delete a
from assignment a
join project p on a.project_id = p.project_id
where a.bonus_amount < 1200
  and p.status = 'completed';


 -- 6
select project_id, project_name
from project
where budget > 300000 and status = 'active';
-- 7
select full_name, email, phone_number
from employee
where full_name like '%anh%';
-- 8
select employee_id, full_name, hire_date
from employee
order by hire_date desc;
-- 9
select employee_id, full_name, hire_date
from employee
order by hire_date asc
limit 3;
-- 10
select employee_id, full_name 
from employee
limit 2 offset 2;

-- 11
select e.employee_id,
       e.full_name,
       d.department_name
from employee e
join department d
  on e.department_id = d.department_id;

-- 12 
select d.department_id,
       d.department_name,
       e.employee_id
from department d
left join employee e
  on d.department_id = e.department_id
order by d.department_id;

-- 13
select status,
       sum(budget) as total_budget
from project
group by status;










