USE movie_db;

SELECT * FROM denormalized;

INSERT INTO countries(country_id, country_name)
SELECT producer_country_id AS cid, producer_country_name
FROM denormalized
UNION
SELECT star_country_id AS cid, star_country_name
FROM denormalized
UNION
SELECT director_country_id AS cid, director_country_name
FROM denormalized
ORDER BY cid;

SELECT * FROM countries;