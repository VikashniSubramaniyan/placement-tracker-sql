INSERT INTO companies (company_id, name, sector, category) VALUES
 (1,'Tata Chemicals','Chemicals','Core'),
 (2,'Cognizant','IT Services','Mass Recruiter'),
 (3,'EY India','Consulting','Dream'),
 (4,'Zeb','IT Services','Super Dream'),
 (5,'BHEL','PSU','Core'),
 (6,'Aereo','Drones','Core');

INSERT INTO jobs (job_id, company_id, title, ctc_lpa, location, deadline) VALUES
 (1,1,'Graduate Engineer Trainee',6.25,'Pan India','2026-12-10'),
 (2,2,'GenC Programmer Analyst Trainee',4.00,'Pan India','2026-12-15'),
 (3,3,'Senior Analyst - Cyber',6.48,'Chennai','2026-12-05'),
 (4,4,'Applied Research Engineer',15.00,'Chennai','2026-12-06'),
 (5,5,'Engineer Trainee Electronics',12.00,'Pan India','2026-12-28'),
 (6,6,'UAV Technology Support Specialist',8.50,'Bengaluru','2026-12-08');

INSERT INTO applications (application_id, job_id, applied_on, status, resume_version) VALUES
 (1,1,'2026-12-10','Applied','Tata_v3'),
 (2,2,'2026-12-12','Applied','GenC_v3'),
 (3,3,'2026-12-03','Rejected','EY_v2'),
 (4,4,'2026-12-05','Applied','Zeb_v2'),
 (5,6,'2026-12-07','Applied','Aereo_v4');

INSERT INTO rounds (round_id, application_id, round_name, round_date, result) VALUES
 (1,2,'Communication Assessment','2026-12-16','Pending'),
 (2,2,'Technical Assessment','2026-12-18','Pending'),
 (3,3,'Application Screening','2026-12-04','Fail'),
 (4,4,'Screening','2026-12-08','Pending');
