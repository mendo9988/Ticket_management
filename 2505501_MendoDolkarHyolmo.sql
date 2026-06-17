-- database creation
CREATE DATABASE IF NOT EXISTS final;
USE final;


-- required table creation
CREATE TABLE IF NOT EXISTS user (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100), NOT NULL,
    email VARCHAR(100), NOT NULL,
    created_at DATETIME
);
CREATE TABLE IF NOT EXISTS tickets (
    ticket_id INT PRIMARY KEY AUTO_INCREMENT,
    user_id INT,
    email VARCHAR(100) NOT NULL,
    issue_type VARCHAR(50) NOT NULL,
    priority ENUM('Low', 'Medium', 'High', 'Critical') DEFAULT 'Medium',
    subject VARCHAR(200) NOT NULL,
    description TEXT NOT NULL,
    status ENUM('Open', 'In Progress', 'Resolved', 'Closed') DEFAULT 'Open',
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    modified_at DATETIME DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    FOREIGN KEY (user_id) REFERENCES user(user_id)
);

-- insert into table
INSERT INTO USER(name, email) VALUES ('XYZ', 'xyz@gmail.com'),
('Hari Bhatt', 'hari@gmail.com'),
('Sita Thakuri', 'sitasita@gmail.com'),
('Rita Rai', 'rita34@gmail.com')
;
INSERT INTO TICKETS (user_id, email, issue_type, priority, subject, description) VALUES
(1, 'xyz@gmail.com', 'Technical', 'Low', 'Wifi', 'wifi does not work'),
(3, 'sitasita@gmail.com', 'Account', 'High', 'Money Transfer', 'Money did not transfer properly'),
(4, 'rita34@gmail.com', 'Account', 'High', 'Problem', 'Not good');