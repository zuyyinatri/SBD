select r.id as "ID",
	   r.nama_resepsionis as "Nama",
	   r.no_telp as "No Telepon"
from resepsionis r
join pesanan ps 
	on r.id = ps.resepsionis_id
group by r.id
having sum(ps.jumlah_kamar) > 2

order by r.id
