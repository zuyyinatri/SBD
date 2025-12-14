select k.kategori_id, round(count(distinct 
	case
		when p.user_id < '5025251020' then p.user_id
	end) * 100.0
	/ count(distinct p.user_id), 2) as persentase
from pengguna p
join booking b
	using(user_id)
join booking_fasilitas
	using(booking_id)
join fasilitas f
	using(fasilitas_id)
join kategori k
	using(kategori_id)
where b.tanggal_booking between '2024-02-01' and '2024-02-29'
group by k.kategori_id