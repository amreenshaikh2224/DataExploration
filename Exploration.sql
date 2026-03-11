-- =====================================================
-- Corporate Layoffs — Exploratory Data Analysis
-- Dataset: Global layoffs data 2020–2023
-- Author: Amreen Shaikh
-- Prerequisite: Run Data_Cleaning.sql first
-- =====================================================

Select *
from layoff_staging2;

Select max(total_laid_off), max(percentage_laid_off) -- show max for both
from layoff_staging2;

Select *                                     
from layoff_staging2
WHERE percentage_laid_off = 1               -- Get list of percentage_laid_off by 1
ORDER BY funds_raised_millions desc;        -- arrage by funds_raised_millions

select company, sum(total_laid_off)  -- CHECK WHICH COMPANY LAID OFF MORE
from layoff_staging2
group by company
order by 2 DESC;

select industry, sum(total_laid_off)  -- CHECK WHICH industry LAID OFF MORE
from layoff_staging2
group by industry
order by 2 DESC;

select min(`date`), max(`date`)  -- check when it was mini and when to max
FROM layoff_staging2;


select year(`date`), sum(total_laid_off) 
from layoff_staging2
group by year(`date`)
order by 1 desc;

select substring(`date` , 1, 7) AS `month`, sum(total_laid_off) as total_off
from layoff_staging2
group by `month`
order by 1 desc;

-- rolling total

WITH Rolling_total as(
select substring(`date` , 1, 7) AS `month`, sum(total_laid_off) as total_off
from layoff_staging2
where substring(`date` , 1, 7) is not null
group by `month`
order by 1 desc
)
select `month` , total_off, sum(total_off) over(order by month) AS rolling_total
from Rolling_total;

-- rank laid_off by year

WITH Company_Year (Company, years, total_laid_off) AS 
(
select company, Year(`date`), sum(total_laid_off) 
from layoff_staging2
group by company, Year(`date`)
)
 Select *, dense_rank() over(partition by years order by total_laid_off DESC) AS Ranking
 from Company_Year
 WHERE years IS NOT NULL
 order by Ranking asc;





