use cuonglm;
CREATE VIEW Department_Revenue_View AS
SELECT 
    d.Dept_Name AS Department,
    COUNT(DISTINCT i.Patient_ID) AS Total_Patients,
    SUM(i.Amount) AS Total_Revenue
FROM Departments d
JOIN Invoices i ON d.Dept_ID = i.Dept_ID
GROUP BY d.Dept_Name;

SELECT * FROM Department_Revenue_View;

UPDATE Department_Revenue_View
SET Total_Revenue = 2000
WHERE Department = 'Nội';
