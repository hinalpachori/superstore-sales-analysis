USE superstore;

# Total Sale

select round(sum(sales),2) from sales;

# Category wise total saless

select round(sum(sales),2),category from sales group by category;

#Top 5 State 
select round(sum(sales),2),state from sales group by state limit 5;

#Year Wise Sale
select round(sum(sales),2) as totalsale,Year from sales group by Year ;

#Top 10 Customer
select round(sum(sales),2) as totalsale ,Customer_Name from sales group by Customer_Name limit 10;

#Avergae delivery days by ship mode
select round(AVG(Delivery_Days),1) as avgdeliverydays ,Ship_Mode from sales group by Ship_Mode order by avgdeliverydays ;


# Rank each product category by total sales using densk rank
select category ,
		round(sum(Sales),2) as total_sale,
       dense_rank() OVER ( ORDER BY sum(Sales) desc) as rank_over_sales
        from sales group by category;


#Rank the State withing each region by total sale
select Region,State ,
round(Sum(sales),2) as total_sale,
dense_rank()  over (partition by Region order by sum(sales) desc) as rank_state_with_region
from sales group by Region,State;

#Find top 3 sub_category in each category by sales
with temp_tab as (
		select Category,Sub_Category,Sales,
			dense_rank() over (partition by Category order by Sales desc ) as rank_by_cat
             from sales group by Category,Sub_Category,Sales
            )
            select Category,Sub_Category,Sales,rank_by_cat
            from temp_tab where rank_by_cat <=3;

# find the top 3 customer in each segment by total sales
with temp_cus as(
	select Customer_Name,Segment,
		round(sum(Sales),2) as total_sale ,
        dense_rank() over(partition by Segment order by sum(Sales) desc) as rank_by_cus
        from sales group by Customer_Name,Segment 
        )
        select  Customer_Name,Segment,total_sale from temp_cus 
        where rank_by_cus <=3
        ;

#Find top 5 customer overall with their rank and total sales
with temp_cus as(
	select Customer_Name,    sum(Sales) as total_Sale,
	dense_rank() over( order by sum(Sales) desc) as rank_by_cus

    from sales group by Customer_Name
    )
    select Customer_Name,rank_by_cus,total_Sale from temp_cus where rank_by_cus<=5;
    
    
# find customer whose total sales are above the average customer total sales

select Customer_Name ,sum(Sales ) as total_sale from sales group by Customer_Name
	 Having sum(Sales)>( select avg(cust_total ) from (select sum(Sales ) as cust_total from sales Group by Customer_Name) As t) ; 
     
 with temp_cust as (
		select Customer_Name ,sum(Sales) as total_sale from sales group by Customer_Name
        )
        select Customer_Name,sum(Sales ) as totall_sale  from temp_cust where total_sale > avg(total_sale ) 
        order by total_sale desc;
        
        
        
#Date Related Questionss
# find the total sales for each quarter of each year
select sum(Sales),Year(Order_Date) as yr ,quarter(Order_Date) as qr from sales group by yr,qr


# find the montly sales tend sorted from the earliest month to the latest
select sum(Sales),Month_Name  from sales group by Month_Name order by Month_Name desc;


select dayname(Order_Date) as day_1,SUM(Sales) from sales group by day_1 ;
select dayname(Order_Date) as day_1,SUM(Sales),COUNT(DISTINCT Order_ID) as orders from sales group by day_1 ;

