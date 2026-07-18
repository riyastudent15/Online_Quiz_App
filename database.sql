CREATE DATABASE IF NOT EXISTS tech_quiz_db;
USE tech_quiz_db;

CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS questions (
    id INT AUTO_INCREMENT PRIMARY KEY,
    subject VARCHAR(50) NOT NULL DEFAULT 'General',
    question_text TEXT NOT NULL,
    option_a VARCHAR(255) NOT NULL,
    option_b VARCHAR(255) NOT NULL,
    option_c VARCHAR(255) NOT NULL,
    option_d VARCHAR(255) NOT NULL,
    correct_option CHAR(1) NOT NULL
);

CREATE TABLE IF NOT EXISTS scores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    score INT NOT NULL,
    total_questions INT NOT NULL,
    date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- Insert sample questions
INSERT INTO questions (subject, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
('HTML', 'What does HTML stand for?', 'Hyper Text Preprocessor', 'Hyper Text Markup Language', 'Hyper Text Multiple Language', 'Hyper Tool Multi Language', 'B'),
('CSS', 'What does CSS stand for?', 'Cascading Style Sheet', 'Computer Style Sheet', 'Colorful Style Sheet', 'Common Style Sheet', 'A'),
('JavaScript', 'Which of the following is a JavaScript framework?', 'Django', 'Laravel', 'React', 'Flask', 'C'),
('PHP', 'What does PHP stand for?', 'Personal Home Page', 'Private Home Page', 'PHP: Hypertext Preprocessor', 'Public Hypertext Preprocessor', 'C'),
('MySQL', 'Which SQL statement is used to extract data from a database?', 'EXTRACT', 'GET', 'OPEN', 'SELECT', 'D'),
('General', 'What does API stand for?', 'Application Programming Interface', 'Application Program Interface', 'Apple Programming Interface', 'Application Process Integration', 'A'),
('CSS', 'Which language is used for styling web pages?', 'HTML', 'JQuery', 'CSS', 'XML', 'C'),
('MySQL', 'Which is not a relational database?', 'MySQL', 'PostgreSQL', 'MongoDB', 'Oracle', 'C'),
('PHP', 'In PHP, variables start with which symbol?', '&', '$', '#', '@', 'B'),
('JavaScript', 'What is the correct syntax for referring to an external script called "app.js"?', '<script href="app.js">', '<script name="app.js">', '<script src="app.js">', '<script file="app.js">', 'C'),
('HTML', 'Which HTML tag is used to define an internal style sheet?', '<style>', '<script>', '<css>', '<link>', 'A'),
('HTML', 'Choose the correct HTML element for the largest heading:', '<head>', '<h6>', '<heading>', '<h1>', 'D'),
('CSS', 'Which CSS property controls the text size?', 'font-style', 'text-size', 'font-size', 'text-style', 'C'),
('CSS', 'How do you select an element with id "demo"?', '.demo', '#demo', '*demo', 'demo', 'B'),
('JavaScript', 'Inside which HTML element do we put the JavaScript?', '<js>', '<script>', '<javascript>', '<scripting>', 'B'),
('JavaScript', 'How do you create a function in JavaScript?', 'function:myFunction()', 'function = myFunction()', 'function myFunction()', 'def myFunction()', 'C'),
('PHP', 'How do you write "Hello World" in PHP?', 'echo "Hello World";', 'document.write("Hello World");', '"Hello World";', 'console.log("Hello World");', 'A'),
('PHP', 'Which superglobal variable is used to collect form data after submitting an HTML form with method="post"?', '$_GET', '$_POST', '$_REQUEST', 'Both B and C', 'D'),
('MySQL', 'Which SQL statement is used to update data in a database?', 'MODIFY', 'SAVE', 'UPDATE', 'CHANGE', 'C'),
('MySQL', 'Which SQL statement is used to insert new data in a database?', 'INSERT INTO', 'ADD NEW', 'INSERT NEW', 'ADD RECORD', 'A'),
('Java', 'Which method is the entry point for any Java program?', 'start()', 'main()', 'init()', 'run()', 'B'),
('Java', 'Which keyword is used to create a class in Java?', 'class', 'Class', 'define', 'struct', 'A'),
('DBMS', 'What does DBMS stand for?', 'Database Management System', 'Data Business Management System', 'Document Building Management System', 'Database Manipulation System', 'A'),
('DBMS', 'Which of the following is not a type of database model?', 'Relational', 'Hierarchical', 'Network', 'Circular', 'D');
