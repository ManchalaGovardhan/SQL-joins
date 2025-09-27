-- Q-1 Find out top 10 countries' which have maximum A and D values.
select * from task34.country_ab t1 join task34.country_cd t2 on t1.Country=t2.Country order by A desc , B desc limit 0,10;
-- Q-2 Find out highest CL value for 2020 for every region. Also sort the result in descending order. Also display the CL values in descending order.
select t1.Region,max(t2.CL) as 'max' from task34.country_ab t1 join task34.country_cl t2 on t1.Country=t2.Country where t1.Edition=2020 group by  t1.Region order by max desc; 
--  Q-3 Find top-5 most sold products
select t1.Name,sum(t2.Quantity) from task34.products t1 join task34.sales1 t2  on t1.ProductID=t2.ProductID group by t1.Name order by sum(t2.Quantity) desc limit 5;
-- Q-4: Find sales man who sold most no of products.
select t1.LastName,sum(t2.ProductID) from task34.employees t1 join task34.sales1 t2 on t1.EmployeeID=t2.SalesPersonID group by t1.LastName order by sum(t2.ProductID) desc limit 1;
-- 5 Salesman names who have the most number of unique customers
SELECT 
    t1.LastName AS Salesman,
    COUNT(DISTINCT t3.CustomerID) AS Unique_Customers
FROM task34.employees t1
JOIN task34.sales1 t2 
    ON t1.EmployeeID = t2.SalesPersonID
JOIN task34.customers t3 
    ON t2.CustomerID = t3.CustomerID
GROUP BY t1.LastName
ORDER BY Unique_Customers DESC
LIMIT 5;
-- Q-6: Sales man who has generated most revenue. Show top 5.
select t1.LastName,sum(t3.price) from task34.employees t1 join task34.sales1 t2 on t1.EmployeeID=t2.SalesPersonID join task34.products t3 on t2.ProductID=t3.ProductID group by t1.LastName order by sum(t3.price) desc limit 1;
-- Q-7: List all customers who have made more than 10 purch ases.
select t1.LastName,count(t2.ProductID) from task34.customers t1 join task34.sales1 t2 on t1.CustomerID=t2.CustomerID group by t1.LastName having count(t2.ProductID)>=10  order by count(t2.ProductID);
-- Q-8 : List all salespeople who have made sales to more than 5 customers.
select t1.LastName,count(distinct(t2.CustomerID)) from task34.employees t1 join task34.sales1 t2 on t1.EmployeeID=t2.SalesPersonID group by t1.LastName having count(distinct(t2.CustomerID))>5 order by count(distinct(t2.CustomerID)) desc;
-- Q-9: List all pairs of customers who have made purchases with the same salesperson.
-- Q-9: List all pairs of customers who have made purchases with the same salesperson
SELECT 
    c1.CustomerID AS Customer1,
    c2.CustomerID AS Customer2,
    s1.SalesPersonID AS SalesmanID
FROM task34.sales1 s1
JOIN task34.sales1 s2
    ON s1.SalesPersonID = s2.SalesPersonID
   AND s1.CustomerID < s2.CustomerID  -- avoid duplicate & self-pairs
JOIN task34.customers c1
    ON s1.CustomerID = c1.CustomerID
JOIN task34.customers c2
    ON s2.CustomerID = c2.CustomerID
ORDER BY s1.SalesPersonID, Customer1, Customer2;


