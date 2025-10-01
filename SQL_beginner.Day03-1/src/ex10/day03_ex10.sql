INSERT INTO person_order (id, person_id, menu_id, order_date)
VALUES
    (
    (SELECT MAX(id) FROM person_visits) + 1,
    (SELECT id FROM person WHERE name = 'Denis'),
    (SELECT id FROM menu WHERE pizza_name = 'sicilian pizza'),
    '2022-02-24'
    ),
    (
    (SELECT MAX(id) FROM person_visits) + 2,
    (SELECT id FROM person WHERE name = 'Irina'),
    (SELECT id FROM menu WHERE pizza_name = 'sicilian pizza'),
    '2022-02-24'
    );



-- SELECT pz.id, po.name AS name_user, m.pizza_name AS pzn_name, pz.order_date
-- FROM person_order pz
--     INNER JOIN person po ON pz.person_id = po.id
--     INNER JOIN menu m ON pz.menu_id = m.id



