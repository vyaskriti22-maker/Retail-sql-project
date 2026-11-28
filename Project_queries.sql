1 --Top 10 departments by sales

SELECT p.DEPARTMENT, ROUND(SUM(t.SALES_VALUE), 0) AS total_sales
FROM transaction_data t
JOIN product p ON t.PRODUCT_ID = p.PRODUCT_ID
GROUP BY p.DEPARTMENT
ORDER BY total_sales DESC
LIMIT 10;


2 -- Households that ever redeemed a coupon

SELECT COUNT(DISTINCT household_key)
FROM coupon_redempt;


3 -- Redeemers who also received a campaign

select count(distinct cr.household_key)
from coupon_redempt cr
join campaign_table ct
on cr.household_key=ct.household_key;


4 --Households that shop most often

select count (DISTINCT BASKET_ID) as no_of_baskets,sum(SALES_VALUE) as total_sales,household_key
from transaction_data
group by household_key
order by no_of_baskets DESC
limit 10;


5 --Shopping frequency, coupon vs non-coupon households

★ Coupon households

SELECT COUNT(DISTINCT BASKET_ID) * 1.0 / COUNT(DISTINCT household_key) AS avg_baskets_per_household
FROM transaction_data
WHERE household_key IN (SELECT household_key FROM coupon_redempt);

★ Non-coupon households

SELECT COUNT(DISTINCT BASKET_ID) * 1.0 / COUNT(DISTINCT household_key) AS avg_baskets_per_household
FROM transaction_data
WHERE household_key NOT IN (SELECT household_key FROM coupon_redempt);



6 --Shopping frequency, campaign vs non-campaign households

★ households in a campaign

SELECT COUNT(DISTINCT BASKET_ID) * 1.0 / COUNT(DISTINCT household_key) AS avg_baskets_per_household
FROM transaction_data
WHERE household_key IN (SELECT household_key FROM campaign_table);

★ households not in a campaign

SELECT COUNT(DISTINCT BASKET_ID) * 1.0 / COUNT(DISTINCT household_key) AS avg_baskets_per_household
FROM transaction_data
WHERE household_key NOT IN (SELECT household_key FROM campaign_table);



7 --Three-group comparison

select count(Distinct BASKET_ID) *1.0/count(Distinct household_key) as avg_basket_per_household
from transaction_data
where household_key IN (select household_key from campaign_table)
and household_key NOT IN (select household_key from coupon_redempt);

  
8 --Group sizes

select count(Distinct household_key)
from transaction_data;


9 --Spend per household by group


★ select sum(SALES_VALUE)/count(Distinct household_key) as total_sales_per_household
  from transaction_data
  where household_key IN (select household_key from campaign_table)
  and household_key NOT IN (select household_key from coupon_redempt);
 

★ select sum(SALES_VALUE)/count(Distinct household_key) as total_sales_per_household
   from transaction_data
   where household_key IN (select household_key from coupon_redempt);      


 ★ select sum(SALES_VALUE)/count(Distinct household_key) as total_sales_per_household
   from transaction_data
   where household_key NOT IN (select household_key from campaign_table);      

 ++ checked - 
           SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) FROM transaction_data;



10 --Coupon discounts for redeemers

select SUM(SALES_VALUE),SUM(COUPON_DISC),SUM(COUPON_MATCH_DISC)
from transaction_data
where household_key in (SELECT household_key from coupon_redempt);
  

11 --Coupon discounts, campaign households who never redeemed

select SUM(SALES_VALUE),SUM(COUPON_DISC),SUM(COUPON_MATCH_DISC)
from transaction_data
where household_key in (SELECT household_key from campaign_table)
AND household_key NOT IN (SELECT household_key FROM coupon_redempt);


12 --Coupon discounts, households with no campaign

select SUM(SALES_VALUE),SUM(COUPON_DISC),SUM(COUPON_MATCH_DISC)
from transaction_data
where household_key NOT in (SELECT household_key from campaign_table);


13 --Campaign calendar

select *
from campaign_desc
order by START_DAY ASC;


14 --Data time span

select max(DAY),min(DAY)
from transaction_data 



15 --Redeemers’ spend before campaigns

SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 223 AS spend_per_household_per_day
FROM transaction_data
WHERE household_key IN (SELECT household_key FROM coupon_redempt)
AND DAY < 224;


16 --Redeemers’ spend after campaigns started

SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 488 AS spend_per_household_per_day
FROM transaction_data
WHERE household_key IN (SELECT household_key FROM coupon_redempt)
AND DAY BETWEEN 224 AND 711 ;


17 --No-campaign households’ spend before campaigns

SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 223 AS spend_per_household_per_day
FROM transaction_data
WHERE household_key NOT IN (SELECT household_key FROM campaign_table)
AND DAY < 224;


18 --Before and after, no-campaign households

SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 488 AS spend_per_household_per_day
FROM transaction_data
WHERE household_key NOT IN (SELECT household_key FROM campaign_table)
AND DAY BETWEEN 224 AND 711;



19 -- Before and after, campaign households who never redeemed

★  SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 223 AS spend_per_household_per_day
    FROM transaction_data
    WHERE household_key IN (SELECT household_key FROM campaign_table)
    AND household_key NOT IN (SELECT household_key FROM coupon_redempt)
    AND DAY < 224; 

★  SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 488 AS spend_per_household_per_day
    FROM transaction_data
    WHERE household_key IN (SELECT household_key FROM campaign_table)
    AND household_key NOT IN (SELECT household_key FROM coupon_redempt)
    AND DAY BETWEEN 224 AND 711 ;


20 --Rough check, did coupons pay for themselves?( by hand calculation)


21 --Households reached by campaign type

select count(DISTINCT household_key) as no_of_householdkey , campaign_table.DESCRIPTION 
from campaign_table
join campaign_desc
on campaign_table.CAMPAIGN = campaign_desc.CAMPAIGN
group by campaign_table.DESCRIPTION ;


 22 --Redemption by campaign type

select count(DISTINCT household_key) as no_of_householdkey , campaign_desc.DESCRIPTION 
from coupon_redempt
join campaign_desc
on coupon_redempt.CAMPAIGN = campaign_desc.CAMPAIGN
group by campaign_desc.DESCRIPTION ;


23 --Demographic coverage of redeemers

SELECT COUNT(DISTINCT household_key)
FROM coupon_redempt
WHERE household_key IN (SELECT household_key FROM hh_demographic);


24 --Campaign households by age group

SELECT hh_demographic.AGE_DESC, COUNT(DISTINCT hh_demographic.household_key) AS no_of_households
FROM campaign_table
join hh_demographic
on hh_demographic.household_key = campaign_table.household_key
group by AGE_DESC;

 
25 --Redemption by age group

SELECT hh_demographic.AGE_DESC, COUNT(DISTINCT hh_demographic.household_key) AS no_of_households
FROM coupon_redempt
join hh_demographic
on hh_demographic.household_key = coupon_redempt.household_key
group by AGE_DESC;
















