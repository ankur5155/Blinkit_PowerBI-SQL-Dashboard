select * from [BlinkIT Grocery Data]


update [BlinkIT Grocery Data]
set Item_Fat_Content=
CASE
when Item_Fat_Content ='low fat' then 'Low Fat'
when Item_Fat_Content ='LF' then 'Low Fat'
when Item_Fat_Content = 'reg'then 'Regular'
else Item_Fat_Content
end ;
 select distinct (Item_Fat_Content) from [BlinkIT Grocery Data]

  select cast(sum(Total_Sales)/1000000 AS decimal (10,2))AS TOTAL
  from [BlinkIT Grocery Data]

  select cast (avg(Total_Sales) as decimal (10,0))as 'AVERAGE_SALES'
  from [BlinkIT Grocery Data]

 select count(*) AS 'Numb_of_sales'
from [BlinkIT Grocery Data]

select cast (avg (Rating) as decimal (10,2)) AS 'AVERG_RATING'
from [BlinkIT Grocery Data]


select Item_Fat_Content,
cast(sum(Total_Sales)/1000 AS decimal (10,2))AS TOTAL_Sales_thoushand,
cast (avg(Total_Sales) as decimal (10,0))as 'AVERAGE_SALES',
count(*) AS 'Numb_of_sales',
cast (avg (Rating) as decimal (10,2)) AS 'AVERG_RATING'
from [BlinkIT Grocery Data]
group by Item_Fat_Content 
order by TOTAL_Sales_thoushand DESC;



select  Item_Type,
cast(sum(Total_Sales)AS decimal (10,2))AS TOTAL_Sales,
cast (avg(Total_Sales) as decimal (10,0))as 'AVERAGE_SALES',
count(*) AS 'Numb_of_sales',
cast (avg (Rating) as decimal (10,2)) AS 'AVERG_RATING'
from [BlinkIT Grocery Data]
group by Item_Type 
order by TOTAL_Sales desc;


SELECT Outlet_Establishment_Year,
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM [BlinkIT Grocery Data]
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year


SELECT 
    Outlet_Size, 
    CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST((SUM(Total_Sales) * 100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) AS Sales_Percentage
FROM [BlinkIT Grocery Data]
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;

SELECT Outlet_Location_Type, 
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM [BlinkIT Grocery Data]
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC

SELECT Outlet_Type, 
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
CAST(AVG(Total_Sales) AS DECIMAL(10,0)) AS Avg_Sales,
COUNT(*) AS No_Of_Items,
CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM [BlinkIT Grocery Data]
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC


