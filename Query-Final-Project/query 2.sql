select f.fasilitas_id, f.fasilitas_nama, sum(fp.jumlah) as jumlah
from fasilitas f
join fasilitas_properti fp
	on f.fasilitas_id = fp.fasilitas_id
group by f.fasilitas_id
having sum(fp.jumlah) > 100
order by sum(fp.jumlah) desc