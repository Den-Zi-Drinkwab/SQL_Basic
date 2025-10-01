WITH top_order AS (
	SELECT
		pizzeria_id,
		COUNT(*) AS count,
		'visit' AS action_type
	FROM 
		person_visits
	GROUP BY pizzeria_id
	ORDER BY action_type ASC, count DESC
	LIMIT 3
),
top_visits AS (
	SELECT
		pizzeria_id,
		COUNT(*) AS count,
		'order' AS action_type
	FROM 
		person_order
	JOIN menu ON menu.id=person_order.menu_id
	GROUP BY pizzeria_id
	ORDER BY action_type ASC, count DESC
	LIMIT 3
),
top_order_and_visits AS (
	SELECT * FROM top_order
	UNION ALL
	SELECT * FROM top_visits
)
SELECT 
	pizzeria.name,
	count,
	action_type
FROM top_order_and_visits
JOIN pizzeria ON pizzeria.id=top_order_and_visits.pizzeria_id
ORDER BY action_type ASC, count DESC;