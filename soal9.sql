select distinct t.id_tindakan, t.nama_tindakan
from tindakan t
join detail_tindakan
	using(id_tindakan)
join kunjungan 
	using(id_kunjungan)
join dokter d
	using(id_dokter)
where t.nama_tindakan not in (
	select t.nama_tindakan
	from dokter d
	join kunjungan k
		using(id_dokter)
	join detail_tindakan
		using(id_kunjungan)
	join tindakan t
		using(id_tindakan)
	where spesialisasi = 'Bedah Umum'
)
	