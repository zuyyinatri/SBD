drop table if exists bagasi cascade;

create table Bagasi (
	ID_Bagasi int not null primary key,
	Berat int not null,
	Ukuran varchar(255) not null,
	Warna varchar(255) not null,
	Jenis varchar(255) not null
);

alter table bagasi
alter column jenis type varchar(50);

insert into bagasi values
('1', '20', 'M', 'Hitam', 'Koper'),
('2', '15', 'S', 'Merah', 'Ransel'),
('3', '25', 'L', 'Biru', 'Koper'),
('4', '10', 'S', 'Hijau', 'Ransel');

delete from bagasi
where id_bagasi = '2';

select * from bagasi;