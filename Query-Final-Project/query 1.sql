select distinct u.user_id, u.nama_user, keperluan
from pengguna u
join persetujuan p
	on p.user_id = u.user_id
join booking b
	on b.user_id = u.user_id
where p.status_persetujuan = 'Setuju' and b.tanggal_booking between '2024-02-01' and '2024-02-29';