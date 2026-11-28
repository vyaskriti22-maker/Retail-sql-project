-- 1 Top 10 departments by sales

SELECT p.DEPARTMENT, ROUND(SUM(t.SALES_VALUE), 0) AS total_sales
FROM transaction_data t
JOIN product p ON t.PRODUCT_ID = p.PRODUCT_ID
GROUP BY p.DEPARTMENT
ORDER BY total_sales DESC
LIMIT 10;


-- 2 Households that ever redeemed a coupon

SELECT COUNT(DISTINCT household_key)
FROM coupon_redempt;


-- 3 (a) Redeemers who also received a campaign

select count(distinct cr.household_key)
from coupon_redempt cr
join campaign_table ct
on cr.household_key=ct.household_key;

--(b) Households that received at least one campaign

SELECT COUNT(DISTINCT household_key)
FROM campaign_table;

-- 4 Households that shop most often

select count (DISTINCT BASKET_ID) as no_of_baskets,sum(SALES_VALUE) as total_sales,household_key
from transaction_data
group by household_key
order by no_of_baskets DESC
limit 10;


-- 5 Shopping frequency, coupon vs non-coupon households

--(a) Coupon households

SELECT COUNT(DISTINCT BASKET_ID) * 1.0 / COUNT(DISTINCT household_key) AS avg_baskets_per_household
FROM transaction_data
WHERE household_key IN (SELECT household_key FROM coupon_redempt);

--(b) Non-coupon households

SELECT COUNT(DISTINCT BASKET_ID) * 1.0 / COUNT(DISTINCT household_key) AS avg_baskets_per_household
FROM transaction_data
WHERE household_key NOT IN (SELECT household_key FROM coupon_redempt);

-- Note: NOT IN is safe here because household_key has no NULLs in these tables (results returned rows)


-- 6 Shopping frequency, campaign vs non-campaign households

--(a) households in a campaign

SELECT COUNT(DISTINCT BASKET_ID) * 1.0 / COUNT(DISTINCT household_key) AS avg_baskets_per_household
FROM transaction_data
WHERE household_key IN (SELECT household_key FROM campaign_table);

--(b) households not in a campaign

SELECT COUNT(DISTINCT BASKET_ID) * 1.0 / COUNT(DISTINCT household_key) AS avg_baskets_per_household
FROM transaction_data
WHERE household_key NOT IN (SELECT household_key FROM campaign_table);



-- 7 Three-group comparison (households, baskets, spend per household)

SELECT
  CASE
    WHEN household_key NOT IN (SELECT household_key FROM campaign_table) THEN 'no campaign'
    WHEN household_key IN (SELECT household_key FROM coupon_redempt) THEN 'redeemed'
    ELSE 'campaign, no redemption'
  END AS household_group,
  COUNT(DISTINCT household_key) AS households,
  COUNT(DISTINCT BASKET_ID) * 1.0 / COUNT(DISTINCT household_key) AS avg_baskets_per_household,
  SUM(SALES_VALUE) / COUNT(DISTINCT household_key) AS avg_spend_per_household
FROM transaction_data
GROUP BY household_group;

    
-- 8 Total households in transaction_data

select count(Distinct household_key)
from transaction_data;


-- 9 Spend per household by group

--(a)  Campaign, no redemption 

  select sum(SALES_VALUE)/count(Distinct household_key) as total_sales_per_household
  from transaction_data
  where household_key IN (select household_key from campaign_table)
  and household_key NOT IN (select household_key from coupon_redempt);
 
--(b) Redeemed

   select sum(SALES_VALUE)/count(Distinct household_key) as total_sales_per_household
   from transaction_data
   where household_key IN (select household_key from coupon_redempt);      

--(c) No campaign

   select sum(SALES_VALUE)/count(Distinct household_key) as total_sales_per_household
   from transaction_data
   where household_key NOT IN (select household_key from campaign_table);      
 
--Check: total sales / total households (should match the weighted average of the three groups)


-- 10 Coupon discounts for redeemers

select SUM(SALES_VALUE),SUM(COUPON_DISC),SUM(COUPON_MATCH_DISC)
from transaction_data
where household_key in (SELECT household_key from coupon_redempt);
  

-- 11 Coupon discounts, campaign households who never redeemed

select SUM(SALES_VALUE),SUM(COUPON_DISC),SUM(COUPON_MATCH_DISC)
from transaction_data
where household_key in (SELECT household_key from campaign_table)
AND household_key NOT IN (SELECT household_key FROM coupon_redempt);


-- 12 Coupon discounts, households with no campaign

select SUM(SALES_VALUE),SUM(COUPON_DISC),SUM(COUPON_MATCH_DISC)
from transaction_data
where household_key NOT in (SELECT household_key from campaign_table);


