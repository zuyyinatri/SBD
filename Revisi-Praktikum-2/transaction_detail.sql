drop table if exists transaction_detail cascade;

create table transaction_detail (
	transaction_id char(5) not null,
	game_id char(5) not null,
	quantity int not null,
	total_price int not null,
	primary key(transaction_id, game_id),
	foreign key(transaction_id) references transactions(t_id) on update cascade on delete cascade,
	foreign key(game_id) references game(g_id) on delete cascade on update cascade
);

insert into transaction_detail values
('T0001', 'G0001', '1', '1040000'),
('T0002', 'G0002', '1', '759000'),
('T0003', 'G0003', '1', '799000'),
('T0004', 'G0004', '2', '1598000'),
('T0005', 'G0005', '2', '1158000');

insert into transaction_detail values
('T0006', 'G0003', '9', '7191000');

select * from transaction_detail;