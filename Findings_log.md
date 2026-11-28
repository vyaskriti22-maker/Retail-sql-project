

**The two questions this project answers-**



**★ 1. Are our coupon campaigns worth what they cost us?**



**★ 2. If we keep them, who should we send them to?**









* **Data notes**



**→ household\_key is an ID for one household, not a count (2,500 in total)**

**→ DISC means discount, DESC means description**

**→ COUPON\_UPC is the ID of one specific coupon**

**→ campaign\_table says who received which campaign, and campaign\_desc has one row per campaign, with its type and dates**

**→ Campaign types A, B and C exist, but the data doesn’t explain what they mean**

**→ CURR\_SIZE\_OF\_PRODUCT is often blank, so not used**

**→ hh\_demographic covers only about 800 of the 2,500 households, so any analysis using it covers just those**











**Entry 1**: Top departments by sales



**Question:** Which departments bring in the most sales?

**Query:** Top 10 departments (saved in project\_queries.sql)

**What I saw:** Grocery, Drug GM, Produce, Meat, Gas, Meat-Packaged, Deli, Pastry, Misc Sales Transactions, Nutrition

**So what:** Grocery leads, as expected for a supermarket. This is a baseline, not an insight yet.



***Cleaning note:*** *KIOSK-GAS and MISC SALES TRAN are not normal grocery shopping. I did not exclude them, so they are included in all spend totals. Together they are about 8% of sales (gas about 6.8%, misc about 1.5%).*



**Entry 2:** Households that redeemed a coupon



**Question:** How many households ever used a coupon?

**Query:** Households that ever redeemed a coupon (saved in project\_queries.sql)

**What I saw:** 434 households, out of about 2,500 in the dataset

**So what:** About 17% of all households redeemed at least once. On its own this is misleading, because not every household was sent campaigns. See Entry 3 for the fair comparison.





**Entry 3:** Campaign reach and redemption rate



**Question:** Of the households that received campaigns, how many redeemed a coupon, and did every redeemer actually receive a campaign?

**Query**: Households in campaign\_table (Query 3b) and redeemers matched to campaign\_table by household\_key (Query 3), saved in project\_queries.sql

**What I saw:** 1,584 households received campaigns. All 434 redeemers are among them.

**So what:** About 27% of campaign households redeemed at least once (434 out of 1,584). Around 1,150 got campaigns but never redeemed. This counts households that redeemed at least once, not how many coupons they used.





**Entry 4:** Households that shop most often



**Question:** Which households shop most often, and how much do they spend?

**Query:** Baskets and total spend per household, top 10 by number of baskets (saved in project\_queries.sql)

**What I saw:** The top household (1510) made 1,300 baskets and spent 11,211.37. The 10th (1453) made 761 baskets and spent 21,661.29. Spend does not follow frequency: household 1467 made 835 baskets but spent only 2,957.82.

**So what:** Even the 10th most frequent household shops very regularly, so this dataset probably has few one-time buyers to win back. Because of that, I changed the question from “which promotions bring customers back” to “do coupon households shop or spend more than others?” Frequency and spend are not the same thing, so I should compare both, not just baskets.







**Entry 5:** Shopping frequency, coupon vs non-coupon households



**Question:** Do households that redeem coupons shop more often than those that don’t?

**Query:** Average baskets per household with IN and NOT IN on coupon\_redempt (saved in project\_queries.sql)

**What I saw:** Coupon households average about 193 baskets. Non-coupon households average about 93.

**So what:** Redeemers shop about twice as often. This is a link, not proof of cause. Heavy shoppers may simply be more likely to redeem. The non-coupon group also includes households that never received a campaign, so I need a fairer comparison







**Entry 6:** Shopping frequency, campaign vs non-campaign households

&#x20;

**Question:** Do households that received campaigns already shop more often than those that didn’t?

**Query:** Average baskets per household with IN and NOT IN on campaign\_table (saved in project\_queries.sql)

**What I saw:** Campaign households average about 152 baskets. Non-campaign households average about 39.

**So what:** Campaign households shop almost 4 times as often. This supports the idea that campaigns went to heavy shoppers, so the coupon gap in Entry 5 may partly reflect who was targeted, not what coupons did. I still need to check how the dataset chose campaign households.







**Entry 7**: Three-group comparison



