-- Exploratory Data Analysis

-- analyzing MAX layoffs

SELECT MAX(total_laid_off)
FROM layoffs_staging2;

SELECT company, MAX(total_laid_off)
FROM layoffs_staging2
GROUP BY company
HAVING MAX(total_laid_off) IS NOT NULL
ORDER BY 2 DESC;

-- company layoff summaries

SELECT company, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company
HAVING SUM(total_laid_off) IS NOT NULL
ORDER BY 2 DESC;

-- total laid off by industry

SELECT industry, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY industry
HAVING SUM(total_laid_off) IS NOT NULL
ORDER BY 2 DESC;

-- total laid off by country

SELECT country, SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY country
HAVING SUM(total_laid_off) IS NOT NULL
ORDER BY 2 DESC;

SELECT *
FROM layoffs_staging2;

-- date range analysis

-- total laid off per year

SELECT YEAR(`date`) AS `year`, SUM(total_laid_off)
FROM layoffs_staging2
WHERE YEAR(`date`) IS NOT NULL
GROUP BY `year`
HAVING SUM(total_laid_off) IS NOT NULL
ORDER BY 1;

-- rolling total laid off by year

WITH rolling_total_laid_off AS
(
SELECT SUBSTRING(`date`,1,7) AS `Month`, SUM(total_laid_off) AS total_off
FROM layoffs_staging2
WHERE SUBSTRING(`date`,1,7) IS NOT NULL
GROUP BY `Month`
HAVING SUM(total_laid_off) IS NOT NULL
ORDER BY 1
)
SELECT `Month`, total_off, SUM(total_off) OVER(ORDER BY `Month`) AS rolling_total
FROM rolling_total_laid_off;

-- company ranking by year

WITH Company_Year (company, years, total_laid_off) AS
(
SELECT company, YEAR(`date`), SUM(total_laid_off)
FROM layoffs_staging2
GROUP BY company, YEAR(`date`)
), Company_Year_Ranking AS
(
SELECT *, DENSE_RANK() OVER (PARTITION BY years ORDER BY total_laid_off DESC) AS ranking
FROM Company_Year
WHERE years IS NOT NULL
ORDER BY ranking
)
SELECT *
FROM Company_Year_Ranking
WHERE ranking <= 5
ORDER BY years;