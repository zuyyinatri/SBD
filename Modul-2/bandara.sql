drop table if exists bandara cascade;

create table Bandara (
	ID_Bandara int not null primary key,
	Nama varchar(255) not null,
	Kota varchar(255) not null,
	Negara varchar(255) not null,
	Kode_IATA char(3) not null
);

alter table bandara drop constraint bandara_pkey;
alter table bandara add primary key (id_bandara, kode_iata);

insert into bandara values
('1', 'Soekarno-Hatta', 'Jakarta', 'Indonesia', 'CGK'),
('2', 'Ngurah Rai', 'Denpasar', 'Indonesia', 'DPS'),
('3', 'Changi', 'Singapore', 'Singapore', 'SIN'),
('4', 'Haneda', 'Tokyo', 'Japan', 'HND');

select * from bandara;