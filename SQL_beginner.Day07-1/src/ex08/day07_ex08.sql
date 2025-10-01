WITH person_order_count AS( 
	SELECT
		person_id,
		pizzeria.name AS pizzeria_name,
		count(*) AS count_of_orders
	FROM
		person_order
	JOIN menu ON menu.id=person_order.menu_id
	JOIN pizzeria ON pizzeria.id=menu.pizzeria_id
	GROUP BY person_id, pizzeria_name
)
SELECT 
	person.address,
	person_order_count.pizzeria_name AS name,
	SUM(person_order_count.count_of_orders) AS count_of_orders
FROM
	person_order_count
JOIN person ON person.id=person_order_count.person_id
GROUP BY person.address, person_order_count.pizzeria_name
ORDER BY person.address, person_order_count.pizzeria_name;
