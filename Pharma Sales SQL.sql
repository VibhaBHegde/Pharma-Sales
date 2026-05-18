CREATE DATABASE pharma_sales;
USE pharma_sales;

## Create Tables
CREATE TABLE sales_reps (
    Rep_ID VARCHAR(10) ,
    Rep_Name VARCHAR(50),
    Territory VARCHAR(30),
    Experience_Years INT,
    Monthly_Target INT
);

ALTER TABLE sales_reps 
ADD PRIMARY KEY (Rep_ID);

CREATE TABLE doctors (
    Doctor_ID VARCHAR(10),
    Doctor_Name VARCHAR(50),
    Specialty VARCHAR(30),
    City VARCHAR(30),
    Assigned_Rep VARCHAR(30)
);

ALTER TABLE doctors 
ADD FOREIGN KEY (Assigned_Rep)
REFERENCES sales_reps(Rep_ID);

ALTER TABLE doctors 
ADD PRIMARY KEY (Doctor_ID);


CREATE TABLE monthly_Sales (
    Sales_ID INT AUTO_INCREMENT PRIMARY KEY,
    Rep_ID VARCHAR(10),
    Month_name VARCHAR(7),
    Sales_Amount DECIMAL(12,2),
    Units_Sold INT,
    Achievement_Percentage DECIMAL(5,2),
    FOREIGN KEY (Rep_ID)
    REFERENCES sales_reps(Rep_ID)
);

CREATE TABLE call_activity (
    Call_ID VARCHAR(20) PRIMARY KEY,
    Rep_ID VARCHAR(10),
    Doctor_ID VARCHAR(10),
    Call_Date DATE,
    Call_Type VARCHAR(20),
    Duration_Minutes INT,

    FOREIGN KEY (Rep_ID)
    REFERENCES sales_reps(Rep_ID),

    FOREIGN KEY (Doctor_ID)
    REFERENCES doctors(Doctor_ID)
);

CREATE TABLE prescription_trends (
    Prescription_ID INT AUTO_INCREMENT PRIMARY KEY,
    Doctor_ID VARCHAR(10),
    Month_name VARCHAR(7),
    Product VARCHAR(50),
    Prescription_Count INT,
    Rx_Growth_Percentage DECIMAL(5,2),

    FOREIGN KEY (Doctor_ID)
    REFERENCES doctors(Doctor_ID)
);

DROP TABLE prescription_trends;

CREATE TABLE prescription_trends (
    Doctor_ID VARCHAR(10),
    Month_name VARCHAR(7),
    Product VARCHAR(50),
    Prescription_Count INT,
    Rx_Growth_Percentage DECIMAL(5,2),

    FOREIGN KEY (Doctor_ID)
    REFERENCES doctors(Doctor_ID)
);

DROP TABLE monthly_sales;

CREATE TABLE monthly_sales (
    Rep_ID VARCHAR(10),
    Month_name VARCHAR(7),
    Sales_Amount DECIMAL(12,2),
    Units_Sold INT,
    Achievement_Percentage DECIMAL(5,2),

    FOREIGN KEY (Rep_ID)
    REFERENCES sales_reps(Rep_ID)
);

Select COUNT(*) FROM prescription_Trends;

Select * FROM sales_reps;

# KPI 1 — Total Sales by Territory
SELECT s.Territory,
SUM(m.Sales_Amount) AS Total_sales
FROM sales_reps s
JOIN monthly_sales m
ON s.Rep_ID = m.Rep_ID
GROUP BY s.Territory
ORDER BY Total_sales DESC;

# KPI 2 — Top Performing Reps
SELECT Rep_ID, SUM(Sales_Amount) AS Total_sales
FROM monthly_sales 
GROUP BY Rep_ID
ORDER BY Total_sales DESC
LIMIT 10;

# KPI 3 — Target Achievement %
SELECT m.Rep_ID, ROUND(SUM(m.Sales_Amount)/MAX(s.Monthly_Target)*100, 2) AS Achievement_Percentage
FROM monthly_sales m
JOIN sales_reps s
ON m.Rep_ID = s.Rep_ID
GROUP BY m.Rep_ID;

# KPI 4 — Incentive Compensation Logic
SELECT Rep_ID, Achievement_Percentage,
CASE 
	WHEN Achievement_Percentage < 80 THEN 0
	WHEN Achievement_Percentage > 79 AND Achievement_Percentage < 101 THEN Sales_Amount*0.05
	ELSE Sales_Amount*0.1
	END AS Incentive    
FROM monthly_sales;

# KPI 5 — Call Productivity
SELECT Rep_ID, COUNT(Call_ID) AS Total_calls, AVG(Duration_Minutes) AS Avg_Call_Duration
FROM call_activity
GROUP BY Rep_ID;

# KPI 6 — Prescription Trend Analysis
SELECT Product, AVG(Rx_Growth_Percentage) AS Avg_Rx_Growth
FROM prescription_trends
GROUP BY Product;

# 



