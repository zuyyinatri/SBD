select spesialisasi, round(avg(gaji), 2) as rata_rata
from dokter
group by 1
having avg(gaji) > 20000000.00
order by 2 desc
