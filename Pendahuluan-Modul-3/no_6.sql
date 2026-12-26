select sum((ps.tanggal_checkout - ps.tanggal_checkin) * k.harga_per_malam) as "Total",
	   round(avg((ps.tanggal_checkout - ps.tanggal_checkin) * k.harga_per_malam), 2) as "Rata-rata"
from kamar k 
join order_kamar ok 
	on k.nomor = ok.kamar_nomor
join pesanan ps 
	on ps.id = ok.order_id
join pembayaran pm 
	on pm.order_id = ps.id
where pm.status = 'Lunas';