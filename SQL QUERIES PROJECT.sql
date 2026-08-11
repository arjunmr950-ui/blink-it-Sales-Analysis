SELECT * FROM [BlinkIT Grocery Data]


--DATA CLEANING
UPDATE [BlinkIT Grocery Data]
SET Item_Fat_Content = 
    CASE 
        WHEN Item_Fat_Content IN ('LF', 'low fat') THEN 'Low Fat'
        WHEN Item_Fat_Content = 'reg' THEN 'Regular'
        ELSE Item_Fat_Content
    END;

--CHECKING THE COLUMN IS CLEANED OR NOT
SELECT DISTINCT Item_Fat_Content FROM [BlinkIT Grocery Data];

--KPI's
--TOTAL SALES
SELECT SUM (Total_Sales) AS Total_Revenue FROM [BlinkIT Grocery Data]

--TOTAL SALES BY MILLION AND REDUCING THE DECIMAL POINTS
SELECT CAST(SUM(Total_Sales) / 1000000.0 AS decimal(10,2)) AS TOTAL_SALES_MILLION FROM [BlinkIT Grocery Data]

--AVERAGE SALES
SELECT CAST(AVG (Total_Sales) AS INT) AS AVG_SALES FROM [BlinkIT Grocery Data]

--NO OF ITEM

--AVG RATING
SELECT CAST(AVG(Rating) AS DECIMAL(10,1)) AS AVG_RATING FROM [BlinkIT Grocery Data]

--TOTAL SALES BY FAT CONTENT
SELECT Item_Fat_Content, CAST(SUM(Total_Sales) AS DECIMAL (10,2)) AS TOTAL_SALES_BY_FAT_CONTENT
FROM [BlinkIT Grocery Data]
GROUP BY Item_Fat_Content

--TOTAL SALES BY ITEM TYPE
SELECT Item_Type, CAST(SUM(Total_Sales) AS DECIMAL (10,2)) AS TOTAL_SALES
FROM [BlinkIT Grocery Data]
GROUP BY Item_Type
ORDER BY TOTAL_SALES DESC

--FAT CONTENT BY OUTLET FOR TOTAL SALES
SELECT Outlet_Location_Type, 
       ISNULL([Low Fat], 0) AS Low_Fat, 
       ISNULL([Regular], 0) AS Regular
FROM 
(
    SELECT Outlet_Location_Type, Item_Fat_Content, 
           CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
    FROM [BlinkIT Grocery Data]
    GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SOURCE_TABLE
PIVOT 
(
    SUM(Total_Sales) 
    FOR Item_Fat_Content IN ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;

--TOTAL SALES BY OUTLET ESTABLISHMENT
SELECT Outlet_Establishment_Year, CAST(SUM(Total_Sales) AS DECIMAL (10,2)) AS TOTAL_SALES
FROM [BlinkIT Grocery Data]
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year

--PERCENTAGE OF SALES BY OUTLET SIZE
SELECT Outlet_Size,  
       CAST(SUM(Total_Sales) AS DECIMAL (10,2)) AS TOTAL_SALES,
       CAST((SUM(Total_Sales) * 100.0/ SUM(SUM(Total_Sales)) OVER()) AS DECIMAL (10,2)) AS SALES_PERCENTAGE
FROM [BlinkIT Grocery Data]
GROUP BY Outlet_Size
ORDER BY TOTAL_SALES DESC

--SALES BY OUTLET LOACTION
SELECT Outlet_Location_Type,
    CAST(SUM(Total_Sales) AS DECIMAL (10,2)) AS TOTAL_SALES
FROM [BlinkIT Grocery Data]
GROUP BY Outlet_Location_Type
ORDER BY TOTAL_SALES DESC

--ALL METRICS BY OUTLET TYPE
SELECT Outlet_Type, 
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
		CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Avg_Sales,
		COUNT(*) AS No_Of_Items,
		CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating,
		CAST(AVG(Item_Visibility) AS DECIMAL(10,2)) AS Item_Visibility
FROM [BlinkIT Grocery Data]
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC


