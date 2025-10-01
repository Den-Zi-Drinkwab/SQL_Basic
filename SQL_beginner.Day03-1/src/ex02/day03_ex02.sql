SELECT pizza_name, price, pz.name AS pizzeria_name
FROM menu m INNER JOIN pizzeria pz ON m.pizzeria_id = pz.id
WHERE NOT EXISTS (SELECT 1 FROM person_order po WHERE po.menu_id = m.id)
ORDER BY 1, 2