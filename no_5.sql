select k.nomor as "Nomor", 
	   k.nama_kamar as "Nama", 
	   k.tipe_kamar as "Tipe"
from kamar k
join kamar_fasilitas kf on k.nomor = kf.kamar_nomor
join fasilitas f on kf.fasilitas_id = f.id
where f.nama = 'Wi-Fi';