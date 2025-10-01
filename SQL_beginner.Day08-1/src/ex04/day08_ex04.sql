-- Session #1
BEGIN TRANSACTION;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

-- Session #2
BEGIN TRANSACTION;
SET TRANSACTION ISOLATION LEVEL SERIALIZABLE;

-- Session #1
SELECT rating from pizzeria WHERE name = 'Pizza Hut';

-- Session #2
UPDATE pizzeria SET rating = 3.0 WHERE name = 'Pizza Hut';
COMMIT;

-- Session #1
SELECT rating from pizzeria WHERE name = 'Pizza Hut';
COMMIT;
SELECT rating from pizzeria WHERE name = 'Pizza Hut';

-- Session #2
SELECT rating from pizzeria WHERE name = 'Pizza Hut';