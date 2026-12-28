create database superstore_sales_db;

use superstore_sales_db;

select * from Superstore_Cleaned;

--1. Overall Business KPIs:


Select
	Count(DISTINCT[Order_ID]) As Total_Orders,
	Round(Sum(Sales),2) As Total_Sales,
	Round(Avg(Cast([Shipping_Days] AS Float)),1) As Avg_shipping_days
	from Superstore_Cleaned;



--2: Category-wise Sales aur Revenue Share (%)

Select
	category,
	Count(DISTINCT[Order_ID]) As Total_Orders,
	Round(Sum(Sales),2) AS Category_sales,
	Round(Sum(Sales) * 100.0 / (Select Sum(Sales) From Superstore_Cleaned),2) As Revenue_sahre_pct
	from Superstore_Cleaned
	Group by Category
	order by Category_sales DESC;


--3: Year-wise Sales Growth

Select
	[Order_year],
	Count(DISTINCT [Order_ID]) AS Yearly_orders,
	Round (Sum(Sales),2) As Yearly_Sales
From Superstore_Cleaned
Group by [Order_Year]
Order by [Order_Year]


--Top 5 Customers (CTE + Window Function)

With Customer_Sales AS(
	Select
		[Customer_Name],
		Segment,
		Count(Distinct[Order_Id]) As Order_count,
		Round(Sum(Sales),2) As Total_Spent,
		DENSE_RANK() Over (Order By Sum(Sales) DESC) As Customer_Rank
	From Superstore_Cleaned
	Group By [Customer_Name], Segment
	)
	Select * From Customer_Sales
	where Customer_Rank < = 5;



--5: Region-wise Sales aur Average Delivery Days

Select
	Region,
	Round(Sum(Sales),2) As Region_Sales,
	Round(Avg(Cast([Shipping_Days] As Float)),1) As Avg_Delivers_Days
From Superstore_Cleaned
Group By Region
Order By Region_Sales Desc