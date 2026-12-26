drop table if exists penerbangan cascade;

create table Penerbangan (
	ID_Penerbangan char(6) not null primary key,
	Waktu_Keberangkatan timestamp not null,
	Waktu_Sampai timestamp not null,
	Status_Penerbangan varchar(50) not null,
	Pesawat_ID char(6) not null,
	foreign key (Pesawat_ID) references Pesawat(ID_Pesawat) on delete cascade on update cascade
);

insert into penerbangan values
('FL0001', '2024-12-15 10:00:00', '2024-12-15 12:30:00', 'Jadwal', 'PKABC1 '),
('FL0002', '2024-12-16 08:00:00', '2024-12-16 10:45:00', 'Jadwal', 'PKDEF2 '),
('FL0003', '2024-12-17 14:00:00', '2024-12-17 16:30:00', 'Ditunda', 'PKGHI3'),
('FL0004', '2024-12-18 18:00:00', '2024-12-18 20:30:00', 'Jadwal', 'PKJKL4 ');

update penerbangan 
set waktu_keberangkatan =  '2024-12-15 11:00:00', waktu_sampai = '2024-12-15 13:30:00'
where id_penerbangan = 'FL0001';

delete from penerbangan
where status_penerbangan = 'ditunda';

select * from penerbangan;
