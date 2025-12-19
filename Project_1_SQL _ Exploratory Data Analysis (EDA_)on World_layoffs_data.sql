-- SQL _ Exploratory Data Analysis 
-- aggregate functions (count (Total rows or entries), MAX, MIN, AVG)
SELECT *
FROM layoffs_staging;

SELECT MAX(total_laid_off)
FROM layoffs_staging;
 
 SELECT MIN(total_laid_off)
 FROM layoffs_staging;
 
SELECT avg(total_laid_off)
FROM layoffs_staging;

SELECT COUNT(*)
FROM layoffs_staging;

SELECT MIN(total_laid_off) AS Least_laid_off,
       max(total_laid_off) AS MAX_laid_off,
       avg(total_laid_off) AS AVG_laid_off
FROM layoffs_staging;

-- GROUP BY
-- EX: Find separate subtotals for each class—like seeing how many readers joined from every school year ?.

SELECT total_laid_off, sum(funds_raised_millions)
    FROM layoffs_staging
    GROUP BY  (total_laid_off);

SELECT total_laid_off, COUNT(*) AS total_laid_off_count
    FROM layoffs_staging
    GROUP BY total_laid_off;

SELECT MAX(total_laid_off),  MAX(percentage_laid_off)
FROM layoffs_staging;

SELECT *
FROM layoffs_staging
WHERE percentage_laid_off = 1
ORDER BY total_laid_off DESC;  

SELECT company, SUM(total_laid_off)
FROM layoffs_staging
GROUP BY company   # GROUP BY and next ORDER BY  
ORDER BY 2 DESC;

SELECT MIN(`DATE`), MAX(`DATE`)
FROM layoffs_staging;

SELECT industry, SUM(total_laid_off)
FROM layoffs_staging
GROUP BY industry   # GROUP BY and next ORDER BY  
ORDER BY 2 DESC;

SELECT country, SUM(total_laid_off)
FROM layoffs_staging
GROUP BY country   # GROUP BY and next ORDER BY  
ORDER BY 2 DESC;

SELECT stage, SUM(total_laid_off)
FROM layoffs_staging
GROUP BY stage   # GROUP BY and next ORDER BY  
ORDER BY 2 DESC;

-- Rolling Total Laid offs

SELECT substring(`date`,1,7) AS `MONTH`, SUM(total_laid_off)
FROM layoffs_staging
WHERE substring(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC ;
-------------------

WITH ROLLING_TOTAL AS 
(
SELECT substring(`date`,1,7) AS `MONTH`, SUM(total_laid_off) AS total_off
FROM layoffs_staging
WHERE substring(`date`,1,7) IS NOT NULL
GROUP BY `MONTH`
ORDER BY 1 ASC 
)
SELECT `MONTH`, SUM(total_off) OVER(ORDER BY `MONTH`) AS rolling_total
FROM Rolling_TOTAL;


-- How much laying of per year ?

SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging
GROUP BY company, YEAR(`date`)
ORDER BY company;

---------------------------

-- TOUGHER QUERIES------------------------------------------------------------------------------------------------------------------------------------

-- Earlier we looked at Companies with the most Layoffs. Now let's look at that per year. It's a little more difficult.
-- I want to look at 

WITH Company_Year AS 
(
  SELECT company, YEAR(date) AS years, SUM(total_laid_off) AS total_laid_off
  FROM layoffs_staging2
  GROUP BY company, YEAR(date)
)
, Company_Year_Rank AS (
  SELECT company, years, total_laid_off, DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS ranking
  FROM Company_Year
)
SELECT company, years, total_laid_off, ranking
FROM Company_Year_Rank
WHERE ranking <= 3
AND years IS NOT NULL
ORDER BY years ASC, total_laid_off DESC;




-- Rolling Total of Layoffs Per Month
SELECT SUBSTRING(date,1,7) as dates, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY dates
ORDER BY dates ASC;

-- now use it in a CTE so we can query off of it
WITH DATE_CTE AS 
(
SELECT SUBSTRING(date,1,7) as dates, SUM(total_laid_off) AS total_laid_off
FROM layoffs_staging2
GROUP BY dates
ORDER BY dates ASC
)
SELECT dates, SUM(total_laid_off) OVER (ORDER BY dates ASC) as rolling_total_layoffs
FROM DATE_CTE
ORDER BY dates ASC;



