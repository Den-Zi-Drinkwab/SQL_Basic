SELECT 
    o.order_date,
    p.name AS person_info
FROM 
    person_order o
NATURAL JOIN 
    person p
ORDER BY 
    o.order_date ASC, 
    person_info ASC;