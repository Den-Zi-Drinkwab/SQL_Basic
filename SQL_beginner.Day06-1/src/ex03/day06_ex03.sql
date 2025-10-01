SET ENABLE_SEQSCAN TO OFF;

-- CREATE UNIQUE INDEX idx_person_discounts_unique
-- ON person_discounts(person_id, pizzeria_id);

EXPLAIN ANALYZE
SELECT m.pizza_name AS pizza_name
     , m.price AS price
     ,  m.price * (100 - pd.discount) / 100  AS discount_price
FROM person_order po
    JOIN menu m ON m.id = po.menu_id
JOIN person_discounts pd ON  m.pizzeria_id = pd.pizzeria_id