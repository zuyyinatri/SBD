select ku.id_kunjungan, p.nama_pasien, k.no_kamar
from pasien p
join kunjungan ku
	using(id_pasien)
join kamar k
	using(id_kamar)
where (ku.tgl_keluar - ku.tgl_masuk) > interval '7 days'
