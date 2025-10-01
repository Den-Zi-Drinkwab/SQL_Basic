-- Session 1
BEGIN TRANSACTION;
-- Session 2
BEGIN TRANSACTION;

-- Session 1
UPDATE pizzeria SET rating = 1.0 WHERE name = 'Dominos';
-- Session 2
UPDATE pizzeria SET rating = 2.0 WHERE name = 'Pizza Hut';
-- Session 1
UPDATE pizzeria SET rating = 1.0 WHERE name = 'Pizza Hut';
-- Session 2
UPDATE pizzeria SET rating = 2.0 WHERE name = 'Dominos';
-- Session 1
COMMIT;
-- Session 2
COMMIT;