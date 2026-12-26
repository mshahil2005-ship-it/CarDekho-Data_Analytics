USE CarDekho_DB;

select*from car_dekho;

-- 1.	Display the details of First Owner vehicles manufactured from 2015 onwards with a selling price below 6,00,000. Arrange the results in ascending order of kilometres driven.
select *from car_dekho where owner = 'First Owner' and year>=2015 and selling_price < 600000 order by km_driven asc;

-- 2.	Identify car brands having more than 50 vehicle records and an average selling price greater than 5,00,000.
select brand,count(*) as vehiclecount,avg(selling_price) as avgsellprice  from car_dekho group by  Brand having count(*)>50 and avg(selling_price)>500000;

-- 3.	Display vehicles whose selling price is greater than the overall average selling price of all vehicles.
select *from car_dekho where selling_price >(select avg(selling_price) from car_dekho); 

-- 4.	Identify the most expensive vehicle or vehicles in each fuel category.
select *from car_dekho as c where selling_price =(select max(selling_price) from car_dekho where fuel =c.fuel);

-- 5.	Display vehicles having the second-highest distinct selling price within each transmission category.
with rankedprices as(
select *,
DENSE_RANK() over(partition by transmission order by selling_price desc) as pricerank from car_dekho)
select*from rankedprices where pricerank=2;

-- 6.	Identify car brands whose average selling price is greater than the overall average selling price of all vehicles.
select Brand,avg(selling_price)as avgsellprice from car_dekho group by Brand having avg(selling_price)>(select avg(selling_price) from car_dekho);

-- 7.	Display each vehicle's selling price along with the average selling price of its respective brand.
select name,Brand,selling_price,
avg(selling_price) over(partition by Brand) as BrandAveragePrice from car_dekho;

-- 8.	Categorise vehicles based on kilometres driven using the specified UsageCategory conditions. Display the vehicle count and average selling price for each category.
SELECT UsageCategory,COUNT(*) AS VehicleCount,
    AVG(selling_price) AS AverageSellingPrice
FROM car_dekho GROUP BY UsageCategory ;

-- 9.	Identify the top three car brands based on average selling price within each fuel category, including ties.
SELECT *
FROM (
SELECT fuel,Brand,AVG(selling_price) AS AverageSellingPrice,
        DENSE_RANK() OVER (PARTITION BY fuel ORDER BY AVG(selling_price) DESC) AS RankNo
    FROM car_dekho
    GROUP BY fuel, Brand
) AS T
WHERE RankNo <= 3;

-- 10.	Identify seller types whose average kilometres driven is lower than the overall average kilometres driven of all vehicles. Display the seller type, vehicle count and average kilometres driven.
select seller_type,count(*) as vehiclecount,avg(km_driven) as avgkmdriven from car_dekho group by seller_type having avg(km_driven)<(select avg(km_driven) from car_dekho);
select*from car_dekho;

