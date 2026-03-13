/*Instruction:
First, download the Hospital Data.csv file and import it into SQL. Then, solve the given
queries to complete the 30-Day Micro Course and earn your certificate. Once all
queries are solved, copy the results, paste them into a Word document, convert it to a
PDF, and upload the PDF using the Google Form link provided in the video description*/

--Create Hospital Database
CREATE TABLE Hospital_Records(
 Hospital_Name VARCHAR(255),
 Location VARCHAR(255),
 Department VARCHAR(255),
 Doctors_Count INT,
 Patients_Count INT,
 Admission_Date DATE,
 Discharge_Date DATE,
 Medical_Expenses DECIMAL(10,2)
 
);

SELECT*FROM Hospital_Records;
-- /c Hospital_Records;

copy Hospital_Records(Hospital_Name, Location, Department, Doctors_Count, Patients_Count, Admission_Date, Discharge_Date, Medical_Expenses)
FROM 'E:/Hospital_Data(1).csv'
DELIMITER ','
CSV HEADER;


/*1. Total Number of Patients
     o Write an SQL query to find the total number of patients across all hospitals.*/
	 SELECT SUM("Patients Count") AS Total_Patients
     FROM Hospital_Data;

/*2. Average Number of Doctors per Hospital
o Retrieve the average count of doctors available in each hospital*/	
     SELECT Hospital_Name, AVG(Doctors_Count) AS Average_Doctors
     FROM Hospital_Records
     GROUP BY Hospital_Name;
/*3. Top 3 Departments with the Highest Number of Patients
o Find the top 3 hospital departments that have the highest number of patients.*/
     SELECT Department, SUM(Patients_Count) AS Total_Patients
     FROM Hospital_Records
     GROUP BY Department
     ORDER BY Total_Patients DESC
     LIMIT 3;

/*4. Hospital with the Maximum Medical Expenses
o Identify the hospital that recorded the highest medical expenses.*/
     SELECT Hospital_Name, SUM(Medical_Expenses) AS Total_Expenses
     FROM Hospital_Records
     GROUP BY Hospital_Name
     ORDER BY Total_Expenses DESC
     LIMIT 1;

/*5. Daily Average Medical Expenses
o Calculate the average medical expenses per day for each hospital.*/
     SELECT Hospital_Name, 
       SUM(Medical_Expenses) / SUM(DATEDIFF(Discharge_Date, Admission_Date) + 1) AS Average_Daily_Expense
      FROM Hospital_Records
      GROUP BY Hospital_Name
      ORDER BY Average_Daily_Expense DESC;

/*6. Longest Hospital Stay
o Find the patient with the longest stay by calculating the difference between
Discharge Date and Admission Date*/
     SELECT *, DATEDIFF(Discharge_Date, Admission_Date) AS Stay_Duration
     FROM Hospital_Records
     ORDER BY Stay_Duration DESC
     LIMIT 1;
/*7. Total Patients Treated Per City
o Count the total number of patients treated in each city.	 */

     SELECT Location, SUM(Patients_Count) AS Total_Patients
     FROM Hospital_Records
     GROUP BY Location
     ORDER BY Total_Patients DESC;

/*8. Average Length of Stay Per Department
o Calculate the average number of days patients spend in each department*/	
     SELECT Department, 
       AVG(DATEDIFF(Discharge_Date, Admission_Date)) AS Avg_Stay_Days
     FROM Hospital_Records
     GROUP BY Department
     ORDER BY Avg_Stay_Days DESC;
	 
/*9. Identify the Department with the Lowest Number of Patients
o Find the department with the least number of patients*/
      SELECT Department, SUM(Patients_Count) AS Total_Patients
      FROM Hospital_Records
     GROUP BY Department
     ORDER BY Total_Patients ASC
     LIMIT 1;

/*10. Monthly Medical Expenses Report
• Group the data by month and calculate the total medical expenses for each month.	*/
     SELECT DATE_FORMAT(Admission_Date, '%Y-%m') AS Month, 
       SUM(Medical_Expenses) AS Total_Expenses
     FROM Hospital_Records
    GROUP BY Month
    ORDER BY Month;



















	 