INSERT INTO person_visits (id, person_id, pizzeria_id, visit_date)
VALUES
    (
    (SELECT MAX(id) FROM person_visits) + 1,
    (SELECT id FROM person WHERE name = 'Denis'),
    (SELECT id FROM pizzeria WHERE name = 'Dominos'),
    '2022-02-24'
    ),
    (
    (SELECT MAX(id) FROM person_visits) + 2,
    (SELECT id FROM person WHERE name = 'Irina'),
    (SELECT id FROM pizzeria WHERE name = 'Dominos'),
    '2022-02-24'
    );

-- SELECT pz.id, po.name AS name_user, pza.name AS pzn_name
-- FROM person_visits pz
--     INNER JOIN person po ON pz.person_id = po.id
--     INNER JOIN pizzeria pza ON pz.pizzeria_id = pza.id