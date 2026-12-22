-- name: overall
SELECT is_late, COUNT(*) AS orders, ROUND(AVG(review_score),2) AS avg_score,
       ROUND(100.0*AVG(review_score<=2),1) AS pct_1_2_star,
       ROUND(AVG(seller_days),1) AS seller_days, ROUND(AVG(carrier_days),1) AS carrier_days
FROM order_delivery GROUP BY is_late;
-- name: by_delay
SELECT CASE WHEN delay_days<=0 THEN '0 on time' WHEN delay_days<=3 THEN '1-3 days'
            WHEN delay_days<=7 THEN '4-7 days' ELSE '8+ days' END AS delay_bucket,
       COUNT(*) AS orders, ROUND(AVG(review_score),2) AS avg_score
FROM order_delivery GROUP BY 1 ORDER BY 1;
-- name: by_state
SELECT customer_state, COUNT(*) AS orders, SUM(is_late) AS late_orders,
       ROUND(100.0*AVG(is_late),1) AS late_pct,
       RANK() OVER (ORDER BY SUM(is_late) DESC) AS late_volume_rank
FROM order_delivery GROUP BY customer_state ORDER BY late_orders DESC;
-- name: by_month
SELECT order_month, COUNT(*) AS orders, ROUND(100.0*AVG(is_late),1) AS late_pct,
       ROUND(AVG(review_score),2) AS avg_score
FROM order_delivery GROUP BY 1 HAVING COUNT(*)>500 ORDER BY 1;
-- name: by_seller
SELECT i.seller_id, COUNT(*) AS orders, SUM(d.is_late) AS late_orders, ROUND(100.0*AVG(d.is_late),1) AS late_pct
FROM order_delivery d
JOIN (SELECT DISTINCT order_id, seller_id FROM order_items) i ON i.order_id=d.order_id
GROUP BY 1 HAVING COUNT(*)>=50 ORDER BY late_orders DESC;
