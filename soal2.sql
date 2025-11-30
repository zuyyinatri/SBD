select d.id_dokter, d.nama_dokter
from dokter d
left join kunjungan ku
	using(id_dokter)
where ku.id_dokter is null