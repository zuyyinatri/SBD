drop table if exists pesawat cascade;

create table Pesawat (
	ID_Pesawat char(6) not null primary key,
	Model varchar(255) not null,
	Kapasitas int not null,
	Tahun_Produksi char(4) not null,
	Status_Pesawat varchar(50) not null,
	Maskapai_ID char(6) not null,
	foreign key (Maskapai_ID) references Maskapai(ID_Maskapai)
	on delete cascade
	on update cascade
);

insert into pesawat values
('PKABC1', 'Boeing 737', '180', '2018', 'Aktif', 'GA123'),
('PKDEF2', 'Airbus A320', '150', '2020', 'Aktif', 'SQ456 '),
('PKGHI3', 'Boeing', '250', '2019', 'Dalam Perawatan', 'JL789'),
('PKJKL4', 'Airbus A330', '280', '2021', 'Aktif', 'QZ987');

update pesawat
set status_pesawat = 'Aktif'
where id_pesawat = 'PKGHI3';

select * from pesawat;