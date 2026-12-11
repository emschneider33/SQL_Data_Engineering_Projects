/*
Find the top 10 compnies for posting jobs
They must have >3000 postings
Limit this to only US jobs
*/

EXPLAIN ANALYZE
SELECT
    cd.company_id,
    cd.name AS company_name,
    COUNT(jpf.job_id) AS job_postings_count
FROM job_postings_fact jpf
LEFT JOIN company_dim cd
    ON cd.company_id = jpf.company_id
WHERE jpf.job_country = 'United States'
GROUP BY 1,2
HAVING job_postings_count > 3000
ORDER BY job_postings_count DESC;

