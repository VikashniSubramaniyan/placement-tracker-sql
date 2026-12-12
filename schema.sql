-- Placement Tracker Database
DROP TABLE IF EXISTS rounds;
DROP TABLE IF EXISTS applications;
DROP TABLE IF EXISTS jobs;
DROP TABLE IF EXISTS companies;

CREATE TABLE companies (
    company_id INTEGER PRIMARY KEY,
    name       VARCHAR(100) NOT NULL UNIQUE,
    sector     VARCHAR(50)  NOT NULL,
    category   VARCHAR(20)  CHECK (category IN ('Core','Dream','Super Dream','Mass Recruiter'))
);

CREATE TABLE jobs (
    job_id     INTEGER PRIMARY KEY,
    company_id INTEGER NOT NULL,
    title      VARCHAR(100) NOT NULL,
    ctc_lpa    DECIMAL(5,2),
    location   VARCHAR(50),
    deadline   DATE,
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

CREATE TABLE applications (
    application_id INTEGER PRIMARY KEY,
    job_id         INTEGER NOT NULL,
    applied_on     DATE NOT NULL,
    status         VARCHAR(20) NOT NULL
                   CHECK (status IN ('Applied','Shortlisted','Rejected','Selected')),
    resume_version VARCHAR(50),
    FOREIGN KEY (job_id) REFERENCES jobs(job_id)
);

CREATE TABLE rounds (
    round_id       INTEGER PRIMARY KEY,
    application_id INTEGER NOT NULL,
    round_name     VARCHAR(50) NOT NULL,
    round_date     DATE,
    result         VARCHAR(10) CHECK (result IN ('Pass','Fail','Pending')),
    FOREIGN KEY (application_id) REFERENCES applications(application_id)
);

CREATE INDEX idx_jobs_company ON jobs(company_id);
CREATE INDEX idx_app_status   ON applications(status);
