SELECT count(*) FROM restaurants;
SELECT MAX(price) from menu_items;
SELECT AVG(rating) FROM reviews;
SELECT COUNT(*) FROM menu_items WHERE is_vegetarian = '1';
SELECT SUM(delivery_fee) FROM orders;
SELECT COUNT(*) FROM orders WHERE order_time%Y = '2026'AND order_time%m ='November'