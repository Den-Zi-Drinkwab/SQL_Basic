SELECT order_date,
(
    SELECT concat(person.name, '(', 'age:', person.age, ')')
    FROM person
    WHERE person.id = person_order.person_id 
) AS person_information
 FROM person_order
 ORDER BY 1, 2