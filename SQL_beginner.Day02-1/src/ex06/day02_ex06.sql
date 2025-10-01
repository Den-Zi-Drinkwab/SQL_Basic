SELECT pizza_name, pizzeria.name AS pizzeria_name
FROM person_order
    INNER JOIN menu ON person_order.menu_id = menu.id
    INNER JOIN pizzeria ON menu.pizzeria_id = pizzeria.id
WHERE person_id = 4 OR person_id = 1
ORDER BY 1, 2;