drop table if exists tiket cascade;

create table tiket (
	ID_Tiket char(6) not null primary key,
	Nomor_Kursi char(3) not null,
	Harga int not null,
	Waktu_Pembelian timestamp not null,
	Kelas_Penerbang varchar(50) not null,
	Penumpang_NIK char(16) not null,
	Penerbangan_ID char(6) not null,
	foreign key (Penumpang_NIK) references Penumpang(NIK)
	on update cascade
	on delete cascade,
	foreign key (Penerbangan_ID) references Penerbangan(ID_Penerbangan)
	on update cascade
	on delete cascade
);
insert into tiket values
('TIK001', '12A', '1200000', '2024-11-01 08:00:00', 'Ekonomi', '3201123456789012', 'FL0001'),
('TIK002', '14B', '1500000', '2024-11-02 09:30:00', 'Bisnis', '3302134567890123', 'FL0002'),
('TIK003', '16C', '2000000', '2024-11-03 10:15:00', 'Ekonomi', '3403145678901234', 'FL0003'),
('TIK004', '18D', '1000000', '2024-11-04 11:45:00', 'Ekonomi', '3504156789012345', 'FL0004');

delete from tiket
where penerbangan_id = 'FL0004' and penumpang_nik = '3504156789012345';

select * from tiket;