drop table if exists staff cascade;

create table staff (
	s_id char(5) not null primary key,
	s_name varchar(100) not null,
	s_email varchar(100) not null,
	s_gender char(1) not null,
	s_position varchar(50) not null,
	s_address varchar(100) not null
);

alter table staff add s_pnumber varchar(15) not null;

insert into staff (s_id, s_name, s_email, s_gender, s_position, s_pnumber, s_address) values
('S0001', 'Adam', 'adam@example.com', 'M', 'Cashier', '(555) 010-5678', '456 Oak Ave, NE'),
('S0002', 'Bella', 'bella@example.com', 'F', 'Cashier', '(555) 011-2345', '789 Pine Rd, OH'),
('S0003', 'Charlie', 'charlie@example.com', 'M', 'Database Engineer', '(555) 012-7890', '987 Elm St, CO'),
('S0004', 'Daisy', 'daisy@example.com', 'F', 'Customer Service Rep', '(555) 013-4567', '135 Spruce Pl, WA'),
('S0005', 'Emma', 'emma@example.com', 'F', 'Content Writer', '(555) 014-5678', '369 Ash Dr, TN');

insert into staff (s_id, s_name, s_email, s_gender, s_position, s_pnumber, s_address) values
('S0006', 'Fiona', 'fiona@example.com', 'F', 'Cashier', '(555) 016-3456', '420 Thick Fein, LS');

update staff
set s_position = 'Database Engineer'
where s_id = 'S0006';

select * from staff;