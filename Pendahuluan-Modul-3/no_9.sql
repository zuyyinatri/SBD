select f.nama as "Fasilitas",
	   sum(kf.jumlah_fasilitas) as "Jumlah"
from fasilitas f
join kamar_fasilitas kf
	on kf.fasilitas_id = f.id
group by f.nama
order by sum(kf.jumlah_fasilitas) desc;