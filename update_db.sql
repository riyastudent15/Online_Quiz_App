USE tech_quiz_db;

-- Add the subject column if it doesn't exist
SET @dbname = DATABASE();
SET @tablename = 'questions';
SET @columnname = 'subject';
SET @preparedStatement = (SELECT IF(
  (
    SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS
    WHERE
      (table_name = @tablename)
      AND (table_schema = @dbname)
      AND (column_name = @columnname)
  ) > 0,
  "SELECT 1",
  CONCAT("ALTER TABLE ", @tablename, " ADD ", @columnname, " VARCHAR(50) NOT NULL DEFAULT 'General';")
));
PREPARE alterIfNotExists FROM @preparedStatement;
EXECUTE alterIfNotExists;
DEALLOCATE PREPARE alterIfNotExists;

-- Update existing sample questions to a category
UPDATE questions SET subject = 'HTML' WHERE question_text LIKE '%HTML%';
UPDATE questions SET subject = 'CSS' WHERE question_text LIKE '%CSS%' OR question_text LIKE '%styling%';
UPDATE questions SET subject = 'PHP' WHERE question_text LIKE '%PHP%';
UPDATE questions SET subject = 'MySQL' WHERE question_text LIKE '%SQL%' OR question_text LIKE '%database%';
UPDATE questions SET subject = 'JavaScript' WHERE question_text LIKE '%JavaScript%' OR question_text LIKE '%app.js%';

-- Insert new questions for specific subjects
INSERT INTO questions (subject, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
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
