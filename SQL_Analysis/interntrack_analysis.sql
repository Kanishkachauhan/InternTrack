
-- INTERNTRACK DATABASE SETUP

CREATE DATABASE IF NOT EXISTS interntrack_db;

USE interntrack_db;

-- Create table only if it does not already exist
CREATE TABLE IF NOT EXISTS survey_responses (
    student_id VARCHAR(20) NOT NULL PRIMARY KEY,
    study_year VARCHAR(20),
    branch VARCHAR(50),
    internship_applied VARCHAR(10),
    internship_platform VARCHAR(100),
    applications_count INT,
    tracking_method VARCHAR(100),
    deadline_missed VARCHAR(10),
    major_challenges VARCHAR(100),
    difficulty_level VARCHAR(30),
    platform_usefulness VARCHAR(30),
    preferred_features VARCHAR(100),
    expected_usage VARCHAR(30),
    open_ended_feedback TEXT
);

-- Correct existing student_id datatype
ALTER TABLE survey_responses
MODIFY student_id VARCHAR(20) NOT NULL;

-- Verify table structure
DESCRIBE survey_responses;

-- Verify current record count
SELECT student_id, COUNT(*) AS total
FROM survey_responses
GROUP BY student_id
HAVING COUNT(*) > 1;
SELECT COUNT(*)  From survey_responses where student_id IS NULL;
SELECT Count(*) as students,study_year  FROM survey_responses group by study_year;
SELECT  count(*),internship_applied FrOM survey_responses group by  internship_applied;
SELECT AVG(applications_count) from survey_responses;
SELECT major_challenges from survey_responses;
SELECT count(deadline_missed) from survey_responses;
SELECT 
    preferred_features,
    COUNT(*) AS total_students
FROM survey_responses
GROUP BY preferred_features;
SELECT 
    preferred_features,
    COUNT(*) AS total_students
FROM survey_responses
GROUP BY preferred_features limit 3;
SELECT COUNT(*) AS total_students
FROM survey_responses
WHERE preferred_features = 'Deadline Reminders';
SELECT AVG(applications_count) from survey_responses group by study_year;

