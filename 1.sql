Model thoughts: 

Here are some basic SQL queries with questions based on your project_db table, focusing on fundamental commands like SELECT, WHERE, DISTINCT, ORDER BY, LIMIT, and simple aggregations. 

     

1. Select All Records 

 

Question: Display all columns and rows from the project_db table. 

 

SELECT * 

FROM students; 

 

2. Select Specific Columns 

 

Question: Show only each student's ID, name, class, and city. 

 

SELECT 

    StudentID, 

    StudentName, 

    Class, 

    City 

FROM students; 

 

3. Get Unique Values (DISTINCT) 

 

Question: List all the unique cities where students live. 

 

SELECT DISTINCT City 

FROM students; 

 

4. Filter by Text (WHERE) 

 

Question: Find all students who live in Warangal. 

 

SELECT 

    StudentID, 

  StudentName, 

    Class, 

    Section 

FROM students 

WHERE City = 'Warangal'; 

5. Filter by Number Comparison (WHERE) 

 

Question: List all students who are in Class 10 or higher. 

 

SELECT 

    StudentID, 

    StudentName, 

    Age, 

    Class 

FROM students 

WHERE Class >= 10; 

6. Filter with Multiple Conditions (AND) 

 

Question: Find all Female students in Class 12. 

 

SELECT 

    StudentID, 

    StudentName, 

    Section, 

    City 

FROM students 

WHERE Gender = 'Female' 

  AND Class = 12; 

7. Filter with OR 

 

Question: List all students who are from either Guntur or Tirupati. 

 

SELECT 

    StudentID, 

    StudentName, 

    City 

FROM students 

WHERE City = 'Guntur' 

   OR City = 'Tirupati'; 

8. Sort Results (ORDER BY) 

 

Question: Show all students ordered by Age from youngest to oldest. 

 

SELECT 

    StudentID, 

    StudentName, 

    Age, 

    Class 

FROM students 

ORDER BY Age ASC; 

9. Limit Results (LIMIT) 

 

Question: Display only the first 10 students from the table. 

 

SELECT 

    StudentID, 

    StudentName, 

    Class, 

    City 

FROM students 

LIMIT 10; 

10. Basic Counting (COUNT) 

 

Question: How many total students are in the table? 

 

SELECT COUNT(*) AS TotalStudents 

FROM students; 

 

 

 

 

11. Calculate Mean (AVG) 

 

Question: What is the overall average exam percentage across all students in the AcademicPerformance table? 

 

SELECT AVG(ExamPercentage) AS AverageExamScore 

FROM AcademicPerformance; 

 

12. Compute Sum (SUM) 

 

Question: What is the grand total of fees gathered in the FeeDetails relation? 

 

SELECT SUM(FeesPaid) AS TotalFeesCollected 

FROM FeeDetails; 

 

 

Groupby 

Having 

Order by 

Sum and avg combine 

Group by & having 

Sum & having 