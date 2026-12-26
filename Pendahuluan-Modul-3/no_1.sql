select nama_resepsionis as "Nama", 
	   usia as "Usia", 
	   alamat as "Alamat"
from resepsionis
where jenis_kelamin = 'L' 
	  and usia = (select min(usia)
	  			  from resepsionis
				  where jenis_kelamin = 'L')