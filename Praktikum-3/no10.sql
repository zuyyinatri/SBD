select p.nama_pasien, sum(dr.jumlah * o.harga_satuan) as total_biaya
from pasien p
join kunjungan k
	using(id_pasien)
join detail_resep dr
	using(id_kunjungan)
join obat o
	using(id_obat)
group by p.nama_pasien
having sum(dr.jumlah * o.harga_satuan) > 100000.00
order by 2 desc