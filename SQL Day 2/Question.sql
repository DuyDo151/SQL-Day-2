-- Question 1: List all shopping malls in the dataset


-- Question 2: Select first 20 rows in the dataset


-- Question 3: Calculate the unit price for each category


-- Question 4: Select all customers whose 'gender' are 'Male' 
--             and 'payment_method' are by card


-- Question 5: Calculate the average age of the customers who purchase at 'Emaar Square Mall' 


-- Question 6: What is the total sales of 'Female' customers 
--             who purchase at 'Metrocity', 
--             have 'payment_method' not being 'Cash' 
--             and are in the 25-30 age group?
Select round(sum(price),2) as total_sale
from Data_SQL
where gender = 'Female'
and payment_method != 'Cash'
and shopping_mall = 'Metrocity'
and age between 25 and 30; 

-- Question 7: Calculate the total number of invoices by each customer


-- Question 8: What is the highest price of each sales invoice based on 'invoice_id' and whose invoice is this?


-- Question 9: Select top 5 customers who make the highest total sales in the dataset
select top 5 customer_id, sum(price) Total_Sales
from Data_SQL
group by customer_id
order by Total_Sales desc
-- Question 10: Calculate the total sales generated from sales of "Clothing" category in the year 2022
 

-- Question 11: Identify categories that have more than 5000 transactions in the year 2022
select category, COUNT(invoice_id)
from Data_SQL 
where YEAR(invoice_date) = 2022
group by category 
having COUNT(invoice_id) > 5000


-- Read more: Identify categories that have more than 5000 transactions in the year 2022 
--            WITHOUT USING 'HAVING'
select * from (
    select category, COUNT(invoice_id) AS number_of_transactions
    from [Data SQL]
    where YEAR(invoice_date) = 2022
    group by category
) as subquery
where 
    number_of_transactions > 5000;


-- Question 12: Assuming the tax rate is 5% of the sales price, 
--              which categories have tax value being more than 3000 and how many transactions
--              by 'Female' customers are there in 2023?
select category, count(invoice_id) total_transaction, sum(price)*0.05 tax_value
from Data_SQL 
where gender = 'Female'
and YEAR(invoice_date) = 2023 
group by category
having sum(price)*0.05 > 3000