-- INSERT_Nurasyl_Zhumakhan.sql
-- Task: add favorite film, actors and inventory records

BEGIN;

-- 1. Add favorite film
INSERT INTO film (
    title,
    description,
    release_year,
    language_id,
    rental_duration,
    rental_rate,
    length,
    replacement_cost,
    rating,
    last_update
)
VALUES (
    'JOKER',
    'A psychological drama film about Arthur Fleck and his transformation into the Joker.',
    2019,
    1,
    14,
    4.99,
    122,
    19.99,
    'R',
    NOW()
);

-- 2. Add actors who played leading roles
INSERT INTO actor (first_name, last_name, last_update)
VALUES
    ('JOAQUIN', 'PHOENIX', NOW()),
    ('ROBERT', 'DE NIRO', NOW()),
    ('ZAZIE', 'BEETZ', NOW()),
    ('FRANCES', 'CONROY', NOW());

-- 3. Connect actors with the film
INSERT INTO film_actor (actor_id, film_id, last_update)
SELECT
    a.actor_id,
    f.film_id,
    NOW()
FROM actor a
JOIN film f
    ON f.title = 'JOKER'
WHERE
    (a.first_name = 'JOAQUIN' AND a.last_name = 'PHOENIX')
    OR (a.first_name = 'ROBERT' AND a.last_name = 'DE NIRO')
    OR (a.first_name = 'ZAZIE' AND a.last_name = 'BEETZ')
    OR (a.first_name = 'FRANCES' AND a.last_name = 'CONROY');

-- 4. Add the film to inventory of store 1
INSERT INTO inventory (film_id, store_id, last_update)
SELECT
    film_id,
    1,
    NOW()
FROM film
WHERE title = 'JOKER';

COMMIT;
