use ER_promax;
create table departments (
	dept_id int primary key,
    dept_name varchar(100)
);
create table invoices (
	invoices_id int primary key,
    patien_id int,
    dept_id int,
    amout decimal(10,2)
);

INSERT INTO departments (dept_id, dept_name) VALUES
(1, 'Cardiology'),     -- Tim mạch
(2, 'Neurology'),      -- Thần kinh
(3, 'Oncology'),       -- Ung thư
(4, 'Pediatrics'),     -- Nhi
(5, 'Emergency');      -- Cấp cứu
INSERT INTO invoices (invoices_id, patien_id, dept_id, amout) VALUES
(101, 1, 1, 500.00),
(102, 2, 1, 1200.50),
(103, 3, 2, 750.00),
(104, 4, 3, 2000.00),
(105, 5, 3, 1800.75),
(106, 6, 4, 300.00),
(107, 7, 1, 950.00),
(108, 8, 2, 400.00),
(109, 9, 4, 650.00);

create view department_revenue_view as
select d.dept_name, count(i.patien_id) quantity_patien, sum(i.amout) tatal_revenue
from invoices i
left join departments d on i.dept_id = d.dept_id  
group by d.dept_name;
select * from department_revenue_view;
drop view department_revenue_view;



