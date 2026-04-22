use test_data_cleaning;
select * from layoffs;

# --remove Dublicate--


# --remove collumns--

create table layoffs_staging
Like layoffs;
select * from layoffs;
insert layoffs_staging
select * from layoffs;
select * from layoffs_staging;

with Dublicate_CTE as
(
select *,
row_number() over(
partition by company, location, industry, total_laid_off,percentage_laid_off, `date`,stage, country, funds_raised_millions ) as row_num
from layoffs_staging
)
select * from 
Dublicate_CTE
where row_num>1;

select * from layoffs_staging where company='casper';

CREATE TABLE `layoffs_staging2` (
  `company` text,
  `location` text,
  `industry` text,
  `total_laid_off` int DEFAULT NULL,
  `percentage_laid_off` text,
  `date` text,
  `stage` text,
  `country` text,
  `funds_raised_millions` int DEFAULT NULL,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;
select * from layoffs_staging2;
insert into layoffs_staging2
select *,
row_number() over(
partition by company, location, industry, total_laid_off,percentage_laid_off, `date`,stage, country, funds_raised_millions ) as row_num
from layoffs_staging;
SET SQL_SAFE_UPDATES = 0;
delete from layoffs_staging2
where row_num >1;

select * from layoffs_staging2;
# --Standarize data--

select company, trim(company) 
from layoffs_staging2;

update layoffs_staging2
set company = trim(company) ;

select * from layoffs_staging2;

select distinct industry
from layoffs_staging2
order by 1;
select * from layoffs_staging2
where industry like 'Crypto%';

update layoffs_staging2
set industry = 'Crypto'
where industry like 'Crypto%';
select distinct location
from layoffs_staging2
order by 1;

select distinct country
from layoffs_staging2
order by 1;

update layoffs_staging2
set country = 'United States'
where country like 'United States%';

select distinct country, trim(country)
from layoffs_staging2
order by 1;
update layoffs_staging2
set country = trim(country) ;
# I did not need to use it becuase . wa not there after update query
#update layoffs_staging2
#set country = trim(trailing '.' from country) ;
select * from layoffs_staging2;

select `date`
, str_to_date(`date`,'%m/%d/%Y') 
 from layoffs_staging2;
update layoffs_staging2
set `date`= str_to_date(`date`,'%m/%d/%Y') ;

alter table layoffs_staging2
modify column `date` date;
# --Null values or blank Values--

select l1.industry, l2.industry
from layoffs_staging2 l1
join layoffs_staging2 l2
on l1.company = l2.company
and l1.location=l2.location
where (l1.industry is null or l1.industry = '')
and l2.industry is not null;
update layoffs_staging2
set industry = null
where industry ='';
update layoffs_staging2 l1
join layoffs_staging2 l2
on l1.company = l2.company
set l1.industry =l2.industry
where (l1.industry is null or l1.industry = '')
and l2.industry is not null;
select * from layoffs_staging2
where company ='Airbnb';
select * from layoffs_staging2
where industry is null;
select * from layoffs_staging2;


select * from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;
delete
from layoffs_staging2
where total_laid_off is null
and percentage_laid_off is null;

select * from layoffs_staging2;

alter table layoffs_staging2
drop column row_num;