select pl.nik as "NIK",
	   pl.nama_pelanggan as "Nama",
	   pl.no_telp as "No Telepon",
	   k.nomor as "No Kamar",
	   k.nama_kamar as "Nama Kamar",
	   k.tipe_kamar as "Tipe Kamar"
from pelanggan pl
join pesanan ps 
	on ps.pelanggan_nik = pl.nik
join pembayaran pm 
	on pm.order_id = ps.id
join order_kamar ok 
	on ok.order_id = ps.id
join kamar k 
	on ok.kamar_nomor = k.nomor
where pm.status = 'Belum Lunas'