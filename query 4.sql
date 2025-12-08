select f.fasilitas_id, f.fasilitas_nama, sum(fp.jumlah)
from fasilitas f
join fasilitas_properti fp
	using(fasilitas_id)
group by f.fasilitas_id
having sum(fp.jumlah) > (
	select avg(jumlah)
	from fasilitas_properti
)
order by sum(fp.jumlah) desc