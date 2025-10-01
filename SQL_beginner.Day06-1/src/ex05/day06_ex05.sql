-- COMMENT ON TABLE person_discounts IS 'Скидки';

-- COMMENT ON COLUMN person_discounts.id IS 'Идентификатор';
-- COMMENT ON COLUMN person_discounts.person_id IS 'Идентификатор клиента';
-- COMMENT ON COLUMN person_discounts.pizzeria_id IS 'Идентификатор пиццерии';
-- COMMENT ON COLUMN person_discounts.discount IS 'Скидка клиента';

SELECT count(*) = 5 AS check FROM pg_description WHERE objoid = 'person_discounts'::regclass
