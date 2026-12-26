select kategori_id, kategori_nama
from kategori
where kategori_id not in (
	select kategori_id
	from fasilitas
	where fasilitas_lokasi = 'Gedung Informatika'
)