select pl.nama_pelanggan as "Nama", 
	   ps.jumlah_kamar as "Jumlah Kamar",
	   k.nama_kamar as "Nama Kamar"
from pelanggan pl 
join pesanan ps 
	on pl.NIK = ps.pelanggan_NIK
join order_kamar ok 
	on ok.order_id = ps.id
join kamar k 
	on k.nomor = ok.kamar_nomor
where pl.nama_pelanggan = 'Daniel Martinez'