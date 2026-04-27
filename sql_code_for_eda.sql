

-- Creating the database
CREATE DATABASE teen_mental_health;

-- Use the database
USE teen_mental_health;

-- Check the dataset
SELECT * FROM mental_health;


/*
==================Analytical Questions=======================
10 basic, 10 intermediate and 10 advance questions 
are solved. 
=============================================================
 */
 -- ==============Basic Questions============================
-- 1.	Count total number of records in the dataset. 
SELECT count(*) FROM mental_health; -- 1200 records 

-- 2.	Find all records where gender = 'female'. 
SELECT * FROM mental_health
WHERE gender = 'female';

-- 3.	Show top 10 students with highest daily_social_media_hours. 
SELECT *
FROM mental_health
ORDER BY daily_social_media_hours desc
LIMIT 10;

-- 4.	Find average sleep_hours of all students. 
SELECT ROUND(AVG(sleep_hours), 2)
FROM mental_health;  			-- average 6.45 sleep hours

-- 5.	Count how many students use each platform_usage.
SELECT platform_usage , COUNT(*) AS number_of_users
FROM mental_health
GROUP BY platform_usage;

-- 6.	List students with stress_level > 7. 
SELECT * 
FROM mental_health
WHERE stress_level > 7;

-- 7.	Find minimum and maximum academic_performance. 
SELECT MAX(academic_performance) AS max_academic_performance,
	   MIN(academic_performance) AS min_adademic_performance
FROM mental_health;

-- 8.	Count how many students have depression_label = 1. 
SELECT COUNT(*) AS numbers_depreesed_std
FROM mental_health
WHERE depression_label = 1; -- 31 students

-- 9.	Show all students who sleep less than 6 hours. 
SELECT * 
FROM mental_health
WHERE sleep_hours < 6; 

-- 10.	Find average physical_activity. 
SELECT ROUND(AVG(physical_activity), 3) AS avg_physical_activity
FROM mental_health;

-- ===================Intermediate Questions================================
-- 1.	Find average stress_level grouped by gender. 
SELECT gender, AVG(stress_level) AS avg_stress_level
FROM mental_health
GROUP BY gender;

-- 2.	Count number of students per social_interaction_level.
SELECT social_interaction_level, COUNT(*) AS number_social_interection
FROM mental_health
GROUP BY social_interaction_level; 

-- 3.	Find average daily_social_media_hours for each platform_usage.
SELECT platform_usage, ROUND(AVG(daily_social_media_hours),2) AS avg_daily_social_media_hours
FROM mental_health
GROUP BY platform_usage; 

-- 4.	Show average academic_performance by sleep_hours (grouped or rounded).
 SELECT sleep_hours, ROUND(AVG(academic_performance),2) AS avg_academic_performance
FROM mental_health
GROUP BY sleep_hours
ORDER BY sleep_hours; 

-- 5.	Find which platform has highest average addiction_level. 
SELECT platform_usage, ROUND(AVG(addiction_level),2) AS avg_addiction_level
FROM mental_health
GROUP BY platform_usage
ORDER BY avg_addiction_level desc
LIMIT 1; 

-- 6.	Count students with depression (depression_label = 1) per gender. 
SELECT gender, COUNT(depression_label) AS depressed_student
FROM mental_health
WHERE depression_label = 1
GROUP BY gender;

-- 7.	Find average anxiety_level for each social_interaction_level. 
SELECT social_interaction_level,ROUND(AVG(anxiety_level), 3) AS avg_anxiety_level
FROM mental_health
GROUP BY social_interaction_level;

-- 8.	Show number of students where screen_time_before_sleep > 2 grouped by gender. 
SELECT gender, COUNT(screen_time_before_sleep) AS number_of_stds
FROM mental_health
GROUP BY gender;

-- 9.	Find average sleep hours of students with high stress (stress_level > 7). 
SELECT ROUND(AVG(sleep_hours), 2) AS avg_sleep_hours
FROM mental_health
WHERE stress_level > 7;

-- 10.	Find top 3 platforms with highest average social media usage. 
SELECT platform_usage, ROUND(AVG(daily_social_media_hours),2) AS avg_social_media_usage
FROM mental_health
GROUP BY platform_usage
ORDER BY avg_social_media_usage DESC
LIMIT 3;


-- ===================Advance Questions================================

-- 1.	Find students whose daily_social_media_hours is above overall average. 
SELECT * 
FROM mental_health
WHERE daily_social_media_hours > (SELECT AVG(daily_social_media_hours) FROM mental_health);

-- 2.	Identify correlation group: compare avg stress_level between high usage (>5 hrs) and low usage. 
SELECT 
CASE WHEN daily_social_media_hours > 5 THEN 'High Usage'
	 ELSE 'Low Usage' END AS usage_category,
AVG(stress_level) AS avg_stess_level
FROM mental_health
GROUP BY usage_category;

-- 3.	Find students who have both high stress (>7) AND low sleep (<6).
SELECT *
FROM mental_health
WHERE stress_level > 7 AND sleep_hours < 6;

-- 4.	Rank students based on addiction_level (use RANK() or DENSE_RANK()).
SELECT 
*,
RANK() OVER(order by addiction_level DESC) AS addiction_rank
FROM mental_health;
 
-- 5.	Find percentage of students with depression. 
SELECT 
(SUM(CASE WHEN depression_label = 1 THEN 1 ELSE 0 END) * 100 / count(*)) AS depression_percentage
FROM mental_health;

-- 6.	Use CASE to categorize sleep: 
-- 		o   <6 → "Poor Sleep" 
-- 		o	6–8 → "Normal" 
-- 		o	>8 → "Healthy"
SELECT sleep_hours,
CASE WHEN sleep_hours < 6 THEN 'Poor Sleep'
	 WHEN sleep_hours BETWEEN 6 AND 8 THEN 'Normal'
     WHEN sleep_hours > 8 THEN 'Healthy' END AS sleep_category
FROM mental_health;

-- 7.	Find platform where students have lowest academic performance. 
SELECT platform_usage,
ROUND(AVG(academic_performance),4) AS avg_academic_performance
FROM mental_health
GROUP BY platform_usage
ORDER BY avg_academic_performance ASC
LIMIT 1;

-- 8.	Detect if higher screen time before sleep leads to higher anxiety: 
-- 		o	Compare grouped averages. 
SELECT 
CASE WHEN screen_time_before_sleep > 2 THEN 'higher'
	 ELSE 'lower' END AS screen_time_category,
AVG(anxiety_level) AS avg_anxiety
FROM mental_health
GROUP BY screen_time_category;

-- 9.	Find top 5% students with highest stress_level. 

WITH buckets AS (
    SELECT 
        *,
        NTILE(100) OVER (ORDER BY stress_level) as bucket
    FROM mental_health
)
SELECT *
FROM buckets
WHERE bucket > 95;

-- 10.	Create a risk score: 
-- 		•	Based on stress + anxiety + addiction 
-- 		•	Find top 10 highest risk students 
SELECT * ,
(stress_level + anxiety_level + addiction_level) As risk_score
FROM mental_health
ORDER BY risk_score DESC
LIMIT 10;

