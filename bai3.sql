use	 demoss2 ;

create table drivers (
	id int primary key auto_increment ,
	trust_score int check (trust_score between 0 and 100) ,
    distance_km decimal(10,1),
    status enum ('AVAILABLE' , 'NOT AVAILABLE')
);

insert into  drivers (trust_score ,distance_km, status)
values 
(70 , 2.5 , 'NOT AVAILABLE') ,
(80 , 1.5 , 'AVAILABLE') ,
(90 , 1.5 , 'AVAILABLE') ;

select id , trust_score , distance_km , status 
from drivers 
where status = 'AVAILABLE' and trust_score >= 80 
order by distance_km asc , trust_score desc
limit 1;