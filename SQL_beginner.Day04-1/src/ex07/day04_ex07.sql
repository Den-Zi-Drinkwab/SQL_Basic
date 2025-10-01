INSERT INTO person_visits
VALUES ((SELECT MAX(id) + 1 FROM person_visits),
        (SELECT id FROM person WHERE name = 'Dmitriy'),
        (SELECT pizzeria_id
         FROM menu JOIN pizzeria
             ON pizzeria_id = pizzeria.id
         WHERE price < 800
           AND pizzeria.name != 'Papa Johns'
         LIMIT 1),
        '2022-01-08');

SELECT pv.id, p.name, pz.name AS name_pz, pv.visit_date
FROM person_visits pv
    INNER JOIN person p ON pv.person_id = p.id
    INNER JOIN menu m ON m.id = pv.pizzeria_id
    INNER JOIN pizzeria pz ON pz.id = m.pizzeria_id
WHERE p.name = 'Dmitriy';

SELECT * FROM mv_dmitriy_visits_and_eats;

REFRESH MATERIALIZED VIEW mv_dmitriy_visits_and_eats;

SELECT * FROM mv_dmitriy_visits_and_eats;