------------------- Select EmployeeId and Full Name ----------------------------------------------------------------------------------------
Select EmpId,FullName FROM EmployeeDetails 
WHERE ManagerId = 986; 

------------------- Select Distinct Project ------------------------------------------------------------------------------------------------
Select DISTINCT Project FROM EmployeeSalary;

--------------------Select Count Project----------------------------------------------------------------------------------------------------
Select COUNT(*) AS EmployeeCount
FROM EmployeeSalary
WHERE Project = 'P1';

-------------------Select Maximum,Minimum And Average Salary-----------------------------------------------------------------------------
Select MAX(Salary) AS MaximumSalary,
       MIN(Salary) AS MinimumSalary,
       AVG(Salary) AS AverageSalary
FROM EmployeeSalary;

-------------------Select EmpLoyeeSalary between 9000 and 15000------------------------------------------------------------------------- 
Select EmpId 
FROM EmployeeSalary
WHERE Salary BETWEEN 9000 AND 15000;

------------------Select Employees Who Live In Tornato and with ManagerId 321-----------------------------------------------------------
Select *
FROM EmployeeDetails
WHERE City = 'Tornato'
AND ManagerId = 321;

------------------Select Employees who live in California and with ManagerId 321--------------------------------------------------------
Select *
FROM EmployeeDetails
WHERE City = 'California'
OR ManagerId = 321;

------------------Select Employees Work on Projects other than P1------------------------------------------------------------------------
Select *
FROM EmployeeSalary
WHERE Project <> 'P1';

-------------------Select EmpId Present In Either EmployeeDetails or EmployeeSalary-----------------------------------------------------
Select EmpId FROM EmployeeDetails
UNION
Select EmpId FROM EmployeeSalary;

-------------------Select Common Records Between Two Tables---------------------------------------------------------------------------
Select *
FROM EmployeeDetails d
INNER JOIN EmployeeSalary s
ON d.EmpID = s.EmpID;

------------------Select EmpId present in EmployeeDetails but not in EmployeeSalary----------------------------------------------------
Select EmpId 
FROM EmployeeDetails 
WHERE EmpId NOT IN (SELECT EmpId FROM EmployeeSalary);

--------------------Select Employee FullNames using Replace Command----------------------------------------------------------------- 
Select REPLACE(FullName, ' ', '-') AS FullName
FROM EmployeeDetails;

--------------------Select the Position of a given Characters in a Field------------------------------------------------------------
Select POSITION('Snow' IN 'John Snow') AS Position;

--------------------Select Query to display both EmpId and ManagerId---------------------------------------------------------------
Select CONCAT(EmpId, ' ' , ManagerId) AS EmpId_ManagerId
FROM EmployeeDetails;

--------------------Select First name(String before Space)From the FullName of EmpDetails---------------------------------------- 
Select SUBSTRING_INDEX(fullName, ' ', 1) AS  FirstName
FROM EmployeeDetails; 

--------------------Select Query to UpperCase the Name of the Employee and lowercase city values.---------------------------------
Select
   UPPER(fullName) AS EmployeeName,
   LOWER(City) AS City
   FROM EmployeeDetails; 

--------------------Select the Employees who are not working on any Project--------------------------------------------------------
SELECT ed.EmpId, ed.FullName
FROM EmployeeDetails ed
LEFT JOIN EmployeeSalary es
ON ed.EmpId = es.EmpId
WHERE es.Project IS NULL;

--------------------Select EmpNames having salary greater than or equal to 5000 and less than or equal to 10000------------------
Select ed.FullName
FROM EmployeeDetails ed
JOIN EmployeeSalary es
ON ed.EmpId = es.EmpId
WHERE es.Salary BETWEEN 5000 AND 10000; 

--------------------Select query to find the curreent date and time----------------------------------------------------------------
Select NOW();

--------------------Select query to find employees who join in the year 2020-------------------------------------------------------
Select *
FROM EmployeeDetails
WHERE YEAR(DateOfJoining) = 2020;

--------------------Select query to display the Employee Details even if salary record is not present for the employee-------------
Select ed.FullName, es.Salary
FROM EmployeeDetails ed
LEFT JOIN EmployeeSalary es
ON ed.EmpId = es.EmpId;
