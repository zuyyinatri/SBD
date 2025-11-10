drop table if exists transactions cascade;

create table transactions (
	t_id char(5) not null primary key,
	t_date date not null,
	t_method varchar(20) not null,
	customer_id char(5) not null,
	staff_id char(5) not null,
	foreign key(customer_id) references customer(c_id) on update cascade on delete cascade,
	foreign key(staff_id) references staff(s_id) on update cascade on delete cascade
);

insert into transactions values 
('T0001', '2024-01-01', 'Cash', 'C0001', 'S0001'),
('T0002', '2024-01-02', 'Cash', 'C0002', 'S0001'),
('T0003', '2024-01-02', 'QRIS', 'C0003', 'S0001'),
('T0004', '2024-01-09', 'Debit', 'C0004', 'S0002'),
('T0005', '2024-01-13', 'Credit', 'C0005', 'S0002');

insert into transactions values
('T0006', '2024-11-01', 'Cash', 'C0005', 'S0001');

select * from transactions;