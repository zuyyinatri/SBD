select p.nama_pasien, sum(t.biaya * dt.jumlah) as total_biaya
from pasien p
join kunjungan k
	on p.id_pasien = k.id_pasien
join detail_tindakan dt
	on k.id_kunjungan = dt.id_kunjungan
join tindakan t
	on t.id_tindakan = dt.id_tindakan
group by 1
order by 2 desc