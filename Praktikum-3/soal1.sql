select p.nama_pasien, d.nama_dokter, ku.diagnosis, k.no_kamar
from pasien p
join kunjungan ku
	using(id_pasien)
join dokter d
	using(id_dokter)
join kamar k
	using(id_kamar)
where d.spesialisasi = 'Kardiologi' and ku.tgl_keluar != ku.tgl_masuk