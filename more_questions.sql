USE tech_quiz_db;

-- Delete existing sample questions to ensure exactly 10 fresh questions per subject without duplicates
DELETE FROM questions;

-- Insert 10 HTML Questions
INSERT INTO questions (subject, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
('HTML', 'What does HTML stand for?', 'Hyper Text Preprocessor', 'Hyper Text Markup Language', 'Hyper Text Multiple Language', 'Hyper Tool Multi Language', 'B'),
('HTML', 'Which HTML tag is used to define an internal style sheet?', '<style>', '<script>', '<css>', '<link>', 'A'),
('HTML', 'Choose the correct HTML element for the largest heading:', '<head>', '<h6>', '<heading>', '<h1>', 'D'),
('HTML', 'What is the correct HTML element for inserting a line break?', '<break>', '<lb>', '<br>', '<b>', 'C'),
('HTML', 'Which character is used to indicate an end tag?', '*', '/', '<', '^', 'B'),
('HTML', 'How can you make a numbered list?', '<ol>', '<ul>', '<list>', '<dl>', 'A'),
('HTML', 'How can you make a bulleted list?', '<list>', '<nl>', '<ul>', '<ol>', 'C'),
('HTML', 'What is the correct HTML for adding a background color?', '<body bg="yellow">', '<background>yellow</background>', '<body style="background-color:yellow;">', '<body color="yellow">', 'C'),
('HTML', 'Choose the correct HTML element to define important text:', '<strong>', '<b>', '<important>', '<i>', 'A'),
('HTML', 'Which HTML element defines the title of a document?', '<meta>', '<title>', '<head>', '<body>', 'B');

-- Insert 10 CSS Questions
INSERT INTO questions (subject, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
('CSS', 'What does CSS stand for?', 'Cascading Style Sheet', 'Computer Style Sheet', 'Colorful Style Sheet', 'Common Style Sheet', 'A'),
('CSS', 'Which CSS property controls the text size?', 'font-style', 'text-size', 'font-size', 'text-style', 'C'),
('CSS', 'How do you select an element with id "demo"?', '.demo', '#demo', '*demo', 'demo', 'B'),
('CSS', 'How do you select elements with class name "test"?', '#test', '.test', '*test', 'test', 'B'),
('CSS', 'Which property is used to change the background color?', 'color', 'bgcolor', 'background-color', 'bg-color', 'C'),
('CSS', 'Which CSS property is used to change the text color of an element?', 'fgcolor', 'color', 'text-color', 'font-color', 'B'),
('CSS', 'Which property is used to change the font of an element?', 'font-family', 'font-weight', 'font-style', 'font-size', 'A'),
('CSS', 'How do you make the text bold?', 'font:bold;', 'style:bold;', 'font-weight:bold;', 'text-align:bold;', 'C'),
('CSS', 'How do you display hyperlinks without an underline?', 'a {text-decoration:none;}', 'a {underline:none;}', 'a {decoration:no-underline;}', 'a {text-decoration:no-underline;}', 'A'),
('CSS', 'Which property is used to change the left margin of an element?', 'padding-left', 'margin-left', 'indent', 'left-margin', 'B');

-- Insert 10 JavaScript Questions
INSERT INTO questions (subject, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
('JavaScript', 'Inside which HTML element do we put the JavaScript?', '<js>', '<script>', '<javascript>', '<scripting>', 'B'),
('JavaScript', 'How do you create a function in JavaScript?', 'function:myFunction()', 'function = myFunction()', 'function myFunction()', 'def myFunction()', 'C'),
('JavaScript', 'How do you write "Hello World" in an alert box?', 'alert("Hello World");', 'msg("Hello World");', 'msgBox("Hello World");', 'alertBox("Hello World");', 'A'),
('JavaScript', 'How to write an IF statement in JavaScript?', 'if i = 5', 'if i == 5 then', 'if (i == 5)', 'if i = 5 then', 'C'),
('JavaScript', 'How does a WHILE loop start?', 'while i = 1 to 10', 'while (i <= 10; i++)', 'while (i <= 10)', 'while (i=0; i<10; i++)', 'C'),
('JavaScript', 'How does a FOR loop start?', 'for (i <= 5; i++)', 'for i = 1 to 5', 'for (i = 0; i <= 5; i++)', 'for (i = 0; i <= 5)', 'C'),
('JavaScript', 'How can you add a comment in a JavaScript?', '<!--This is a comment-->', '//This is a comment', '"This is a comment"', '#This is a comment', 'B'),
('JavaScript', 'What is the correct way to write a JavaScript array?', 'var colors = "red", "green", "blue"', 'var colors = ["red", "green", "blue"]', 'var colors = (1:"red", 2:"green", 3:"blue")', 'var colors = 1 = ("red"), 2 = ("green"), 3 = ("blue")', 'B'),
('JavaScript', 'How do you round the number 7.25, to the nearest integer?', 'round(7.25)', 'Math.round(7.25)', 'rnd(7.25)', 'Math.rnd(7.25)', 'B'),
('JavaScript', 'Which operator is used to assign a value to a variable?', '*', '-', '=', 'x', 'C');

-- Insert 10 PHP Questions
INSERT INTO questions (subject, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
('PHP', 'What does PHP stand for?', 'Personal Home Page', 'Private Home Page', 'PHP: Hypertext Preprocessor', 'Public Hypertext Preprocessor', 'C'),
('PHP', 'How do you write "Hello World" in PHP?', 'echo "Hello World";', 'document.write("Hello World");', '"Hello World";', 'console.log("Hello World");', 'A'),
('PHP', 'In PHP, variables start with which symbol?', '&', '$', '#', '@', 'B'),
('PHP', 'Which superglobal variable is used to collect form data after submitting an HTML form with method="post"?', '$_GET', '$_POST', '$_REQUEST', 'Both B and C', 'D'),
('PHP', 'PHP server scripts are surrounded by delimiters, which?', '<?php>...</?>', '<?php ... ?>', '<script>...</script>', '<&>...</&>', 'B'),
('PHP', 'How do you end a PHP statement?', '.', ';', '</php>', ':', 'B'),
('PHP', 'How do you get information from a form that is submitted using the "get" method?', '$_GET[];', 'Request.QueryString;', 'Request.Form;', '$_POST[];', 'A'),
('PHP', 'What is the correct way to include the file "time.inc" ?', '<!-- include file="time.inc" -->', '<?php include "time.inc"; ?>', '<% include file="time.inc" %>', '<?php require_file("time.inc"); ?>', 'B'),
('PHP', 'What is the correct way to create a function in PHP?', 'create myFunction()', 'function myFunction()', 'new_function myFunction()', 'def myFunction()', 'B'),
('PHP', 'What is a correct way to add a comment in PHP?', '<!-- comment -->', '*\ comment \*', '/* comment */', '<comment>', 'C');

-- Insert 10 MySQL Questions
INSERT INTO questions (subject, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
('MySQL', 'Which SQL statement is used to extract data from a database?', 'EXTRACT', 'GET', 'OPEN', 'SELECT', 'D'),
('MySQL', 'Which SQL statement is used to update data in a database?', 'MODIFY', 'SAVE', 'UPDATE', 'CHANGE', 'C'),
('MySQL', 'Which SQL statement is used to insert new data in a database?', 'INSERT INTO', 'ADD NEW', 'INSERT NEW', 'ADD RECORD', 'A'),
('MySQL', 'Which SQL statement is used to delete data from a database?', 'REMOVE', 'COLLAPSE', 'DELETE', 'CLEAR', 'C'),
('MySQL', 'With SQL, how do you select all the columns from a table named "Persons"?', 'SELECT Persons', 'SELECT *.Persons', 'SELECT * FROM Persons', 'SELECT [all] FROM Persons', 'C'),
('MySQL', 'With SQL, how do you select a column named "FirstName" from a table named "Persons"?', 'EXTRACT FirstName FROM Persons', 'SELECT Persons.FirstName', 'SELECT FirstName FROM Persons', 'GET FirstName FROM Persons', 'C'),
('MySQL', 'With SQL, how do you select all the records from a table named "Persons" where the value of the column "FirstName" is "Peter"?', 'SELECT * FROM Persons WHERE FirstName=''Peter''', 'SELECT * FROM Persons WHERE FirstName<>''Peter''', 'SELECT [all] FROM Persons WHERE FirstName LIKE ''Peter''', 'SELECT [all] FROM Persons WHERE FirstName=''Peter''', 'A'),
('MySQL', 'With SQL, how do you select all the records from a table named "Persons" where the value of the column "FirstName" starts with an "a"?', 'SELECT * FROM Persons WHERE FirstName LIKE ''%a''', 'SELECT * FROM Persons WHERE FirstName LIKE ''a%''', 'SELECT * FROM Persons WHERE FirstName=''%a%''', 'SELECT * FROM Persons WHERE FirstName=''a''', 'B'),
('MySQL', 'The OR operator displays a record if ANY conditions listed are true. The AND operator displays a record if ALL of the conditions listed are true', 'False', 'True', 'Sometimes True', 'None of the above', 'B'),
('MySQL', 'Which SQL statement is used to return only different values?', 'SELECT DIFFERENT', 'SELECT UNIQUE', 'SELECT DISTINCT', 'SELECT RANDOM', 'C');

-- Insert 10 Java Questions
INSERT INTO questions (subject, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
('Java', 'Which method is the entry point for any Java program?', 'start()', 'main()', 'init()', 'run()', 'B'),
('Java', 'Which keyword is used to create a class in Java?', 'class', 'Class', 'define', 'struct', 'A'),
('Java', 'What is the size of int variable?', '8 bit', '16 bit', '32 bit', '64 bit', 'C'),
('Java', 'What is the default value of a boolean variable?', 'true', 'false', 'null', '0', 'B'),
('Java', 'Which of these cannot be used for a variable name in Java?', 'identifier & keyword', 'identifier', 'keyword', 'none of the mentioned', 'C'),
('Java', 'What is the extension of java code files?', '.js', '.txt', '.class', '.java', 'D'),
('Java', 'Which component is used to compile, debug and execute the java programs?', 'JRE', 'JIT', 'JDK', 'JVM', 'C'),
('Java', 'Which of these is not a Java keyword?', 'switch', 'while', 'String', 'do', 'C'),
('Java', 'Which environment variable is used to set the java path?', 'MAVEN_PATH', 'JavaPATH', 'JAVA', 'JAVA_HOME', 'D'),
('Java', 'Which of the following is not an OOPS concept in Java?', 'Polymorphism', 'Inheritance', 'Compilation', 'Encapsulation', 'C');

-- Insert 10 DBMS Questions
INSERT INTO questions (subject, question_text, option_a, option_b, option_c, option_d, correct_option) VALUES
('DBMS', 'What does DBMS stand for?', 'Database Management System', 'Data Business Management System', 'Document Building Management System', 'Database Manipulation System', 'A'),
('DBMS', 'Which of the following is not a type of database model?', 'Relational', 'Hierarchical', 'Network', 'Circular', 'D'),
('DBMS', 'What is a primary key?', 'A key that uniquely identifies each record in a table', 'A key that allows duplicates', 'A key that is not mandatory', 'A key used for indexing only', 'A'),
('DBMS', 'What is a foreign key?', 'A key that uniquely identifies a record', 'A key that references the primary key of another table', 'A key that restricts NULL values', 'A key used for sorting', 'B'),
('DBMS', 'Which command is used to remove a table from the database?', 'DELETE TABLE', 'DROP TABLE', 'REMOVE TABLE', 'TRUNCATE TABLE', 'B'),
('DBMS', 'What is normalization?', 'Adding redundant data', 'Process of organizing data to reduce redundancy', 'Increasing the table size', 'Merging multiple databases', 'B'),
('DBMS', 'ACID properties are a concept of?', 'Network Models', 'Hierarchical Models', 'Transaction Management', 'Data Warehousing', 'C'),
('DBMS', 'What does the "C" in ACID stand for?', 'Concurrency', 'Consistency', 'Control', 'Calculated', 'B'),
('DBMS', 'A view is a:', 'Physical table', 'Virtual table', 'Index', 'Primary Key', 'B'),
('DBMS', 'Which normal form resolves partial dependency?', '1NF', '2NF', '3NF', 'BCNF', 'B');
