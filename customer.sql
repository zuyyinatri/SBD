drop table if exists customer cascade;
create table customer (
	c_id char(5) not null primary key,
	c_name varchar(100) not null,
	c_email varchar(100) not null,
	c_gender char(1) not null,
	c_pnumber varchar(15),
	c_address varchar(100)
);

alter table customer add c_joindate date not null;

insert into customer values
('C0001', 'Alice', 'alice@example.com', 'F', '(555) 010-1234', '123 Maple St, IL', '2023-12-01'),
('C0002', 'Ben', 'ben@example.com', 'M', '(555) 011-6789', '321 Birch Blvd, WI', '2023-12-02'),
('C0003', 'Chloe', 'chloe@example.com', 'F', '(555) 012-3456', '654 Cedar Ct, TX', '2023-12-03'),
('C0004', 'Daniel', 'daniel@example.com', 'M', '(555) 013-8901', '246 Willow Way, OR', '2023-12-04'),
('C0005', 'Ethan', 'ethan@example.com', 'M', '(555) 014-9012', '147 Maplewood Ln, GA', '2023-12-05');

select * from customer;