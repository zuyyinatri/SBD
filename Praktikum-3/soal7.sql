select k.no_kamar, k.kelas, d.nama_dokter
from kamar k
join kunjungan ku
	using(id_kamar)
join dokter d
	using(id_dokter)
group by k.no_kamar, k.kelas, d.nama_dokter, k.biaya_harian
having k.biaya_harian > (
	select avg(biaya_harian)
	from kamar
)
order by k.biaya_harian desc