**Question:** How does shopping frequency differ between households with no campaign, campaign but no redemption, and redeemers?

**Query:** One query labelling every household with CASE WHEN (no campaign / campaign, no redemption / redeemed), then grouped by label (Query 7, saved in project\_queries.sql)

**What I saw:** No campaign about 39 baskets. Campaign but never redeemed about 136. Redeemed about 193.

**So what:** Most of the gap is between non-campaign and campaign households, which suggests campaigns went to frequent shoppers. Redeemers shop more again on top of that. These are averages, so a few very heavy shoppers could be pulling a group up, and none of this proves cause.







**Entry 8**: Group sizes

&#x20;

**Question:** How many households are in each of the three groups?

**Query:** Group sizes come from the same CASE WHEN query as Entry 7. Total households from Query 8 (saved in project\_queries.sql)

**What I saw:** 2,500 households in total. 916 never got a campaign, 1,150 got one but never redeemed, and 434 redeemed.

**So what:** Each group is large enough for its average to mean something. The averages in Entry 7 are not driven by a tiny group.







**Entry 9:** Spend per household by group



**Question:** How much does each group spend per household?

**Query:** Spend per household per group from Query 7, cross-checked with Query 9 (saved in project\_queries.sql)

**What I saw:** No campaign about $1,029. Campaign but never redeemed about $3,691. Redeemed about $6,615. These are totals per household over about 2 years, in dollars.

**So what:** Spend rises with each step, mostly because those households shop more often. Rough spend per basket is about $26, $27 and $34, so redeemers spend a bit more per trip but the first two groups look similar. These are averages, so a few very heavy spenders could be pulling a group up. This shows a link, not that campaigns or coupons caused the spending.



++ **Checked:** the three group averages, weighted by group size, match the overall average of about $3,223 per household







**Entry 10:** Coupon discounts for redeemers



**Question:** How much discount did coupon redeemers receive compared with what they spent?

**Query:** Sum of sales and coupon discounts for households in coupon\_redempt (saved in project\_queries.sql)

**What I saw:** Sales about 2,871,052. Coupon discount about 26,709, store match discount about 5,251, so about 31,960 combined, roughly 1.1% of sales (about $74 per household over 2 years).

**So what:** Coupon discounts are a small share of what redeemers spend. This doesn’t show that coupons caused the spending, and the data has no margins, so profit can’t be measured.







**Entry 11:** Coupon discounts, campaign households who never redeemed



**Question:** How much discount did campaign households who never redeemed receive, compared with their spending?

**Query:** Sum of sales and coupon discounts for households in campaign\_table and not in coupon\_redempt (saved in project\_queries.sql)

**What I saw:** Sales about 4,244,265. Coupon discount about 12,122, match discount about 1,682, combined about 13,804, roughly 0.33% of sales.

**So what:** This group gets a much smaller discount share than redeemers (about 0.33% against about 1.1%). They still show some coupon discounts even though coupon\_redempt lists no redemptions for them, so that table may not be a complete record of coupon use.







**Entry 12:** Coupon discounts, households with no campaign



**Question:** How much coupon discount did households with no campaign receive, compared with their spending?

**Query:** Sum of sales and coupon discounts for households not in campaign\_table (saved in project\_queries.sql)

**What I saw:** Sales about 942,146. Coupon discount about 3,781, match discount about 643, combined about 4,423, roughly 0.47% of sales.

**So what:** Across all three groups, coupon discounts are about 1% of sales or less. Redeemers get the largest share (about 1.1%), but households with no campaign still show coupon discounts, which suggests coupon\_redempt or campaign\_table doesn’t capture all coupon use. This limits what I can claim about campaign effectiveness.





##### **-----  SUMMARY SO FAR -----**



★ Three groups of households



→ 916 never got a campaign

→ 1,150 got a campaign but never redeemed a coupon

→ 434 redeemed at least one coupon



★ What we found



1\. Everyone here is a regular shopper. Even the 10th most frequent household made 761 baskets. So there are almost no one-time buyers to win back, which is why I changed the question.



2\. The groups shop very differently.



→ Baskets per household: about 39, 136 and 193

→ Spend per household: about $1,029, $3,691 and $6,615



3\. Most of the gap is how often people shop, not how much they spend each time. Per basket it’s roughly $26, $27 and $34, so only redeemers spend noticeably more per trip.



