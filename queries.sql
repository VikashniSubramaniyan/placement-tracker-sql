-- 1. All applications with company, role and status (JOIN)
SELECT c.name AS company, j.title, a.status, a.applied_on
FROM applications a
JOIN jobs j      ON a.job_id = j.job_id
JOIN companies c ON j.company_id = c.company_id
ORDER BY a.applied_on DESC;

-- 2. Applications per status (GROUP BY)
SELECT status, COUNT(*) AS total FROM applications GROUP BY status;

-- 3. Average CTC by company category (aggregate)
SELECT c.category, ROUND(AVG(j.ctc_lpa),2) AS avg_ctc_lpa
FROM companies c JOIN jobs j ON c.company_id = j.company_id
GROUP BY c.category ORDER BY avg_ctc_lpa DESC;

-- 4. Jobs not applied to yet (LEFT JOIN + IS NULL)
SELECT c.name, j.title, j.deadline
FROM jobs j
JOIN companies c ON c.company_id = j.company_id
LEFT JOIN applications a ON a.job_id = j.job_id
WHERE a.application_id IS NULL;

-- 5. Jobs paying above the average CTC (subquery)
SELECT c.name, j.title, j.ctc_lpa
FROM jobs j JOIN companies c ON c.company_id = j.company_id
WHERE j.ctc_lpa > (SELECT AVG(ctc_lpa) FROM jobs);

-- 6. Pending rounds in date order
SELECT c.name, r.round_name, r.round_date
FROM rounds r
JOIN applications a ON r.application_id = a.application_id
JOIN jobs j         ON a.job_id = j.job_id
JOIN companies c    ON j.company_id = c.company_id
WHERE r.result = 'Pending' ORDER BY r.round_date;

-- 7. Companies with more than one pending round (HAVING)
SELECT c.name, COUNT(*) AS pending_rounds
FROM rounds r
JOIN applications a ON r.application_id = a.application_id
JOIN jobs j         ON a.job_id = j.job_id
JOIN companies c    ON j.company_id = c.company_id
WHERE r.result = 'Pending'
GROUP BY c.name HAVING COUNT(*) > 1;

-- 8. A view for one-line application summaries
DROP VIEW IF EXISTS application_summary;
CREATE VIEW application_summary AS
SELECT a.application_id, c.name AS company, j.title, j.ctc_lpa,
       a.status, a.resume_version
FROM applications a
JOIN jobs j      ON a.job_id = j.job_id
JOIN companies c ON j.company_id = c.company_id;

SELECT * FROM application_summary;

-- 9. Update and delete
UPDATE applications SET status = 'Shortlisted' WHERE application_id = 2;
DELETE FROM rounds WHERE round_id = 4;
