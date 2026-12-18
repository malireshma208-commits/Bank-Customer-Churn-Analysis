create database BANK_CUSTOMER_CHURN;
use BANK_CUSTOMER_CHURN;

select * from CUSTOMER_DIM;
select * from ACCOUNT_FACT;

# 1 .Show all customers with their country and balance.

select c.customer_id, c.country, a.balance
from Customer_Dim c
join  Account_Fact a
on  c.customer_id = a.customer_id;

# 2.  Display customers who have a credit card.

select * from  Account_Fact
where  credit_card = 1;

# 3. Count total number of customers.

select  COUNT(*)  as  total_customers
from  Customer_Dim;

# 4. Find the average balance by country, but only include countries having more than 50 customers.

select c.country,COUNT(*) as total_customers,AVG(a.balance) as average_balance
from  Customer_Dim c
join Account_Fact a
on  c.customer_id = a.customer_id
group  by  c.country
having  COUNT(*) > 50;

# 5. Find gender-wise average credit score, but only for active members.

select c.gender,AVG(a.credit_score) as average_credit_score
from Customer_Dim c
join Account_Fact a
on  c.customer_id = a.customer_id
where  a.active_member = 1
group by  c.gender;

# 6. Find number of churned customers.

select COUNT(*) as churned_customers
from  Account_Fact
where  churn = 1;

# 7. Find average credit score of active members.

select AVG(credit_score) as average_credit_score
from  Account_Fact
where active_member = 1;

# 8.Find customers whose balance is higher than average balance.

select * from Account_Fact
where balance > (select AVG(balance)from Account_Fact);

# 9. Find country-wise churn count and average balance, but show only those countries where churn count is greater than 10.

select c.country,SUM(a.churn) as churn_count, AVG(a.balance) as average_balance
from Customer_Dim c
join Account_Fact a
on c.customer_id = a.customer_id
GROUP by c.country
having  SUM(a.churn) > 10;

# 10. Find the country-wise average balance, but show only those countries whose average balance is greater than the overall average
#      balance of all customers.

select c.country,AVG(a.balance) as average_balance
from Customer_Dim c
join Account_Fact a
on c.customer_id = a.customer_id
GROUP by c.country
having AVG(a.balance) > (select AVG(balance)from Account_Fact);



