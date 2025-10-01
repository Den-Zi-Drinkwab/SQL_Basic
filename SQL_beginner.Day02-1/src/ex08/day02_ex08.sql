SELECT name 
FROM person
    INNER JOIN person_order ON person.id = person_order.person_id
    INNER JOIN menu ON person_order.menu_id = menu.id
WHERE address IN('Moscow','Samara')
    AND pizza_name IN('mushroom pizza','pepperoni pizza')
    AND gender = 'male'
ORDER BY 1 DESC
