SELECT pizzeria.name 
FROM person_visits
    INNER JOIN menu ON person_visits.pizzeria_id = menu.pizzeria_id
    INNER JOIN pizzeria ON pizzeria.id = menu.pizzeria_id
WHERE visit_date = '2022-01-08' AND person_id = 9 AND price <= 800
