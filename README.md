# Are Coupon Campaigns Worth It? A SQL Analysis of Supermarket Data

**In one line:** Households that redeemed coupons spent more after campaigns began, but I can't prove the campaigns caused it, and in this README I explain why.

<img width="811" height="741" alt="coupon_campaign_dashboard pbix" src="https://github.com/user-attachments/assets/ae96bf8e-682f-40b5-9054-a84ac351b90d" />


I'm a MCom graduate (Economics and Finance) building my first data analytics project. I did the analysis in SQL (SQLite, using DB Browser). This is my first full project, so I've tried to be honest about what I got right, what I got wrong along the way, and what the data can't tell us.

---

## The business question

I made up a brief to give the project a real goal. It's **fictional**, not from a real company.

> A Head of Marketing at a regional supermarket chain says: "We spend a lot on coupon campaigns and finance is reviewing the budget. I don't know if they're working. 
(1) Are our coupon campaigns worth what they cost us? 
(2) If we keep them, who should we send them to?
 I can't run a new experiment before the review. I need a one-page recommendation with real numbers."

## The data

**Dunnhumby, The Complete Journey** (public retail dataset).

- 2,500 households, about 2.6 million purchase lines, days 1 to 711 (about 2 years)
- 7 tables used: transactions, products, household demographics, campaigns, campaign descriptions, coupons and coupon redemptions
- I left out the very large causal_data table (in-store displays and mailers) because my question was about coupons.
- These are **frequent shoppers at one retailer**, so the findings may not hold for every customer

## How my question changed

I started by asking which promotions bring customers back. When I looked at the data, these households shop regularly: a “basket” is one shopping trip, and even the group that never received a campaign averaged about 39 trips over two years. 
So this data is mostly regular shoppers, not lapsed ones, and I changed the question to: "Do households that use coupons shop and spend more than the others, and is the discount worth it?"

## What I found

I split the 2,500 households into three groups:

| Group | Households | Spend per household (2 years) | Baskets per household |
|---|---|---|---|
| Never got a campaign | 916 | about $1,029 | about 39 |
| Got a campaign, never redeemed | 1,150 | about $3,691 | about 136 |
| Redeemed at least one coupon | 434 | about $6,615 | about 193 |

**Before and after campaigns.** The first campaign started on day 224. I compared each group's spend per household per day before day 224 and after it:

| Group | Before | After | Change |
|---|---|---|---|
| Never got a campaign | $1.19 | $1.58 | about +33% |
| Got a campaign, never redeemed | $4.00 | $5.73 | about +43% |
| Redeemed at least one coupon | $6.57 | $10.56 | about +61% |

Spending rose for everyone, so part of the increase has nothing to do with campaigns. But the more involved a household was with campaigns, the faster its spending grew.

 <img width="600" height="371" alt="chart1_before_after png" src="https://github.com/user-attachments/assets/2f1fdb34-3138-4d1c-8d5a-27fe1726f380" />




**The discounts are small.** Coupon discounts were about 1.1% of the redeemers' sales (about $32,000 on about $2.87 million).

**Campaign types.** Type A reached almost every campaign household and had the best redemption rate.

| Type | Households reached | Redeemers | Redemption rate |
|---|---|---|---|
| A | 1,513 | 383 | about 25% |
| B | 1,023 | 141 | about 14% |
| C | 397 | 38 | about 10% |

The redemption rate shows who *uses* each type. It doesn't show which type grows spending. The data doesn't explain what the types mean, so I haven't guessed.

<img width="600" height="371" alt="chart2_redemption_by_type png" src="https://github.com/user-attachments/assets/4a29e07e-fce5-481a-9627-eef86408f19e" />





**Age.** Among households with demographics, redemption rates were similar from age 25 upwards (about 37% to 45%). The 19-24 group looked lower (about 20%), but it had only 45 households, so I don't trust that number.

## My thinking on the statistics

- **The sample isn't random.** These are frequent shoppers, not a random sample of customers.
- **The groups aren't comparable.** The store chose who got campaigns. Campaign households already shopped about four times as often as the rest, so I can't just compare the groups and credit the difference to coupons. That's why I compared each group with *itself* before and after.
- **Redeemers are guaranteed to look active.** To count as a redeemer, a household had to shop during the campaign period, which pushes their "after" number up. Their 61% is probably too generous.
- **The demographic data is biased.** 311 of the 434 redeemers (72%) have demographics, but only about a third of all households do. So the age results describe more engaged households and might not hold for everyone. I don't know how the demographic information was collected.

## Recommendation

**Don't cut the campaigns on this evidence, and don't expand them either. Run a test first.**

- **Is it worth it?** The spending of redeemers grew faster than the other groups', and the discounts are small. That is consistent with the campaigns helping, but it doesn't prove it. I can't confirm profit, because the data has no margins or campaign costs.
- **Who should get them?** Type A had the highest redemption rate, and age is a weak guide from 25 upwards. Demographics cover only about half the campaign households and lean towards engaged shoppers, so I can't recommend a target group.
- **What I'd do next:** hold campaigns back from a random group of similar households and compare their spending with the rest. That would show what the campaigns actually do.

## Limits

- No product costs or margins, so no profit
- No real campaign cost, only the discounts given
- The coupon redemption table looks incomplete, because households with no campaign still show coupon discounts
- Campaign types A, B and C aren't described in the data
- Campaigns overlap heavily (30 campaigns, many running on the same days), so I compared before and after day 224 instead of measuring each campaign separately
- One campaign ends on day 719, slightly after the data stops at day 711
- Spend totals include fuel (KIOSK-GAS) and miscellaneous sales, about 8% of all sales. 

## Checks I ran

- The three group averages, weighted by group size, match the overall average (about $3,223 per household)
- The redeemers counted by age (311) match the redeemers who have demographics
- I caught a wrong data type when I first loaded the data (sales values were being rounded), fixed it and re-checked the totals
- I replaced one table that came from a modified copy of the dataset with the official one

## Files
   
- [Project_queries.sql](Project_queries.sql): all the queries I ran, numbered and commented
- [Findings_log.md](Findings_log.md): my notes for each step: question, query, what I saw, so what

## Next steps

- Break results down by income and household size
- Use causal_data (which products were on display or in the mailer each week)
- Design the holdout test properly

## How I worked

I used Claude as a guide while learning. I wrote many of the queries myself, and for some I needed help. I checked every result against the data.
