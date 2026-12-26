drop table if exists bandara_penerbangan cascade;

create table Bandara_Penerbangan(
	Bandara_ID int not null,
	Penerbangan_ID char(6) not null, 
	primary key (Bandara_ID, Penerbangan_ID),
	foreign key (Bandara_ID) references Bandara(ID_Bandara)
	on delete cascade
	on update cascade,
	foreign key (Penerbangan_ID) references Penerbangan(ID_Penerbangan)
	on delete cascade
	on update cascade
);

insert into bandara_penerbangan values
(1, 'FL0001'),
(2, 'FL0002'),
(3, 'FL0003'),
(4, 'FL0004');

select * from bandara_penerbangan;