use demoss2 ;

SELECT restaurant_name, created_at
FROM Restaurants
order by created_at desc
LIMIT 5;