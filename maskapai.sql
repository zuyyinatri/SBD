drop table if exists maskapai cascade;

create table Maskapai (
	ID_Maskapai char(6) not null primary key,
	Nama varchar(255) not null,
	Negara_Asal varchar(255) not null
);

insert into maskapai values
('GA123', 'Garuda Indonesia', 'Indonesia'),
('SQ456', 'Singapore Airlines', 'Singapore'),
('JL789', 'Japan Airlines', 'Japan'),
('QZ987', 'AirAsia', 'malaysia');

select * from maskapai;