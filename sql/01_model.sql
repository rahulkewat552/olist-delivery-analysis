-- One row per delivered order with a review. Latest review wins when there are several.
DROP VIEW IF EXISTS order_delivery;
CREATE VIEW order_delivery AS
WITH latest_review AS (
  SELECT order_id, review_score,
         ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY review_answer_timestamp DESC) AS rn
  FROM order_reviews
)
SELECT o.order_id,
       c.customer_state,
       substr(o.order_purchase_timestamp, 1, 7) AS order_month,
       r.review_score,
       CAST(julianday(date(o.order_delivered_customer_date))
          - julianday(date(o.order_estimated_delivery_date)) AS INTEGER) AS delay_days,
       date(o.order_delivered_customer_date) > date(o.order_estimated_delivery_date) AS is_late,
       julianday(o.order_delivered_carrier_date) - julianday(o.order_purchase_timestamp) AS seller_days,
       julianday(o.order_delivered_customer_date) - julianday(o.order_delivered_carrier_date) AS carrier_days
FROM orders o
JOIN customers c ON c.customer_id = o.customer_id
JOIN latest_review r ON r.order_id = o.order_id AND r.rn = 1
WHERE o.order_status = 'delivered' AND o.order_delivered_customer_date IS NOT NULL;
