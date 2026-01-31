LOAD DATA INFILE '"C:\SQL PROJECTS\Operations Analytics Metric Spike\data\job_data.csv"'
INTO TABLE job_data
FIELDS TERMINATED BY ','
IGNORE 1 LINES;

LOAD DATA INFILE '"C:\SQL PROJECTS\Operations Analytics Metric Spike\data\events.csv"'
INTO TABLE events
FIELDS TERMINATED BY ','
IGNORE 1 LINES;

LOAD DATA INFILE '"C:\SQL PROJECTS\Operations Analytics Metric Spike\data\email_events.csv"'
INTO TABLE email_events
FIELDS TERMINATED BY ','
IGNORE 1 LINES;

LOAD DATA INFILE '"C:\SQL PROJECTS\Operations Analytics Metric Spike\data\users.csv"'
INTO TABLE users
FIELDS TERMINATED BY ','
IGNORE 1 LINES;




SELECT COUNT(*) FROM job_data LIMIT 5;

SELECT COUNT(*) FROM users LIMIT 5;

SELECT COUNT(*) FROM events LIMIT 5;

SELECT COUNT(*) FROM email_events LIMIT 5;
