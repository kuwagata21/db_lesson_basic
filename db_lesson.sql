-- Q1
CREATE TABLE departments (
    department_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(20) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);
-- Q2
ALTER TABLE people ADD department_id INT UNSIGNED AFTER email;
-- Q3
INSERT INTO departments (name) VALUES
    ('営業'),
    ('開発'),
    ('経理'),
    ('人事'),
    ('情報システム');
-- Q4
UPDATE people SET department_id = 1 WHERE person_id = 1;
UPDATE people SET department_id = 2 WHERE person_id = 2;
UPDATE people SET department_id = 1 WHERE person_id = 3;
UPDATE people SET department_id = 4 WHERE person_id = 4;
UPDATE people SET department_id = 5 WHERE person_id = 6;
-- Q5
SELECT name, age FROM people WHERE gender = 1 ORDER BY age DESC;
-- Q7
SELECT name FROM people
WHERE (gender = 2 AND age BETWEEN 20 AND 29)
   OR (gender = 1 AND age BETWEEN 40 AND 49);
-- Q8
SELECT p.name, p.age
FROM people p
JOIN departments d ON p.department_id = d.department_id
WHERE d.name = '営業'
ORDER BY p.age ASC;
-- Q9
SELECT AVG(p.age) AS average_age
FROM people p
JOIN departments d ON p.department_id = d.department_id
WHERE d.name = '開発' AND p.gender = 2;
-- Q10
SELECT p.name, d.name AS department_name, r.content
FROM people p
JOIN departments d ON p.department_id = d.department_id
JOIN reports r ON p.person_id = r.person_id;
-- Q11
SELECT p.name
FROM people p
LEFT JOIN reports r ON p.person_id = r.person_id
WHERE r.report_id IS NULL;