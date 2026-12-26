select distinct f.nama
from fasilitas f
join kamar_fasilitas kf 
	on f.id = kf.fasilitas_id
join kamar k
	on k.nomor = kf.kamar_nomor
where k.tipe_kamar = 'Deluxe';