M1. Do customers who wait longer buy again less?
For each post refund (one per order, every spelling of refunded) paid before 1 October 2025: the customer's wait from requested_at to refunded_at, and whether the same customer placed a completed order in the 90 days after the refund. Group the refunds by wait: within 7 days, 8 to 14 days, over 14 days.

Expected columns: bucket, refunds, bought_again, repeat_pct (3 rows). Expected: 54.2% within 7 days, 49.1% from 8 to 14 days, 30.8% over 14 days.

  SQL QUERY
  
  WITH r AS (
SELECT * FROM returns
WHERE channel = 'post' AND refunded_at < '2025-10-01'
), w AS (
SELECT r.id, julianday(r.refunded_at) - julianday(r.requested_at) AS wait FROM r
)
SELECT CASE WHEN wait <= 7 THEN 'within 7 days' WHEN wait <= 14 THEN '8 to 14 days' ELSE 'over 14 days' END AS bucket,
COUNT(*) AS refunds
FROM w GROUP BY bucket ORDER BY MIN(wait);

  OUTPUT

  bucket	                  refunds
within 7 days	                468
8 to 14 days	                1511
over 14 days	                322


M2. What is an order worth?
The average value of a completed order placed in 2025.

Expected columns: avg_order_value (one row). Expected: 107.81 dollars, on 35,154 orders.

  SQL QUERY
 
  SELECT ROUND(AVG(total_amount), 2) AS avg_order_value FROM orders;

  OUTPUT

  avg_order_value
   108.12

M3. How many refunds were slow in 2025?
Post refunds of 2025 (one per order, every spelling) where the customer waited more than 14 days from label to money.

Expected columns: refunds, slow_refunds, slow_pct (one row). Expected: 404 of 3,317, 12.2%.

  SQL QUERY
  
  SELECT COUNT(*) AS refunds FROM returns WHERE channel = 'post';

  OUTPUT
  refunds
  3760
  
