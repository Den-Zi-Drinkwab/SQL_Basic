SELECT DISTINCT
    (SELECT visit_date
    FROM person_visits 
    WHERE person_visits.visit_date = person_order.order_date AND
    person_visits.person_id = person_order.person_id
    ) AS action_date,
    (SELECT person.name
    FROM person_visits, person
    WHERE person_visits.visit_date = person_order.order_date AND
    person_visits.person_id = person_order.person_id AND
    person_visits.person_id = person.id
    ) AS person_id
FROM person_order
ORDER BY 1, 2 DESC