-- 13 (a) Campaign calendar

select *
from campaign_desc
order by START_DAY ASC;

--(b) Number of campaigns by type

SELECT DESCRIPTION, COUNT(*) AS no_of_campaigns
FROM campaign_desc
GROUP BY DESCRIPTION;


-- 14 Data time span

select max(DAY),min(DAY)
from transaction_data;



-- 15 Redeemers' spend per household per day before campaigns (days 1-223)

SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 223 AS spend_per_household_per_day
FROM transaction_data
WHERE household_key IN (SELECT household_key FROM coupon_redempt)
AND DAY < 224;


-- 16 Redeemers' spend per household per day after campaigns started (days 224-711)

SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 488 AS spend_per_household_per_day
FROM transaction_data
WHERE household_key IN (SELECT household_key FROM coupon_redempt)
AND DAY BETWEEN 224 AND 711 ;


-- 17 No-campaign households, before campaigns

SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 223 AS spend_per_household_per_day
FROM transaction_data
WHERE household_key NOT IN (SELECT household_key FROM campaign_table)
AND DAY < 224;


-- 18 No-campaign households, after campaigns started

SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 488 AS spend_per_household_per_day
FROM transaction_data
WHERE household_key NOT IN (SELECT household_key FROM campaign_table)
AND DAY BETWEEN 224 AND 711;



-- 19  Before and after, campaign households who never redeemed

--Before
 SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 223 AS spend_per_household_per_day
    FROM transaction_data
    WHERE household_key IN (SELECT household_key FROM campaign_table)
    AND household_key NOT IN (SELECT household_key FROM coupon_redempt)
    AND DAY < 224;
 
--After
 SELECT SUM(SALES_VALUE) / COUNT(DISTINCT household_key) / 488 AS spend_per_household_per_day
    FROM transaction_data
    WHERE household_key IN (SELECT household_key FROM campaign_table)
    AND household_key NOT IN (SELECT household_key FROM coupon_redempt)
    AND DAY BETWEEN 224 AND 711 ;


-- 20 Rough check, did coupons pay for themselves?( by hand calculation)

-- INPUT: redeemers' spend per household per day: before 6.57, after 10.56 (Queries 15, 16)
  
---campaign households who never redeemed grew by 43% (Query 19)
-- Step 1: if redeemers had grown only 43%, after = 6.57 x 1.43 = about 9.40
-- Step 2: extra spend per household per day = 10.56 - 9.40 = about 1.16
-- Step 3: extra sales = 1.16 x 488 days x 434 redeemer households = about $245,000
-- Step 4: discount cost = COUPON_DISC + COUPON_MATCH_DISC = about $31,960 (Query 10)
-- Step 5: extra sales per $1 of discount = 245,000 / 31,960 = about $7.70
--- Break-even profit margin = 31,960 / 245,000 = about 13% (about 26% if only half the extra is due to coupons)
--- Caveats: no margin data, and the 61% for redeemers is probably overstated


-- 21 Households reached by campaign type

select count(DISTINCT household_key) as no_of_householdkey , campaign_desc.DESCRIPTION 
from campaign_table
join campaign_desc
on campaign_table.CAMPAIGN = campaign_desc.CAMPAIGN
group by campaign_table.DESCRIPTION ;


-- 22 Redemption by campaign type

select count(DISTINCT household_key) as no_of_householdkey , campaign_desc.DESCRIPTION 
from coupon_redempt
join campaign_desc
on coupon_redempt.CAMPAIGN = campaign_desc.CAMPAIGN
group by campaign_desc.DESCRIPTION ;


-- 23 Demographic coverage of redeemers

SELECT COUNT(DISTINCT household_key)
FROM coupon_redempt
WHERE household_key IN (SELECT household_key FROM hh_demographic);


-- 24 Campaign households by age group

SELECT hh_demographic.AGE_DESC, COUNT(DISTINCT hh_demographic.household_key) AS no_of_households
FROM campaign_table
join hh_demographic
on hh_demographic.household_key = campaign_table.household_key
group by AGE_DESC;

 
 -- 25 Redemption by age group

SELECT hh_demographic.AGE_DESC, COUNT(DISTINCT hh_demographic.household_key) AS no_of_households
FROM coupon_redempt
join hh_demographic
on hh_demographic.household_key = coupon_redempt.household_key
group by AGE_DESC;


-- Rate = Query 25 / Query 24 x 100

-- 19-24: 9/45 = 20%
-- 25-34: 52/130 = 40%
-- 35-44: 78/187 = 42%
-- 45-54: 123/271 = 45%
-- 55-64: 24/59 = 41%
--65+: 25/68 = 37%













