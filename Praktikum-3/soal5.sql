select distinct o.nama_obat, o.pabrik
from obat o
join detail_resep dr
	on o.id_obat = dr.id_obat
join kunjungan k
	on k.id_kunjungan = dr.id_kunjungan
join dokter d
	on d.id_dokter = k.id_dokter
join pasien p
	on k.id_pasien = p.id_pasien
where p.nama_pasien = 'Budi Santoso'