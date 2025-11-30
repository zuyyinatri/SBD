select nama_dokter, gaji
from dokter
where gaji > (
	select avg(gaji)
	from dokter
)
order by gaji desc