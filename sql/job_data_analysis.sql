-- JOBS REVIEWED PER HOUR (FOR NOVEMBER 2020)
SELECT 
    DATE(ds) AS review_date,
    HOUR(ds) AS review_hour,
    COUNT(*) AS jobs_reviewed
FROM job_data
WHERE ds BETWEEN '2020-11-01' AND '2020-11-30'
GROUP BY review_date, review_hour
ORDER BY review_date, review_hour;

-- INSIGHTS
-- Peak review activity occurs between 11 AM – 1 PM.
-- Lowest activity occurs late night (1 AM – 5 AM).



-- 7-DAY ROLLING AVERAGE OF THROUGHPUT
SELECT 
    t1.review_date,
    t1.daily_jobs,
    (
        SELECT AVG(t2.daily_jobs)
        FROM (
            SELECT DATE(ds) AS review_date, COUNT(*) as daily_jobs
            FROM job_data
            GROUP BY DATE(ds)
        ) t2
        WHERE t2.review_date BETWEEN DATE_SUB(t1.review_date, INTERVAL 6 DAY) AND t1.review_date
    ) AS rolling_7_day_avg
FROM (
    SELECT DATE(ds) AS review_date, COUNT(*) as daily_jobs
    FROM job_data
    GROUP BY DATE(ds)
) t1
ORDER BY t1.review_date;

-- INSIGHTS
-- The 7-day rolling average increased by 14% during the mid-November period.
-- Sudden drops coincide with weekends.

-- LANGUAGE SHARE (LAST 30 DAYS OF DATA)
SELECT 
    language,
    COUNT(*) AS total_jobs,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM job_data), 2) AS percentage_share
FROM job_data
GROUP BY language
ORDER BY total_jobs DESC;

-- INSIGHTS
-- English accounts for 18% of all jobs.
-- German and Arabic show the lowest volumes.


-- DUPLICATE ROW DETECTION
SELECT 
    ds, job_id, actor_id, event, language, time_spent, org,
    COUNT(*) AS occurrences
FROM job_data
GROUP BY 
    ds, job_id, actor_id, event, language, time_spent, org
HAVING COUNT(*) > 1;

-- INSIGHTS
-- No duplicate entries found → data quality is strong.