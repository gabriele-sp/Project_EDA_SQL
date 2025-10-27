-- Question 1: How many Movies and TV Shows are available on Netflix?
-- Count titles by type (Movie or TV Show)
SELECT 
    type,
    COUNT(*) AS total_count
FROM Netflix_cleaned_data
GROUP BY type
ORDER BY total_count DESC;

-- Question 2: Which countries produce the most Netflix titles?
-- Top 10 countries by number of titles
SELECT 
    country,
    COUNT(*) AS total_titles
FROM Netflix_cleaned_data
WHERE country IS NOT NULL AND TRIM(country) <> ''
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

-- Question 3: How has the number of titles added to Netflix evolved over time?
-- Count titles added per year (from date_added)
SELECT 
    strftime('%Y', date(date_added)) AS year_added,
    COUNT(*) AS titles_added
FROM Netflix_cleaned_data
WHERE date_added IS NOT NULL AND TRIM(date_added) <> ''
GROUP BY year_added
ORDER BY year_added;

-- Question 4: Which release years produced the most content?
-- Count how many titles were released each year
SELECT 
    release_year,
    COUNT(*) AS total_titles
FROM Netflix_cleaned_data
WHERE release_year IS NOT NULL
GROUP BY release_year
ORDER BY release_year DESC;

-- Question 5: Who are the most frequent directors on Netflix?
-- Top 10 directors by number of titles
SELECT 
    director,
    COUNT(*) AS num_titles
FROM Netflix_cleaned_data
WHERE director IS NOT NULL AND TRIM(director) <> ''
GROUP BY director
ORDER BY num_titles DESC
LIMIT 11;

-- Question 6: What are the most common ratings for Movies and TV Shows?
-- Count titles by rating and type (for grouped bar chart)
SELECT 
    rating,
    type,
    COUNT(*) AS count
FROM Netflix_cleaned_data
WHERE rating IS NOT NULL AND TRIM(rating) <> ''
GROUP BY rating, type
ORDER BY count DESC;

-- Question 7: What are the most-watched genred in the top 10 countries?
WITH top_countries AS (
  SELECT country
  FROM Netflix_cleaned_data
  WHERE country IS NOT NULL AND TRIM(country) <> ''
  GROUP BY country
  ORDER BY COUNT(*) DESC
  LIMIT 10
)
SELECT country, listed_in AS genre_list, COUNT(*) AS titles
FROM Netflix_cleaned_data
WHERE country IN (SELECT country FROM top_countries)
  AND listed_in IS NOT NULL AND TRIM(listed_in) <> ''
GROUP BY country, genre_list
ORDER BY country, titles DESC;

-- Question 8: What is the typical duration of Movies vs TV Shows?
SELECT
  ROUND(AVG(CASE WHEN type='Movie'   AND duration LIKE '%min%'    THEN REPLACE(duration,' min','')*1.0 END),2) AS avg_movie_minutes,
  ROUND(AVG(CASE WHEN type='TV Show' AND duration LIKE '%Season%' THEN REPLACE(REPLACE(duration,' Seasons',''),' Season','')*1.0 END),2) AS avg_tvshow_seasons
FROM Netflix_cleaned_data
WHERE duration IS NOT NULL AND TRIM(duration) <> '';

-- Question 9: Which genres are most common for Movies vs TV Shows?
SELECT
  type,
  listed_in AS genre_list,
  COUNT(*) AS count
FROM Netflix_cleaned_data
WHERE type IN ('Movie','TV Show')
  AND listed_in IS NOT NULL AND TRIM(listed_in) <> ''
GROUP BY type, genre_list
ORDER BY count DESC
LIMIT 30;

-- Question 10: Which countries produce more Movies vs TV Shows?
-- Count Movies and TV Shows per country
SELECT 
    country,
    SUM(CASE WHEN type = 'Movie' THEN 1 ELSE 0 END) AS movie_count,
    SUM(CASE WHEN type = 'TV Show' THEN 1 ELSE 0 END) AS tvshow_count
FROM Netflix_cleaned_data
WHERE country IS NOT NULL AND TRIM(country) <> ''
GROUP BY country
ORDER BY movie_count DESC
LIMIT 10;  






