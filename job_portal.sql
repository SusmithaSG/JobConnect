-- 1️⃣ Create the database
CREATE DATABASE IF NOT EXISTS job_portal;
drop database job_portal;
USE job_portal;

-- 2️⃣ Drop existing tables (optional for re-runs)
DROP TABLE IF EXISTS applications;
DROP TABLE IF EXISTS jobs;
DROP TABLE IF EXISTS companies;
DROP TABLE IF EXISTS users;

-- 3️⃣ USERS table
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('job_seeker', 'employer', 'admin') DEFAULT 'job_seeker',
    phone_number VARCHAR(15),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4️⃣ COMPANIES table (optional, still useful for future scaling)
CREATE TABLE companies (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    website VARCHAR(255),
    description TEXT,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5️⃣ JOBS table (simplified)
CREATE TABLE jobs (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    company VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    description TEXT,
    posted_by INT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (posted_by) REFERENCES users(id) ON DELETE SET NULL
);

-- 6️⃣ APPLICATIONS table
CREATE TABLE applications (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    job_id INT NOT NULL,
    cover_letter TEXT,
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (job_id) REFERENCES jobs(id) ON DELETE CASCADE
);

-- 7️⃣ Insert sample USERS
INSERT INTO users (full_name, email, password, role, phone_number, location) VALUES
('Rohit Sharma', 'rohit@example.com', 'hashedpassword1', 'job_seeker', '9876543210', 'Mumbai'),
('Sneha Patel', 'sneha@example.com', 'hashedpassword2', 'employer', '9123456789', 'Bangalore'),
('Admin User', 'admin@example.com', 'hashedpassword3', 'admin', NULL, 'Chennai');

-- 8️⃣ Insert simplified JOBS
INSERT INTO jobs (title, company, location, description)
VALUES
('Java Developer', 'Infosys', 'Bangalore', 'Backend development role'),
('Frontend Developer', 'TCS', 'Chennai', 'React/Angular developer'),
('Full Stack Engineer', 'Wipro', 'Hyderabad', 'Spring Boot + React');

-- 9️⃣ Insert sample APPLICATIONS
INSERT INTO applications (user_id, job_id, cover_letter) VALUES
(1, 1, 'Experienced Java developer seeking backend opportunities.'),
(1, 2, 'Frontend enthusiast with strong React.js knowledge.');

-- 🔟 Verify
SELECT * FROM users;
SELECT * FROM jobs;
SELECT * FROM applications;