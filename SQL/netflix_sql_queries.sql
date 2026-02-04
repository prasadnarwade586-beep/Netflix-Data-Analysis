#SQL-Based Business Analysis

DROP TABLE IF EXISTS netflix1;
SELECT * 
FROM netflix
LIMIT 10;

#Q1. How many total titles are available on Netflix?
SELECT COUNT(*) AS total_titles
FROM netflix;

#Q2. What is the distribution of Movies vs TV Shows?
SELECT type, COUNT(*) AS count
FROM netflix
GROUP BY type;

#Q3. Which countries contribute the most content?
SELECT country, COUNT(*) AS total_titles
FROM netflix
WHERE country IS NOT NULL
GROUP BY country
ORDER BY total_titles DESC
LIMIT 10;

#Q4. What are the most popular genres on Netflix?
SELECT listed_in AS genre, COUNT(*) AS total_titles
FROM netflix
GROUP BY listed_in
ORDER BY total_titles DESC
LIMIT 10;

#Q5. How has Netflix’s content grown over the years?
SELECT year_added, COUNT(*) AS titles_added
FROM netflix
GROUP BY year_added
ORDER BY year_added;

#Q6. What is the rating-wise distribution of content?
SELECT rating, COUNT(*) AS total_titles
FROM netflix
GROUP BY rating
ORDER BY total_titles DESC;

#Q7. How has Movies vs TV Shows evolved over time?
SELECT year_added, type, COUNT(*) AS total_titles
FROM netflix
GROUP BY year_added, type
ORDER BY year_added;

#Q8. What is the average release year by content type?
SELECT type, AVG(release_year) AS avg_release_year
FROM netflix
GROUP BY type;

#Q9. How much content has been added in the last 5 years?
SELECT COUNT(*) AS recent_titles
FROM netflix
WHERE year_added >= YEAR(CURDATE()) - 5;

#Q10. Sample Titles Added Recently
SELECT title, type, year_added
FROM netflix
WHERE year_added >= YEAR(CURDATE()) - 5
LIMIT 10;
