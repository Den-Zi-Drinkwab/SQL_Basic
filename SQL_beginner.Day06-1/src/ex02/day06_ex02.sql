SELECT p.name, m.pizza_name, m.price, ROUND((m.price * (100 - pd.discount) / 100), 2) AS discount_price, p2.name
FROM person_order po
JOIN menu m ON po.menu_id = m.id
JOIN person p ON p.id = po.person_id
JOIN person_discounts pd ON p.id = pd.person_id
JOIN pizzeria p2 ON m.pizzeria_id = p2.id
ORDER BY 1,2;