4\. Coupon discounts are small. They come to about 1.1% of sales for redeemers, 0.33% for campaign households who never redeemed, and 0.47% for the no-campaign group. In total that’s about $50,000 against about $8 million in sales.



★ What it probably means



→ The biggest jump is between “no campaign” and “got a campaign”, and campaign households already shopped far more often. So the store probably sent campaigns to its heavy shoppers.

→ That means we can’t say coupons made people spend more. The data shows a link, not a cause.

→ The discounts cost little, so even a small boost in sales could cover them. But we can’t say how small without profit margins.



★ What this data can’t tell



→ **Profit.** There are no product costs or margins.

→ **The real campaign cost**. We only have the discounts given, not printing or mailing.

→ **Complete coupon use.** The no-campaign group still shows coupon discounts, so coupon\_redempt looks incomplete.

→ **Who the households are.** Demographics exist for only about 800 of the 2,500.







**Entry 13:** Campaign calendar



**Question:** When did campaigns run, and do they overlap?

**Query:** All campaigns from campaign\_desc, sorted by START\_DAY (saved in project\_queries.sql)

**What I saw:** 30 campaigns (about 19 Type B, 6 Type C, 5 Type A, counted by eye). The first starts on day 224 and the last ends on day 719. Many overlap, some run on identical days.

**So what:** Days 1 to 223 have no campaigns, so they work as a before period. Per-campaign before-and-after analysis would be unreliable because of the overlap, so I’ll compare before and after day 224 instead.





**Entry 14:** Data time span



**Question:** What days does the transaction data cover?

**Query:** MAX and MIN of DAY in transaction\_data (saved in project\_queries.sql)

**What I saw:** Days 1 to 711.

**So what:** Days 1 to 223 are the campaign-free period (223 days), and days 224 to 711 are the campaign era (488 days). I’ll compare spend per household per day across the two periods, since their lengths differ. The last campaign ends on day 719, slightly beyond the data.







**Entry 15: Redeemers’ spend before campaigns**



**Question:** How much did households that later redeemed a coupon spend per day before any campaign started?

**Query:** Spend per household per day for households in coupon\_redempt, days 1 to 223 (saved in project\_queries.sql)

**What I saw:** About $6.57 per household per day.

**So what:** This is the “before” baseline for redeemers. It only counts households that bought something in this period, so it may be slightly high if a few redeemers made no purchases before day 224.







**Entry 16:** Redeemers’ spend after campaigns started



**Question:** How much did redeemers spend per day once campaigns were running?

**Query:** Spend per household per day for households in coupon\_redempt, days 224 to 711 (saved in project\_queries.sql)

**What I saw:** About $10.56 per household per day, compared with about $6.57 before (roughly 61% higher).

**So what:** Redeemers spent noticeably more per day in the campaign era. This can’t be credited to the campaigns yet, because spending may have risen for everyone over time. I need the same comparison for households with no campaign. Both figures only count households that bought something in each period.





**Entry 17:** No-campaign households’ spend before campaigns



**Question:** How much did households that never got a campaign spend per day before campaigns started?

**Query:** Spend per household per day for households not in campaign\_table, days 1 to 223 (saved in project\_queries.sql)

**What I saw:** About $1.19 per household per day.

**So what:** This is the “before” baseline for the comparison group. It only counts households that bought something in this period.





**Entry 18:** Before and after, no-campaign households



**Question**: Did households with no campaign also spend more after day 224?

**Query:** Spend per household per day for households not in campaign\_table, days 1 to 223 and days 224 to 711 (saved in project\_queries.sql)

**What I saw:** About $1.19 per day before and about $1.58 after, roughly 33% more. Redeemers went from about $6.57 to about $10.56, roughly 61% more.

**So what:** Spending rose for everyone, so not all of the redeemers’ rise can be credited to campaigns. Redeemers grew about twice as fast as the comparison group. But redeemers must have shopped during the campaign era to count, which inflates their “after” figure, so the real campaign effect is probably smaller than 61% minus 33%. This is still a link, not proof of cause.







**Entry 19:** Before and after, campaign households who never redeemed



**Question:** How did spending change for households that got a campaign but never redeemed?

**Query:** Spend per household per day for households in campaign\_table and not in coupon\_redempt, days 1 to 223 and days 224 to 711 (saved in project\_queries.sql)

