drop table if exists developer cascade;

create table developer (
	d_id char(5) not null primary key,
	d_name varchar(100) not null,
	d_country varchar(100) not null
);

insert into developer values
('D0001', 'Activision', 'USA'),
('D0002', 'EA Sports', 'Canada'),
('D0003', 'Avalanche', 'UK'),
('D0004', 'Arrowhead', 'Sweden'),
('D0005', 'Firewalk Studio', 'USA');

select * from developer;
