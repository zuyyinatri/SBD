drop table if exists game cascade;
create table game (
	g_id char(5) not null primary key,
	g_title varchar(100) not null,
	g_release_da date not null,
	g_rating int,
	g_price int,
	g_stock int
);

alter table game add developer_id char(5);
alter table  game add foreign key(developer_id) references developer(d_id);

insert into game values
('G0001', 'Call of Duty: Black Ops 6', '2024-10-25', '18', '1040000', '2', 'D0001'),
('G0002', 'FI 24', '2024-05-31', '3', '759000', '11', 'D0002'),
('G0003', 'Hogwarts Legacy', '2023-02-11', '13', '799000', '9', 'D0003'),
('G0004', 'FC 25', '2024-09-27', '3', '799000', '32', 'D0002'),
('G0005', 'HELLDIVERS II', '2024-02-08', '18', '579000', '20', 'D0004'),
('G0006', 'Concord', '2024-08-23', '13', '579000', '10', 'D0005');

update game
set g_price = 0.7 * g_price 
where g_rating = '3' ;

update game
set g_stock = 0
where g_id = 'G0003';

delete from game
where g_id = 'G0006';


select * from game;