**What I saw:** About $4.00 per day before and about $5.73 after, roughly 43% more. Check: the two periods add up to about $3,691 per household, matching the earlier total.

**So what:** Growth rises with campaign involvement: about 33% (no campaign), 43% (campaign, no redemption), 61% (redeemed). The redeemers-versus-middle-group gap of about 18 points is my best estimate of a coupon effect, but redeemers had to be active in the campaign era, so it is probably overstated. This shows a link, not proof of cause.





**Entry 20:** Rough check, did coupons pay for themselves?



**Question:** Did the extra spending from redeemers outweigh the coupon discounts?

**Query:** Calculated by hand from Entries 10, 15, 16 and 19, with steps written out in project\_queries.sql (Query 20)

**What I saw:** If redeemers had grown like the middle group (43%), their “after” would be about $9.40, not $10.56. The extra of about $1.16 per household per day over 488 days and 434 households is about $245,000 of sales, against about $31,960 of coupon discount (about $7.70 per $1).

**So what:** On sales, coupons look worth it. But there is no margin data, so profit can’t be confirmed. The extra sales would need about a 13% margin to break even, or about 26% if the true effect is half this size. The estimate is probably too high, because redeemers had to be active in the campaign era to count.







**Entry 21:** Households reached by campaign type



**Question:** How many households received each campaign type?

**Query:** Distinct households per campaign type, joining campaign\_table to campaign\_desc (saved in project\_queries.sql)

**What I saw:** Type A reached 1,513 households, Type B 1,023 and Type C 397, out of 1,584 campaign households.

**So what:** Type A reached almost every campaign household, and Type C reached the fewest. The counts overlap, because a household can get several types. This shows reach, not response.







**Entry 22:** Redemption by campaign type



**Question:** Which campaign type do households redeem most?

**Query:** Distinct redeemers per type, joining coupon\_redempt to campaign\_desc on CAMPAIGN (saved in project\_queries.sql)

**What I saw:** Type A had 383 redeemers, Type B 141 and Type C 38. Against households reached, the rates are about 25%, 14% and 10%.

**So what:** Type A has the highest redemption rate and Type C the lowest. This measures who uses coupons, not which type grows spending. Type A reached almost everyone, while Type C went to a smaller group the store chose, so the rates are not a clean comparison. The types are not described in the data, so I can’t say why they differ.







**Entry 23:** Demographic coverage of redeemers



**Question:** How many redeemers have demographic information?

**Query:** Distinct households in coupon\_redempt that also appear in hh\_demographic (saved in project\_queries.sql)

**What I saw:** 311 of the 434 redeemers (about 72%) have demographics, although only about 800 of the 2,500 households do.

**So what:** Redeemers are over-represented among households with demographics, so demographic findings will describe engaged households and may not hold for everyone. 311 is enough for a breakdown by one characteristic, but not for many small groups.

&#x20;





**Entry 24:** Campaign households by age group



**Question:** How many campaign households fall in each age group?

**Query:** Distinct households per AGE\_DESC, joining campaign\_table to hh\_demographic on household\_key (saved in project\_queries.sql)

**What I saw:** 19-24: 45, 25-34: 130, 35-44: 187, 45-54: 271, 55-64: 59, 65+: 68. Total 760 of the 1,584 campaign households (about 48%).

**So what:** Most campaign households with demographics are aged 25 to 54. About half of campaign households have no demographics, so any age findings describe only this subset. The smallest groups (under 70 households) will give shaky rates later.







**Entry 25:** Redemption by age group



**Question:** Which age groups redeem coupons most?

**Query:** Distinct redeemers per AGE\_DESC, joining coupon\_redempt to hh\_demographic on household\_key (saved in project\_queries.sql)

**What I saw:** Redeemers: 19-24: 9, 25-34: 52, 35-44: 78, 45-54: 123, 55-64: 24, 65+: 25 (total 311). Against campaign households, the rates are about 20%, 40%, 42%, 45%, 41% and 37%.

**So what:** Redemption rates are similar across ages 25 and over (about 37% to 45%), so age is a weak guide for targeting. The 19-24 group is lower (about 20%) but has only 45 households, so I can’t trust it. These findings cover only households with demographics, which are not a random sample.

&#x20;

&#x20;

