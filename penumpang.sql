drop table if exists penumpang cascade;

create table Penumpang (
	NIK char(16) not null primary key,
	Nama varchar(255) not null,
	Tanggal_Lahir date not null,
	Alamat varchar(255) not null,
	No_Telepon varchar(13) not null,
	Jenis_Kelamin char(1) not null,
	Kewarganegaraan varchar(255) not null,
	Bagasi_ID int not null,
	foreign key (Bagasi_ID) references Bagasi(ID_Bagasi) on update cascade on delete cascade
);

alter table penumpang add email varchar(255);
alter table penumpang drop email;

insert into penumpang values
('3201123456789012', 'Budi Santoso', '1990-04-15', 'Jl. Merdeka No.1', '081234567890', 'L', 'Indonesia', '1'),
('3302134567890123', 'Siti Aminah', '1985-08-20', 'Jl. Kebangsaan No.2', '081298765432', 'P', 'Indonesia', '2'),
('3403145678901234', 'John Tanaka', '1992-12-05', 'Shibuya, Tokyo', '080123456789', 'L', 'Japan', '3'),
('3504156789012345', 'Li Wei', '1995-03-10', 'Orchard Rd, Singapore', '0658123456789', 'L', 'Singapore', '4');

update penumpang
set no_telepon = '081223344556'
where NIK = '3302134567890123' and nama = 'Siti Aminah';

select * from penumpang;