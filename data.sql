-- 1️⃣ Create and use the database
CREATE DATABASE IF NOT EXISTS job_portal;
USE job_portal;

-- 2️⃣ Drop existing tables (optional)
DROP TABLE IF EXISTS applications;
DROP TABLE IF EXISTS jobs;
DROP TABLE IF EXISTS users;
DROP TABLE IF EXISTS companies;

-- 3️⃣ USERS table
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('job_seeker', 'employer', 'admin') DEFAULT 'job_seeker',
    phone_number VARCHAR(15),
    location VARCHAR(100),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 4️⃣ COMPANIES table
CREATE TABLE companies (
    company_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    website VARCHAR(255),
    description TEXT,
    location VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 5️⃣ JOBS table
CREATE TABLE jobs (
    job_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    company VARCHAR(255) NOT NULL,
    location VARCHAR(255),
    description TEXT,
    posted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 6️⃣ APPLICATIONS table
CREATE TABLE applications (
    app_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    job_id INT NOT NULL,
    cover_letter TEXT,
    applied_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (job_id) REFERENCES jobs(job_id) ON DELETE CASCADE
);

-- 7️⃣ Insert USERS
INSERT INTO users (full_name, email, password, role, phone_number, location) VALUES
('Rohit Sharma', 'rohit@example.com', 'hashedpassword1', 'job_seeker', '9876543210', 'Mumbai'),
('Sneha Patel', 'sneha@example.com', 'hashedpassword2', 'employer', '9123456789', 'Bangalore'),
('Ananya Iyer', 'ananya@example.com', 'hashedpassword3', 'job_seeker', '9234567890', 'Chennai'),
('Vikram Singh', 'vikram@example.com', 'hashedpassword4', 'employer', '9998887777', 'Hyderabad'),
('Admin User', 'admin@example.com', 'hashedpassword5', 'admin', NULL, 'Delhi');

-- 8️⃣ Insert JOBS (more variety)
INSERT INTO jobs (title, company, location, description) VALUES
('Java Developer', 'Infosys', 'Bangalore', 'Backend development using Spring Boot, Hibernate, and MySQL.'),
('Frontend Developer', 'TCS', 'Chennai', 'React/Angular developer with REST API integration experience.'),
('Full Stack Engineer', 'Wipro', 'Hyderabad', 'End-to-end development using Spring Boot + React.'),
('Python Developer', 'Cognizant', 'Pune', 'Django developer with data handling and automation experience.'),
('DevOps Engineer', 'HCL', 'Noida', 'CI/CD, Docker, Kubernetes, and Jenkins expert.'),
('UI/UX Designer', 'Zoho', 'Chennai', 'Creative designer experienced in Figma, Adobe XD, and user research.'),
('Data Analyst', 'Accenture', 'Gurgaon', 'SQL, Power BI, and data visualization skills required.'),
('Mobile App Developer', 'Tech Mahindra', 'Bangalore', 'Android/iOS app developer with Flutter experience.');

-- 9️⃣ Insert APPLICATIONS
INSERT INTO applications (user_id, job_id, cover_letter) VALUES
(1, 1, 'Experienced Java developer eager to contribute to Infosys projects.'),
(3, 2, 'Frontend developer with 1 year of React and UI design experience.'),
(1, 3, 'Full stack skills with Spring Boot and React expertise.'),
(3, 6, 'UI/UX enthusiast with hands-on experience in Figma.'),
(1, 7, 'Strong SQL and analytical skills suitable for data analysis roles.');
