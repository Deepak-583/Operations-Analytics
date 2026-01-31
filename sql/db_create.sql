CREATE DATABASE analytics_db;

USE analytics_db;

CREATE TABLE job_events (
    ds DATE,
    job_id INT,
    actor_id INT,
    event VARCHAR(50),
    language VARCHAR(50),
    time_spent INT,
    org VARCHAR(10)
);

CREATE TABLE users (
    user_id INT PRIMARY KEY,
    created_at TIMESTAMP,
    company_id INT,
    language VARCHAR(50),
    activated_at datetime,
    state VARCHAR(20)
);

CREATE TABLE email_events (
    user_id INT,
    occurred_at TIMESTAMP,
    action VARCHAR(50),
    user_type INT
);

CREATE TABLE events (
    user_id INT,
    occurred_at TIMESTAMP,
    event_type VARCHAR(50),
    event_name VARCHAR(50),
    location VARCHAR(100),
    device VARCHAR(100),
    user_type INT
);