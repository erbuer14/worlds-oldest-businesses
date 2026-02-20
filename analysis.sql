/*
Project: Uncovering the World's Oldest Businesses (DataCamp)
*/

-- ============================================================
-- 1) oldest_business_continent
-- ============================================================

/*
Goal:
Identify the oldest business on each continent.

Output:
- continent
- country
- business
*/

-- Define CTE to find the earliest founding year from each continent
WITH earliest_year AS(
	SELECT
		c1.continent,
		MIN(b.year_founded)
	FROM businesses AS b
	JOIN countries AS c1 ON b.country_code = c1.country_code
	GROUP BY c1.continent
)
-- Select information of interest for the earliest businesses
SELECT
	c1.continent,
	c1.country,
	b.business,
	b.year_founded
FROM businesses AS b
JOIN countries AS c1 ON b.country_code = c1.country_code
JOIN earliest_year AS e ON c1.continent = e.continent AND b.year_founded = e.min
ORDER BY year_founded;

-- ============================================================
-- 2) count_missing
-- ============================================================

/*
Goal: Identify how many countries per continent lack data on the oldest businesses.

Output:
- continent
- countries_without_businesses
*/

-- Define CTE to join businesses dataset with new_businesses dataset
WITH all_businesses AS(
	SELECT *
	FROM businesses
	UNION ALL
	SELECT *
	FROM new_businesses
)
-- Count the number of businesses per continent without data on the oldest business
SELECT
	c.continent,
	COUNT(*) AS countries_without_businesses
FROM countries c
LEFT JOIN all_businesses ab
ON c.country_code = ab.country_code
WHERE ab.business IS NULL
GROUP BY c.continent;

-- ============================================================
-- 3) oldest_by_continent_category
-- ============================================================

/*
Goal: Identify which business categories are best suited to last over the course of centuries.

Output:
- continent
- category
- year_founded
*/

SELECT c1.continent,
	c2.category,
	MIN(b.year_founded) AS year_founded
FROM businesses b
JOIN countries c1 ON b.country_code = c1.country_code
JOIN categories c2 ON b.category_code = c2.category_code
GROUP BY continent, category
ORDER BY continent;