-- 1. What is the total number of unique orders?

SELECT COUNT(DISTINCT order_id) AS total_unique_orders
FROM orders_mav;

-- 2. What is the total revenue generated?

SELECT SUM(price_usd) AS total_revenue
FROM orders_mav;

-- 3. Which five products generate the highest revenue?

SELECT
    products.product_id,
    products.product_name,
    SUM(oi.price_usd) AS total_revenue
FROM order_items oi
JOIN products 
    ON oi.product_id = products.product_id
GROUP BY products.product_id, products.product_name
ORDER BY total_revenue DESC
LIMIT 5;

-- 4. Which product categories or product types perform best, where available?

SELECT
    product_name,
    SUM(oi.price_usd) AS total_revenue
FROM order_items oi
JOIN products p
    ON oi.product_id = p.product_id
GROUP BY product_name
ORDER BY total_revenue DESC;

-- 5. Which marketing sources generate the most website sessions?

SELECT
    utm_source,
    COUNT(DISTINCT website_session_id) AS total_sessions
FROM website_sessions
GROUP BY utm_source
ORDER BY total_sessions DESC;

-- 6. Which device type generates the most website traffic?

SELECT
    device_type,
    COUNT(DISTINCT website_session_id) AS total_sessions
FROM website_sessions
GROUP BY device_type
ORDER BY total_sessions DESC;

-- 7. What is the website session-to-order conversion rate?

SELECT
    COUNT(DISTINCT o.website_session_id) AS converted_sessions,
    COUNT(DISTINCT ws.website_session_id) AS total_sessions,
    ROUND(
        COUNT(DISTINCT o.website_session_id) * 100.0 /
        COUNT(DISTINCT ws.website_session_id),
        2
    ) AS conversion_rate_percentage
FROM website_sessions ws
LEFT JOIN orders_mav o
    ON ws.website_session_id = o.website_session_id;
    
-- 8. What is the total number and value of refunds?

SELECT
    COUNT(*) AS total_refunds,
    SUM(refund_amount_usd) AS total_refund_value
FROM order_item_refunds;


-- 9. Which months recorded the highest and lowest revenue?

SELECT
    DATE_FORMAT(created_at, '%Y-%m') AS revenue_month,
    SUM(price_usd) AS monthly_revenue
FROM orders_mav
GROUP BY DATE_FORMAT(created_at, '%Y-%m')
ORDER BY monthly_revenue DESC;

-- 10. What is the average order value?

SELECT
    ROUND(
        SUM(price_usd) / COUNT(DISTINCT order_id),
        2
    ) AS average_order_value
FROM orders_mav;

