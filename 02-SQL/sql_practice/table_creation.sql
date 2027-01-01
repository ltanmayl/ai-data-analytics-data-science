CREATE TABLE company_dim
(
  company_id INT PRIMARY KEY,
  name TEXT,
  link TEXT,
  link_google TEXT,
  thumbnail TEXT
);

CREATE TABLE skills_dim
(
  skill_id INT PRIMARY KEY,
  skills TEXT,
  type TEXT
);

CREATE TABLE job_postings_fact
(
  job_id INT PRIMARY KEY,
  company_id int,
  job_title_short VARCHAR(255),
  job_title text,
  job_location text,
  job_via text,
  job_schedule_type text,
  job_work_from_home BOOLEAN,
  search_location text,
  job_posted_date TIMESTAMP,
  job_no_degree_mention BOOLEAN,
  job_health_insurance BOOLEAN,
  job_country TEXT,
  salary_year_avg numeric,
  salary_hour_avg NUMERIC,
  FOREIGN KEY (company_id)
      references company_dim(company_id)
);

CREATE TABLE skills_job_dim
(
  job_id INT,
  skill_id INT,
  PRIMARY KEY (job_id, skill_id),
  FOREIGN KEY (job_id)
    REFERENCES job_postings_fact(job_id),
  FOREIGN KEY (skill_id)
    REFERENCES skills_dim(skill_id)
);

CREATE INDEX idx_company_id
ON job_postings_fact(company_id);

CREATE INDEX idx_skill_id
ON skills_job_dim(skill_id);

CREATE INDEX idx_job_id
ON skills_job_dim(job_id);

ALTER TABLE public.company_dim OWNER TO postgres;

ALTER TABLE public.skills_dim OWNER TO postgres;

ALTER TABLE public.job_postings_fact OWNER TO postgres;

ALTER TABLE public.skills_job_dim OWNER TO postgres;

